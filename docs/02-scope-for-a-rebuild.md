# Scope of the job: what a CARS rebuild actually has to do

*Groundwork for the question "what would it take for one person with the best AI tools to build this?" The figures come from the project's own documents. Source abbreviations: **Elyon-RM** = Elyon CARS Project Roadmap (Dec 2021); **S1BA / S2AA / S3SA / S4PRA** = CDT approval stages for project 0890-054; **RFO** = 2017 RFO 17-025; **Deck** = Nov 4, 2026 stakeholder deck.*

## 1. Size of the system

| Measure | Value | Source |
|---|---|---|
| Function point equivalents | **4,449** | Elyon-RM |
| Total requirements (current contract) | **3,361** (PI I covered ~45%; PI IV covers 494) | Deck; Apr 2026 report |
| Forms / report types in new system | **32** (Elyon) vs **36 to 40+** FPPC forms administered | Elyon-RM; RFO; S2AA |
| Workflows | 60 | Elyon-RM |
| Outbound correspondence templates | 106 | Elyon-RM |
| Portals | 3: public search, partner (FPPC and FTB), filer and PRD staff | Elyon-RM |
| Analytics | 11 OLAP cubes, 10 MIS reports | Elyon-RM |
| Environments | 9 cloud environments | Elyon-RM |
| Planned test cases | 2,779 (unit 500, SIT 834, performance 222, functional 445, regression 389, UAT 222, security 167) | Elyon-RM |
| Statutory requirements | 20 in Gov. Code §84602(b), plus 7 other SoS duties | S1BA |
| Effort estimate (2021) | ~152,500 design-build labor hours; peak team 61 FTE; 26.6 months | Elyon-RM |

## 2. Data

| Measure | Value | Source |
|---|---|---|
| Legacy schema | **87 tables, 2,142 fields** (Oracle 11g R2) | Elyon-RM; S2AA |
| Records migrated so far | **282 million+** | Oct/Nov 2026 bulletin |
| History | June 2000 onward (some pre-2000); ~2M filings since 1999 | RFO; S1BA |
| Filing volume | ~97K to 119K per election year, 61K to 77K off-year; ~1M transactions a year | RFO; S1BA |
| Paper filings hand-keyed | ~67,000 per election cycle | S1BA |
| Filers | 125K+ recipient committees, ~45K other campaign filers, ~20K lobbying entities | S2AA |
| Lobbyists per session | ~2,346 lobbyists, ~667 employers (post-2011) | RFO |
| Growth assumption | 10% a year | S2AA |
| Largest vendor upload files | up to ~500,000 records | Elyon high-level assessment |
| Public raw export | Daily tab-delimited dump of DB tables: `campaignfinance.cdn.sos.ca.gov/dbwebexport.zip`, documentation in `calaccess-documentation.zip` | SoS raw-data page |

Data quality: the old system did little validation, so the data is dirty. Elyon's key non-functional requirement is to **accept and tag dirty data** rather than reject it, with field-level versioning and configurable business rules. The California Civic Data Coalition's `django-calaccess-raw-data` project (palewire) has a decade of experience with how messy this data is.

## 3. Interfaces and specs

- **Inbound e-filing from third-party vendors** carries 70 to 80% of filings. In 2017 there were 22 authorized vendors; **14** are certifying for CARS through a three-phase certification. The current CARS API specs are updated after every sprint and shared at twice-monthly vendor meetings. They are not posted publicly; ask PRDCARS@sos.ca.gov.
- **Legacy format:** "CAL" electronic filing format v2.01 (fixed text format). Elyon planned two interface versions: v1 in the old CAL format and v2 in a new CARS format.
- **Attempt-1 specs in the archive:** CAL-ACCESS XML Schema (XSD) draft v1.07 (Sept 2019, ZIP) and API Requirements draft v0.12 (Sept 2019, PDF, scanned with no text layer).
- **Business rules:** `cal-access-business-rules-v3.2.pdf` on the SoS CDN.
- **Regulations:** 2 CCR §22700 and following (software vendor certification), plus the proposed API regulations (`api-regs-notice.pdf`, `api-regs-int-statement-of-reasons.pdf`).
- **Partner agencies:** FPPC (form definitions, enforcement) and FTB (audits: 163 a year, $2.0M). Both need a partner portal and data feeds.
- **Public outputs:** search, bulk download (one of the October 2026 gaps), simplified PDF renderings of each filing, an API with near-real-time data (MapLight and good-government groups asked for this).
- **Other:** e-signature, online fee payment with reconciliation, SSO, email/SMS alerts, PII redaction, records retention, ADA/508 compliance, translations.

## 4. Things that are not code but are on the critical path

1. Interpreting the Political Reform Act and FPPC regulations into rules, with FPPC sign-off.
2. Data migration with auditable reconciliation, a trial-run cadence, and a cutover plan timed around filing deadlines.
3. Certifying 14 outside vendors.
4. Training and change management for professional and volunteer filers.
5. Security accreditation, accessibility testing, and an operations/on-call model. The state needs someone accountable at 2 a.m. on a filing deadline.
6. Procurement: whether the state can legally contract with, accept, and operate a system built by one person. This may be the hardest constraint, and it is not technical.

## 5. Benchmarks for "what should this cost?"

| Comparable | Cost / timeline | Source |
|---|---|---|
| Elyon 2021 ROM for the CARS restart | ~$54M build (FY22 to FY25, ±35%); ~$100M ten-year M&O | Elyon-RM |
| CARS attempt 2 approved | $92.35M including 4 years of operations; annual M&O $9.4M | S4PRA |
| Virginia campaign finance replacement (2025 plan) | $3 to 3.5M in-house, 14 to 18 months, ~$180K/yr ongoing; vendor RFI range $240K to $3.9M | Virginia RD558 (2025) |
| Maine lobbyist disclosure system (2022 RFP, 10 bidders) | Bids $92K to $1.97M; MapLight won at $569,800 | Maine selection package |
| Original 2016 CARS appropriation | $11.6M one-time + $2.8M/yr | CalMatters / SB 1349 analysis |

## 6. First-pass read on the one-person question (to develop next)

- The **software** (a ledger-style data model, a rules engine, three portals, an ingestion API, and search and bulk export over roughly 300M records) is well within reach of one strong engineer with current AI coding tools in months, not years. The 4,449 function points are mostly CRUD-plus-rules, and AI tools are well suited to that work.
- The **schedule risk** sits in the items in section 4, above all rules interpretation, migration reconciliation, and vendor certification. All of them depend on other people's availability more than on coding speed.
- A credible solo path probably looks like an **open-source, data-first reference implementation**: load the daily raw export, normalize it into a clean ledger model, publish the public search and bulk API, and implement the filing intake against the published specs. That demonstrates the core in public and leaves certification and operations to the state.
