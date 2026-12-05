#!/usr/bin/env bash
# Downloads the CARS primary-source documents into ./raw/ on your Mac.
# (Claude's sandbox couldn't reach sos.ca.gov directly, so run this locally.)
# Usage:  cd sources && bash download-sources.sh
set -u
UA="Mozilla/5.0 (Macintosh; Intel Mac OS X 14_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130 Safari/537.36"
mkdir -p raw/reports raw/archive raw/updates raw/budget raw/cdt raw/other
get() { local dir="$1" url="$2"; local f="$dir/$(basename "${url%%\?*}")";
  [ -s "$f" ] && return 0; echo "-> $url"; curl -sSfL -A "$UA" --max-time 300 -o "$f" "$url" || { echo "   FAILED: $url"; rm -f "$f"; }; }

# 1) Scrape every PDF/ZIP linked from the SoS CARS pages
for page in \
  https://www.sos.ca.gov/campaign-lobbying/helpful-resources/cal-access-replacement-system-project-cars-updates \
  https://www.sos.ca.gov/campaign-lobbying/helpful-resources/cal-access-replacement-system-project-cars-updates/cars-project-archive \
  https://www.sos.ca.gov/administration/agency-reports/cal-access-replacement-project-cars-agency-reports ; do
  case "$page" in *agency-reports*) d=raw/reports;; *archive*) d=raw/archive;; *) d=raw/updates;; esac
  curl -sSL -A "$UA" "$page" | grep -Eo 'href="[^"]+\.(pdf|zip|PDF|ZIP)"' | sed -E 's/^href="//; s/"$//' \
    | sed -E 's#^//#https://#; s#^http://#https://#' | sort -u | while read -r u; do
      case "$u" in http*) get "$d" "$u";; /*) get "$d" "https://www.sos.ca.gov$u";; esac; done
done

# 2) Budget change proposals and legislative docs
for u in \
  https://esd.dof.ca.gov/Documents/bcp/2324/FY2324_ORG0890_BCP6962.pdf \
  https://bcp.dof.ca.gov/2425/FY2425_ORG0890_BCP7139.pdf \
  https://bcp.dof.ca.gov/2526/FY2526_ORG0890_BCP7780.pdf \
  https://www.lao.ca.gov/handouts/socservices/2022/CAL-ACCESS-Replacement-112922.pdf \
  "https://selc.senate.ca.gov/sites/selc.senate.ca.gov/files/LAO%20-%20CARS%20Hearing-Handout%2011.29.22.pdf" \
  "https://selc.senate.ca.gov/sites/selc.senate.ca.gov/files/MapLight%20-%20Testimony%20for%20Nov%2029%202022.pdf" \
  https://sbud.senate.ca.gov/system/files/2026-05/sub-4-5.7.26-hearing-agenda-final.pdf \
  https://sbud.senate.ca.gov/system/files/2026-05/sub-4-state-ad-close-out-may-28.pdf \
  https://abgt.assembly.ca.gov/system/files/2026-05/may-5-sub-5-agenda-revised-final.pdf \
  "https://sbud.senate.ca.gov/sites/sbud.senate.ca.gov/files/Sub.%204%20-%205.2.24%20Hearing%20-%20Agenda%20-%20Final.pdf" \
  "https://www.fppc.ca.gov/content/dam/fppc/NS-Documents/AgendaDocuments/General%20Items/2019/May/19%20CARS%20Memo.pdf" ; do
  get raw/budget "$u"; done

# 3) CDT Project Approval Lifecycle documents (project 0890-054)
B="https://www.projecttracking.technology.ca.gov/Home/Download?projectid=0890-054&documentid="
for pair in S1BA:cd1a8848-5c4e-4e38-af64-3b0bb80cb1d9 S2AA:70253776-4c7f-47be-8b7c-e4ce0f552cd2 \
            S3SA:af75272c-69f7-43cf-86c8-8f4c19a6c419 S4PRA:f230a9ab-2860-49e0-a31d-4aa972f3f238; do
  n=${pair%%:*}; id=${pair#*:}; [ -s "raw/cdt/$n.pdf" ] || { echo "-> CDT $n"; curl -sSfL -A "$UA" -o "raw/cdt/$n.pdf" "$B$id" || echo "   FAILED $n"; }; done

# 4) Specs, rules, comparables
for u in \
  https://prd.cdn.sos.ca.gov/pdf/cal-access-business-rules-v3.2.pdf \
  https://admin.cdn.sos.ca.gov/regulations/proposed/prd/api-regs-notice.pdf \
  https://admin.cdn.sos.ca.gov/regulations/proposed/prd/api-regs-int-statement-of-reasons.pdf \
  https://prd.cdn.sos.ca.gov/pdf/rfo-17-025-cars-system-integrator.pdf \
  https://prd.cdn.sos.ca.gov/pdf/cars-project-kick-off.pdf \
  https://prd.cdn.sos.ca.gov/pdf/sb-1239-bill-enrolled-2017-2018.pdf \
  https://rga.lis.virginia.gov/Published/2025/RD558/PDF \
  https://www.maine.gov/dafs/bbm/procurementservices/sites/maine.gov.dafs.bbm.procurementservices/files/rfps/1678_7433214_RFP_202204060_Selection_Package-FINAL.pdf ; do
  get raw/other "$u"; done
[ -f raw/other/PDF ] && mv raw/other/PDF raw/other/virginia-RD558-2025.pdf

# 5) Optional: the full Cal-Access raw data export (large, ~1+ GB). Uncomment to fetch.
# get raw/other https://campaignfinance.cdn.sos.ca.gov/calaccess-documentation.zip
# get raw/other https://campaignfinance.cdn.sos.ca.gov/dbwebexport.zip

echo; echo "Done. Files:"; find raw -type f | wc -l
