# Where the money goes: CARS budget lines and actual vendor payments

*Follow-up to section 3 of `01-what-happened-to-cars.md`. Sources: the FY 2024-25 and FY 2025-26 Budget Change Proposals (BCP 7139 and BCP 7780), and the state's own payment ledger (Open FI$Cal "Department Vendor Transaction" files for the Secretary of State, business unit 0890, FY 2019-20 through FY 2025-26).*

## A correction first

In the first write-up I wrote that support consultants, "ADA and security testing, and translation" cost **$2.9M**. That reads as if accessibility testing and translation alone cost $2.9M. They did not. **$2.9M is the whole stack of eight support contracts.** Accessibility plus security testing is **$535K**, and translation is **$400K**.

## 1. The 33 state positions (FY 2025-26, BCP 7780)

| Division | Positions | Type | Cost incl. benefits | What the BCP says they do |
|---|---|---|---|---|
| Political Reform Division (the business owner) | 3 | Permanent | $250K | Program staff / subject-matter experts |
| Political Reform Division | **10** | **Temporary** | $805K | **"Backfill"**: they do the regular filing-processing work of PRD staff who were pulled onto the project. The BCP notes these costs are left out of the CARS project cost worksheets. |
| IT Division | 18 | Permanent | $2.37M | "ITD, Project Management, & Risk Management": the state's PMO, technical staff and risk management |
| Management Services | 1 | Permanent | $123K | Contract services (contract administration) |
| Executive Office | 1 | Permanent | $130K | Legal |
| **Total** | **33** | 23 permanent, 10 temporary | **$6.3M** | salaries $3.67M + benefits $2.17M + staff overhead $0.46M |

The positions were approved in two batches: 12 project positions as ongoing in 2021-22, then 21 more in 2022-23 (11 project staff plus the 10 backfill). In December 2022, 13 of the 33 were vacant (BCP 6962).

**What the BCPs don't say:** job classifications (for example, IT Specialist I/II or Staff Services Manager), per-person salaries, or current vacancies. Averages work out to about $131K a year per IT position and $80K per backfill position, including benefits. A Public Records Act request for the position list ("Schedule 7A" or the CARS org chart, S4PRA Attachment) would answer this.

**How to read it:** about a third of the 33 aren't building CARS at all. They keep Cal-Access running day to day while the experts are on the project. That is a real cost of the project, but it is the cost of borrowing the only people who understand the rules.

## 2. CDT oversight and DGS administration ($794K in FY 2025-26)

| Line | FY 24-25 | FY 25-26 | What it is |
|---|---|---|---|
| CDT Project Approvals and Oversight Services | $203K | $297K | The Department of Technology's oversight team. Under an MOU billed at hourly rates, CDT reviewed the four approval stages and now writes the monthly **Independent Project Oversight Report (IPOR)**, the one currently rated "Green." The FY24-25 MOU also covered CDT's statewide procurement services for the RFP. |
| CDT Distribution Costs (admin and overhead) | $94K | $128K | CDT's overhead allocation, charged on top of its services. The BCP gives no further description. |
| DGS Administrative Costs | $438K | $369K | Department of General Services fees "charged on the project's CDT costs and executed contracts." That is DGS's cut for running the contracting vehicles. The rate isn't stated; it works out to roughly 3 to 4% of contract spending. |

In effect the project pays one state agency to oversee it, a second state agency's overhead, and a third state agency a fee on every contract dollar. Together that's about $0.8M a year, or 4% of the budget.

## 3. The consulting contracts (FY 2025-26: $12.41M)

| Contract | FY 24-25 | FY 25-26 | Role (BCP description) | Vendor (from payment ledger) |
|---|---|---|---|---|
| **Prime vendor** | $9.46M | **$9.54M** | Multi-year design, build, implementation and operations | **CGI Technologies** (with MapLight as subcontractor) |
| Project Management Support | $951K (combined) | $740K | PM, business analysis, scheduling, agile support | Likely Aptakrit (planning/procurement contract), not confirmed |
| Requirements and Schedule Management | (in above) | $239K | Azure DevOps scheduler and requirements manager; contract signed June 2023 | **Capitol Tech Solutions**: $0.40 to 0.43M a year |
| Agile Training and Coach | (in above) | $159K | Retraining staff from waterfall to "hybrid agile" | unknown |
| IV&V (independent verification and validation) | $227K | $333K | Independent reviewers checking artifacts against standards; signed April 2023 | **Sabot Consulting**: ~$0.6M a year |
| OCM (organizational change management) | $384K | $193K | Filer communications, change management, process redesign | unknown |
| QA/QC Lead | $384K | $275K | Test plans, defect verification, UAT coordination | unknown |
| ADA compliance and independent security vulnerability testing | n/a | **$535K** | Line name only, no scope given | unknown |
| Translation services | n/a | **$400K** | Line name only, no languages or content given | unknown |
| **Support contracts subtotal** | $1.95M | **$2.87M** | | |

**So there are eight support contracts around one prime contract.** The BCP itself counts "a prime vendor contract and six ancillary services contracts," plus the two newer testing and translation contracts. Most are one to three consultants. For example, Sabot's ~$0.6M a year is about two to three full-time people at state consulting rates.

**On the $535K and $400K.** The budget documents don't say what they buy. Here is what we can reasonably infer, marked as inference:
- **Accessibility and security:** Section 508/WCAG audits of three portals plus generated PDFs, and an independent penetration test before go-live. The legacy system's PDF outputs were flagged as not ADA compliant. Independent pen testing for a public system holding personal data is standard and often required by CDT. $535K is plausible for both across a large multi-portal system, but it is on the high side.
- **Translation:** California's Dymally-Alatorre Bilingual Services Act and SoS language-access policy likely require translating the public portal, help text, forms guidance and training videos into several languages. The SoS translates election materials into about 10 languages. That rule and language count are not confirmed for CARS. $400K would fit roughly 5 to 10 languages of UI strings, help content and video captions. The detail sits in the contracts themselves, which a Public Records Act request would surface.

## 4. Technology line items

| Item | FY 24-25 | FY 25-26 |
|---|---|---|
| Interface-related licenses (API management, document generation, public search portal) | **$2.50M** | dropped, no explanation |
| Third-party software (Okta, Veracode, SonarQube, Imperva, Burp Suite, Toad, Adobe, AVO, MSDN) | $1.11M | $205K |
| Azure cloud, billed through CDT (4 SQL databases in year one, adding UAT, training, production and geo-replication later) | $422K | $637K |
| Experian Aperture Data Studio (data cleansing for migration) | $85K | $70K |

## 5. What the state actually paid (Open FI$Cal ledger)

The budget is what was requested; the ledger shows what was actually paid. Payments are General Fund and PDATA fund, Elections program, consulting and IT accounts, in millions of dollars. "FY 25-26" runs July 2025 to June 2026, and that year's data may still be incomplete.

| Vendor | Era | 19-20 | 20-21 | 21-22 | 22-23 | 23-24 | 24-25 | 25-26 | **Total** |
|---|---|---|---|---|---|---|---|---|---|
| Perspecta Enterprise Solutions | Attempt 1 | 0.24 | 3.30 | | | | | | **3.54*** |
| Outreach Solutions as a Service (OSaaS) | Attempt 1 (Salesforce) | 0.63 | 8.35 | 4.73 | | | | | **13.72** |
| Aptakrit Tech Solutions | Planning (restart) | | | | 0.61 | 0.70 | 0.58 | 0.43 | **2.32** (+0.5 in FY19-20) |
| Sabot Consulting | IV&V (restart) | | | | | 0.62 | 0.60 | 0.60 | **1.83** |
| Capitol Tech Solutions | Requirements/schedule (restart) | | | | | 0.40 | 0.40 | 0.43 | **1.23** |
| CGI Technologies (CARS share only) | Prime (restart) | | | | | | 3.80 | 15.38 | **~19.2** |

\* Perspecta's earlier payments (2018-19) are before the ledger's first available year.

Notes:
- **OSaaS was paid about $13.7M for roughly eight months of Salesforce work**, almost four times Perspecta's visible payments. That is the single biggest identifiable cost of attempt 1.
- **CGI** also holds the long-running **VoteCal** voter-registration contract, paid from federal funds. Those payments ($2.5 to 3.5M a year) are excluded here. Only the General Fund and PDATA payments from FY 2024-25 onward are counted as CARS.
- CGI was paid $15.4M in FY 2025-26 against a $9.5M budget line. That's consistent with payments tied to accepted Program Increments (PI I in Feb 2026, PI III in July 2026) rather than spread evenly, but the contract terms aren't public.
- Department-wide CDT, DGS and Department of Justice payments in the ledger are not CARS-specific, so they're excluded.

## 6. Bottom line

Of the FY 2025-26 budget of $20.45M:
- Prime vendor (the people writing the software): **$9.54M (47%)**
- State staff: **$6.30M (31%)**, about a third of it backfill for regular operations
- Support consultants: **$2.87M (14%)**
- Technology: **$0.95M (5%)**
- Oversight and administrative fees: **$0.79M (4%)**

## 7. What would close the remaining gaps (Public Records Act requests)

1. The CGI contract (S4PRA Attachments 4.9.1 and 4.9.2): value, payment milestones, change-order pricing, MapLight's share.
2. The ancillary contract statements of work, especially accessibility/security testing and translation (scope, languages, deliverables).
3. The CARS org chart and position list (classifications and vacancies).
4. The CDT/SoS MOU (oversight hourly rates and hours).
5. The OSaaS and Perspecta contracts and final invoices (attempt 1).
