# Source index: CARS investigation

Run `bash download-sources.sh` from this folder on your Mac to pull local copies of the PDFs into `raw/`. Claude's sandbox was blocked from sos.ca.gov, so the documents were read through the browser and a fetch tool instead. Notes in brackets say what each source contributed.

## News coverage
- CalMatters, Dec 2026, "Why it's taken 10 years and $92 million to update a state website" (Nadia Lathan): https://calmatters.org/politics/2026/12/california-campaign-finance-website-2/ [Nov 2026 slip, May 2026 hearings, $37M of $80M spent, Heerwagen/Hertzberg history, Cabaldon on stakeholder input]
- CalMatters, Apr 2024, "California campaign finance website won't be fixed for years" (Sameea Kamal): https://calmatters.org/politics/2024/04/california-campaign-finance-website/ (also on LAist) [27-month estimate, $16.8M ask, $70M allocated / $40M spent]
- CalMatters via GovTech, Nov 30, 2022, "State Panel Delves into Delays in New Data Portal": https://insider.govtech.com/california/news/state-panel-delves-into-delays-in-new-data-portal [Glazer quotes, Weber on contracts and ownership, LAO on off-the-shelf software, $43.2M estimate]
- Center Square via Patch, Dec 2022, "After Spending $39 Million...": https://patch.com/california/across-ca/after-spending-39-million-californias-campaign-finance-website-still-trapped [Weber: contracts lacked deliverables; LAO June 2026 forecast]
- CalMatters commentary, July 2022 (Dan Walters), "California's chronic technology woes will be probed": https://calmatters.org/commentary/2022/07/californias-chronic-technology-woes-will-be-probed/ (not read in full)
- Perspecta press release, Jan 2019: https://www.prnewswire.com/news-releases/perspecta-to-provide-application-services-to-the-california-secretary-of-state-300779335.html [$12.6M ceiling, 19 months, PCC Ethics suite]
- MapLight, June 2024 award post: https://maplight.org/post/california-secretary-of-state-awards-campaign-finance-system-contract

## Law
- SB 1349 (Hertzberg, 2016): https://leginfo.legislature.ca.gov/faces/billNavClient.xhtml?bill_id=201520160SB1349 (Gov. Code §84602; exemption from IT procurement rules)
- SB 1239 (Hertzberg, 2018), enrolled: https://prd.cdn.sos.ca.gov/pdf/sb-1239-bill-enrolled-2017-2018.pdf
- SB 84 (2019 budget trailer) extended the deadline to Feb 2021 (per LAO)

## Secretary of State: project pages
- CARS updates (2024 to now): https://www.sos.ca.gov/campaign-lobbying/helpful-resources/cal-access-replacement-system-project-cars-updates
- Pre-2024 archive: https://www.sos.ca.gov/campaign-lobbying/helpful-resources/cal-access-replacement-system-project-cars-updates/cars-project-archive
- Go-live updates and resources: https://www.sos.ca.gov/campaign-lobbying/helpful-resources/cal-access-replacement-system-project-cars-updates/cal-access-replacement-system-cars-go-live-updates
- Oct/Nov 2026 Stakeholder Bulletin: https://content.govdelivery.com/accounts/CASOS/bulletins/430fc20 [Feb 16, 2027 date, 524 feedback items / 179 bugs, 282M records, 14 vendors]
- Nov 4, 2026 stakeholder deck: https://prd.cdn.sos.ca.gov/pdf/cars-external-stakeholder-meeting-2026-11-04.pdf [3,361 requirements, PI IV 77% test pass, 24 change controls]
- June 27, 2024 prime vendor announcement: https://prd.cdn.sos.ca.gov/pdf/CARS-External-Stakeholders-Prime-Vendor-Announcement-2024-06-27.pdf
- Oct 2020 project newsletter: https://prd.cdn.sos.ca.gov/pdf/cars-project-newsletter-oct-2020.pdf [Jan 2020 pivot to Salesforce]
- Raw data download page: https://www.sos.ca.gov/campaign-lobbying/helpful-resources/raw-data-campaign-finance-and-lobbying-activity
- Existing system: https://cal-access.sos.ca.gov

## Secretary of State: reports to the Legislature
Index: https://www.sos.ca.gov/administration/agency-reports/cal-access-replacement-project-cars-agency-reports (quarterly from Dec 2017 to Oct 2026; base URL `https://admin.cdn.sos.ca.gov/reports/`)
- 2017/cars-progress-report-201712.pdf; 2018/cars-implementation-date-report-201806.pdf; 2018/...201804, 201807; 2019/...201907; 2020/...202012; 2021/...202107; 2021/cars-progress-report-october-2021.pdf (scanned, no text); 2022/October-2022-Report.pdf; 2023/July-2023-Report.pdf; 2024/...202401, 152407; 2025/cars-quarterly-report-202510.pdf; 2026/...20260415, 20261016 ["critical functionality gaps"]
- **Elyon independent assessment (Dec 2021):** 2022/cars-independent-assessment-recommendations.pdf; 2022/3-14-22-high-level-assessment.pdf; 2022/cars-project-roadmap.pdf [scores, 11,446 code findings, salvage-and-restart, $54M ROM, 4,449 function points, 87 tables / 2,142 fields]

## California Department of Technology (project 0890-054)
- Project page: https://projecttracking.technology.ca.gov/Home/Details?id=a4c56333-a437-4703-8974-39e7236be40e [total $92,352,324; finish 02/16/2027; IPOR Green, Oct 2026]
- S1BA, S2AA, S3SA, S4PRA PDFs (document IDs in `download-sources.sh`) [S4PRA cost baseline; S2AA alternatives, costs and volumes]

## Budget and Legislature
- BCP FY23-24 (0890-044): https://esd.dof.ca.gov/Documents/bcp/2324/FY2324_ORG0890_BCP6962.pdf [historical spend table; 13 of 33 positions vacant]
- BCP FY24-25: https://bcp.dof.ca.gov/2425/FY2425_ORG0890_BCP7139.pdf
- BCP FY25-26: https://bcp.dof.ca.gov/2526/FY2526_ORG0890_BCP7780.pdf [line-item consulting breakdown]
- LAO handout, Nov 29, 2022: https://www.lao.ca.gov/handouts/socservices/2022/CAL-ACCESS-Replacement-112922.pdf [appropriation and expenditure table]
- MapLight testimony, Nov 2022: https://selc.senate.ca.gov/sites/selc.senate.ca.gov/files/MapLight%20-%20Testimony%20for%20Nov%2029%202022.pdf
- Senate Sub 4, May 7, 2026: https://sbud.senate.ca.gov/system/files/2026-05/sub-4-5.7.26-hearing-agenda-final.pdf [$11.8M; $17.2M FY26-27]
- Assembly Sub 5, May 5, 2026: https://abgt.assembly.ca.gov/system/files/2026-05/may-5-sub-5-agenda-revised-final.pdf
- Senate Sub 4 close-out, May 28, 2026: https://sbud.senate.ca.gov/system/files/2026-05/sub-4-state-ad-close-out-may-28.pdf
- Senate Sub 4, May 2, 2024: https://sbud.senate.ca.gov/sites/sbud.senate.ca.gov/files/Sub.%204%20-%205.2.24%20Hearing%20-%20Agenda%20-%20Final.pdf
- FPPC staff memo, May 2019: https://www.fppc.ca.gov/content/dam/fppc/NS-Documents/AgendaDocuments/General%20Items/2019/May/19%20CARS%20Memo.pdf [37 forms, 98-page FPPC requirements, election-calendar conflict]
- Hearing video archive (Digital Democracy): https://calmatters.digitaldemocracy.org/hearings/256720 (not reviewed)

## Specs and technical
- 2017 RFO 17-025: https://prd.cdn.sos.ca.gov/pdf/rfo-17-025-cars-system-integrator.pdf [volumes, tech stack]
- XSD v1.07 (2019): https://prd.cdn.sos.ca.gov/prd-zips/cars-vendor-integration-v1-07.zip
- API requirements v0.12 (2019, scanned): https://prd.cdn.sos.ca.gov/pdf/cars-api-v0-12-requirements-web.pdf
- Business rules v3.2: https://prd.cdn.sos.ca.gov/pdf/cal-access-business-rules-v3.2.pdf
- CAL e-filing format v2.01: https://www.sos.ca.gov/campaign-lobbying/helpful-resources/how-to-file-electronically/california-electronic-filing-format-cal-version-220
- Proposed API regulations: https://admin.cdn.sos.ca.gov/regulations/proposed/prd/api-regs-notice.pdf
- Raw data export: https://campaignfinance.cdn.sos.ca.gov/dbwebexport.zip and calaccess-documentation.zip
- django-calaccess-raw-data: https://github.com/palewire/django-calaccess-raw-data

## Comparables
- Virginia, "Plan to Replace the Campaign Finance Systems" (Oct 2025): https://rga.lis.virginia.gov/Published/2025/RD558/PDF [$3 to 3.5M in-house; vendor RFI $240K to $3.9M]
- Maine lobbyist disclosure RFP selection (2022): https://www.maine.gov/dafs/bbm/procurementservices/sites/maine.gov.dafs.bbm.procurementservices/files/rfps/1678_7433214_RFP_202204060_Selection_Package-FINAL.pdf [10 bids, $92K to $1.97M]
