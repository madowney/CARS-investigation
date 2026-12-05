# What happened to CARS: why replacing Cal-Access has taken 10 years and well over $92M

*Research brief for the Open-CARS project. Compiled December 5, 2026. Sources are listed in `sources/source-index.md`; every number below is tied to a primary document where one exists.*

---

## The short version

California has tried to replace Cal-Access **twice**, not once.

1. **Attempt 1 (2016 to 2021), project #0890-050.** A statutory deadline set before anyone knew the scope. A COTS ethics product from Perspecta and PCC Technology, abandoned for Salesforce in January 2020. A second vendor (OSaaS) was given eight months to finish, and the system was paused in June 2021. The independent assessor called the result "seriously flawed across all dimensions" and recommended "salvage and start over." **About $40M spent** (LAO: $39.4M as of Sept 30, 2022).
2. **Attempt 2 (2022 to now), project #0890-054.** Run through the state's full Project Approval Lifecycle with the Department of Technology (CDT). Two years of planning, then a prime contract to **CGI with MapLight** in June 2024. **Approved total cost $92,352,323**, which covers **only this restart** (planning plus build plus four years of operations). Go-live was Nov 16, 2026 and is now **Feb 16, 2027**.

So the "$92M" in the December 2026 CalMatters headline is the budget for attempt 2 alone. Counting the money already spent on attempt 1, the state has committed **roughly $130M** to replacing Cal-Access over the decade, against an original 2016 appropriation of $11.6M one-time plus $2.8M a year.

For scale, the 2021 assessor's cost model put the restart at about $54M for the build (plus about $100M for ten years of operations). Virginia's 2025 plan to replace its campaign finance systems in-house is budgeted at $3 to 3.5M. Ten vendors bid on Maine's lobbyist disclosure system in 2022, at prices from $92K to $2M. Those systems are smaller than California's, but not 30 times smaller.

The pattern is not "one bad vendor." It is a set of reinforcing loops: fixed political deadlines, procurement that buys platforms before understanding the data, very little in-house engineering ownership, a regulated domain whose rules keep changing, and an oversight apparatus that grew in response to the first failure and now consumes a large share of the budget.

---

## 1. What Cal-Access is (and why it is harder than it looks)

- Launched **June 2000** under the Online Disclosure Act (SB 49, 1997), which appropriated $1.1M to build it.
- Legacy stack (CDT Stage 2 Alternatives Analysis, 2023): .NET 1.0/1.1/4, C/C++, Java, PowerBuilder, a Windows 2000 Server dependency, **Oracle 11g R2**, poorly documented. The LAO counted applications in **14 programming languages**. Padilla called it a "Frankenstein's monster of code."
- Notable failure: **down for about four weeks starting Nov 30, 2011**, with regular short outages since. A 2023 stabilization effort reportedly cut that to two outages.
- Users and volumes:
  - **125,000+** state and local recipient committees, **~45,000** other campaign filers, **~20,000** lobbying entities (S2AA)
  - **~97,000 to 119,000 filings** in an election year, **61,000 to 77,000** in an off year; **~2 million filings since 1999**; **~1M transactions/yr** (2017 RFO; Stage 1 Business Analysis)
  - **~67,000 paper filings** per election cycle still hand-keyed by staff (S1BA)
  - **70 to 80%** of electronic filings come in through **third-party filing software vendors** (22 authorized in 2017, 14 certifying for CARS). The California Political Treasurers Association says its members file about 75% of Cal-Access filings.
  - **36 to 40+ FPPC forms** (Forms 410, 460, 497, 496, 601, 625, 635, 645, and others). The FPPC's own 2016 requirements document for the replacement ran 98 pages covering 37 forms.
- The rules come from the **Political Reform Act**, which the Legislature amends almost every year. SB 1239 (2018) required all-electronic filing once the new system is certified, and new bills keep adding requirements (the 2026 deck lists SB 459 changes deferred to 2028).

The hard part is not the web pages. It is a legal rules engine with 26 years of dirty, versioned, amended filings behind it, plus an ecosystem of outside software vendors who have to keep working on day one.

---

## 2. Timeline

| Date | Event | Source |
|---|---|---|
| 2012 to 2015 | 15-state survey (2012), RFI (2013), Stage 1 Business Analysis (2015) under Padilla | SoS archive |
| 2015 | Jim Heerwagen's "Voters' Right to Know Act" initiative gathers ~300K signatures; Sen. Hertzberg persuades him to pursue a bill instead | CalMatters 12/2026 |
| Sept 2016 | **SB 1349 (Hertzberg)** signed. Requires a data-driven replacement by **Feb 1, 2019** (extendable to Dec 31, 2019). **Exempts the project from state IT procurement rules.** $11.6M one-time + $2.8M ongoing. | LAO 11/2022; CalMatters |
| Feb 2017 | Public meetings in LA and Sacramento on features and filing format | SoS archive |
| Oct 19, 2017 | RFO 17-025 for a system integrator released to ~30 DGS IT-MSA vendors. Offerors must self-finance four months of work. | RFO; Dec 2017 report |
| Dec 29, 2017 | SoS tells the Legislature it doubts any vendor can hit Feb 2019 | Dec 2017 report |
| May 31, 2018 | **Enterprise Services LLC (Perspecta / DXC)** selected. Uses **PCC Technology's "Ethics suite"** COTS product. Ceiling about **$12.6M over 19 months**. | SoS archive; Perspecta press release |
| July 2018 | Go-live extended to **Dec 31, 2019** | July 2018 report |
| Sept 2018 | SB 1239 enacted (paperless filing, other changes) | LAO |
| 2019 | 12 dev iterations done; SI's **data model deliverable rejected** for lack of specificity. XML spec drafts v1.01 to v1.07 and API requirements v0.11 to v0.12 published. Treasurers' and attorneys' associations object to invitation-only meetings and ask for delay. | July 2019 report; FPPC memo 5/2019 |
| June 27, 2019 | **SB 84** extends deadline to **Feb 2021**, adds $7M | LAO |
| **Jan 2020** | Project **"pivoted to Salesforce"** | Oct 2020 newsletter |
| June 30, 2020 | **Perspecta contract terminated** | LAO; Elyon |
| July 1, 2020 | **OSaaS (Outreach Solutions as a Service)** takes over on Salesforce + Heroku + MuleSoft, about eight months before the legal deadline | Elyon |
| Dec 2020 | Single launch replaced by phased launch: first release Feb 28, 2021, full by June 2021. COVID and vendor API requests cited. | Dec 2020 report |
| Jan 2021 | Padilla appointed to U.S. Senate; **Shirley Weber** becomes Secretary of State | |
| Feb to Apr 2021 | Releases 1 and 2 to internal users; 17 weeks of UAT; data migration on its tenth trial run | July 2021 report |
| **June 2021** | **Project paused.** $10M of M&O money repurposed. | July 2021 report |
| Sept to Dec 2021 | **Elyon Enterprise Strategies** independent assessment with CDT. Verdict: "salvage and start over." | Elyon reports |
| Mar 2022 | Weber publicly postpones; no timeline | SoS archive |
| July 2022 | Restart as project **#0890-054** under CDT's Project Approval Lifecycle; Stage 1 approved July 25 | Oct 2022 report |
| Nov 29, 2022 | Senate Elections hearing. Glazer: "We have spent over $30 million and have nothing to show for it." LAO: $39.4M spent. Weber: prior contracts did not specify deliverables. | GovTech/CalMatters; Patch/Center Square; LAO |
| Dec 2022 to Jan 2023 | RFI and vendor day | SoS archive |
| May 12, 2023 | Stage 2 Alternatives Analysis approved | BCP 7139 |
| Sept 29 / Oct 2, 2023 | Prime vendor **RFP 2023-0890-001** released | Jan 2024 report |
| Oct 19, 2023 | Stage 3 approved | Jan 2024 report |
| June 24, 2024 | **Stage 4 approved: total cost $92,352,323**, finish date Feb 16, 2027 | S4PRA |
| **June 27, 2024** | **CGI Technologies and Solutions** awarded prime contract, partnered with **MapLight** (MapLight Disclosure System as the core). Target: late Nov 2026, after the general election. | SoS announcement |
| Feb 4, 2026 | Program Increment I approved, about 45% of requirements | Apr 2026 report |
| May 2026 | SoS asks for **$11.8M** more for FY 2026-27. Heinlein testifies about **$37M spent of $80M allocated** and confirms a November 2026 go-live. | Senate/Assembly agendas; CalMatters |
| July 31, 2026 | PI III approved | Oct 2026 report |
| Sept to Oct 2026 | 80+ external testers file **524 feedback items, 179 bugs** | Oct/Nov bulletin |
| Oct 2026 | Quarterly report flags **"critical functionality gaps"** in end-to-end UAT: Form 460, bulk download, new legislation | Oct 2026 report; bulletin |
| Oct 29, 2026 | Go-live moved to **Feb 16, 2027** | Bulletin |
| Nov 4, 2026 | Stakeholder deck: PI IV at 77% of functional tests passing, 24 change controls needed for go-live, **3,361 total requirements** | Nov 2026 deck |
| Dec 2026 | CalMatters: "10 years and $92 million." SoS declines interviews. CDT's oversight rating is **Green**. | CalMatters; CDT project tracking |

---

## 3. Cost history

### Attempt 1 (#0890-050), FY 2016-17 to 2021-22 ($ millions; LAO, as of 9/30/2022)

| FY | 16-17 | 17-18 | 18-19 | 19-20 | 20-21 | 21-22 | **Total** |
|---|---|---|---|---|---|---|---|
| Appropriated | 1.8 | 5.5 | 15.8 | 7.7 | 14.1 | 10.7 | **55.6** |
| Spent | 1.5 | 2.4 | 8.9 | 5.1 | 13.9 | 7.6 | **39.4** |

What it bought: a Salesforce system that was never put into production. The assessor found salvageable requirements, business rules and data-cleanup rules, and almost no reusable code.

### Attempt 2 (#0890-054): approved baseline (S4PRA, June 2024)

| Category | Stage 2 estimate (2023) | Stage 4 baseline (2024) |
|---|---|---|
| Planning (one-time) | $17.2M | $9.7M |
| Project (one-time build) | $61.6M | $70.0M |
| Future ops, IT staff and OE&E (continuing, in-window) | $27.0M | $12.7M |
| **Total** | **$105.9M** | **$92.35M** |
| Annual M&O after go-live | $13.6M | $9.4M |

### Annual spending need, attempt 2 (BCPs and reports)

| FY | Total need | New money requested | Notes |
|---|---|---|---|
| 2022-23 | $11.3M | (planning) | $10.8M GF + $0.5M PDATA |
| 2023-24 | $12.31M | $6.9M | 33 positions, 13 vacant as of Dec 2022 |
| 2024-25 | $22.2M | $16.8M | Prime vendor about $9.5M |
| 2025-26 | $20.5M | $15.1M | Prime vendor $9.5M; total consulting $12.4M |
| 2026-27 | $17.2M | **$11.8M** | the "additional $11M" in the news |

Every year also draws about $5.4M of leftover attempt-1 money that was originally meant for operations.

**Where the money goes.** In FY 2025-26 the prime vendor (CGI/MapLight) line was about **$9.5M of a $20.5M year**. The rest paid for state staff ($6.3M for 33 positions), CDT oversight and DGS administration ($0.8M), cloud ($0.6M), and eight support-consultant contracts totaling $2.9M (PM support $740K, ADA plus security testing $535K, translation $400K, IV&V $333K, QA/QC lead $275K, requirements and schedule management $239K, OCM $193K, agile coach $159K). See `03-where-the-money-goes.md` for the line-by-line detail and actual vendor payments. **Fewer than half of each year's dollars buy software development.** That ratio is a product of the oversight layer that was added after attempt 1.

**Spent vs. allocated vs. planned.** These three numbers measure different things:

| | Attempt 1 (2016 to 2022) | Attempt 2 (2022 to now) | Both |
|---|---|---|---|
| **Actually spent** | **$39.4M** (LAO, final) | **~$37M** as of May 2026 (Heinlein's testimony) | **~$76M** |
| **Allocated (appropriated) to date** | $55.6M (about $16M went unspent) | **~$80M** through FY 2026-27, including the $11.8M request | |
| **Allocated but not yet spent** | n/a (the project ended) | **~$43M** as of May 2026 | |
| **Total plan (approved budget)** | n/a | **$92.35M** (through ~FY 2027-28, including 4 years of operations) | **~$132M** committed |

- **The $80M checks out against the budget record.** Attempt-2 appropriations add up to $11.3M (FY22-23) + $12.3M (23-24) + $22.2M (24-25) + $20.5M (25-26) + $17.2M (26-27) = **$83.4M**. Only $8M of the FY 2022-23 money was released right away, which brings it to roughly $80M.
- **The ~$43M unspent is mostly timing, not savings.** The vendor is paid when work is accepted. The state ledger shows CGI paid $3.8M in FY 2024-25 and **$15.4M in FY 2025-26**, after Program Increments I and III were accepted. Most of the remaining money is due on final acceptance and go-live in 2027.
- **The ~$12M of the $92.35M plan beyond FY 2026-27** is mostly post-go-live operations. After that, Cal-Access costs about **$9.4M a year** to run (S4PRA).
- **So the CalMatters "$92 million" is the restart's plan, not money spent.** The full decade is about **$76M spent so far**, with about $132M committed by the end of the plan.

---

## 4. Vendor history

| Period | Vendor | Role | Platform | Outcome |
|---|---|---|---|---|
| 2018 to Jun 2020 | Enterprise Services LLC / **Perspecta** (DXC spinout), with **PCC Technology** (now **Civix**) | System integrator | PCC "Ethics suite" (COTS), Azure / .NET per RFO | Data model rejected 2019; Elyon says Perspecta chose an "inappropriate COTS architecture"; terminated |
| Jan 2020 | SoS under Padilla (no named decision-maker in any public record) | | **Pivot to Salesforce** | SoS said only that it "would best meet project goals." No public analysis preceded it. Elyon later found Salesforce a poor fit (1.42/5). Padilla's office says the vendor transition happened under his leadership. |
| Jul 2020 to Feb 2021 | **OSaaS** (Outreach Solutions as a Service) | Build on Salesforce | Salesforce custom objects + 2.6M characters of Apex + Heroku portal + MuleSoft API | 11,446 code-scan findings; Salesforce fit-gap 1.42/5; filings took 30 to 60 min; zero security roles in UAT; paused |
| 2021 | **Elyon Enterprise Strategies** | Independent assessment (with CDT) | | Restart recommended; ROM $54M + $100M/10-yr M&O |
| 2022 to 2024 | Aptakrit (planning/procurement), Sabot (IV&V), Capitol Tech Solutions (schedule/requirements), OCM, QA, agile coaching | Planning and oversight | Azure DevOps | |
| Jun 2024 to now | **CGI Technologies and Solutions** + **MapLight** | Prime vendor + product | MapLight Disclosure System at the core, cloud, hybrid agile | In UAT; go-live Feb 16, 2027 |

---

## 5. Root causes: a systems view

The individual mistakes are well documented. The more useful question is why the same kinds of mistakes kept happening, which means looking at the structure that produced them.

### Loop 1: deadlines set by politics, not by discovery

SB 1349 fixed a date (Feb 2019) before anyone had sized the work. Heerwagen thought even 2.5 years was too generous. A fixed date with unknown scope forces the vendor to compress testing and data migration. That produces defects, which force a slip, which produces a new fixed date set by statute or by the election calendar. The chain ran **Feb 2019, Dec 2019, Feb 2021 (SB 84), phased 2021, paused**, then later **Nov 2026, Feb 2027**.

The **election calendar quantizes every slip.** You cannot cut over during a filing season or the 90 days before an election. So a two-week problem becomes a three-month delay, which explains why Nov 16, 2026 became Feb 16, 2027. Elyon's sharpest line describes the result: OSaaS was asked to do "two years' worth of work in eight months."

### Loop 2: the procurement pendulum

To go fast, SB 1349 **exempted the project from state IT procurement rules.** Attempt 1 then ran on loosely structured consulting contracts. Weber testified that they did not specify deliverables, and the assessor recommended firm-fixed-price, deliverable-based contracts instead. When that failed, the state swung to the opposite extreme: the full four-stage CDT approval process, IV&V, independent oversight, OCM, QA and agile-coaching contracts, and a prime-vendor RFP.

That swing produced **three years between the pause (June 2021) and the first line of new vendor code (mid-2024)**, and a cost structure in which oversight and coordination roughly equal development. Each failure makes the next attempt more expensive and slower by design.

### Loop 3: buying a platform before modeling the data

Both pivots in attempt 1 were platform choices: a COTS ethics suite, then Salesforce. Neither started from the domain. Elyon found the result **"form centric rather than data centric,"** with business rules hard-coded in Apex, "no rules engine or workflow engine," and no approach to data versioning or dirty data. Campaign finance looks like forms, but it behaves like a ledger. It has amendments, versioning, cross-filing reconciliation (a 497 against a 460), and 26 years of dirty history.

Attempt 2 still buys a product (MapLight) and customizes it. The difference is that the product was built for disclosure in the first place, which is why it is closer to working.

### Loop 4: hollow ownership

Under Padilla, project leadership was largely contracted out. Weber said the office lacked ownership, and the S2AA lists "insufficient dedicated staff," "no governance structure," and skill gaps as lessons learned. Even in the restart, **13 of 33 positions were vacant** in late 2022, and OCM contractors were capped at about 1,500 hours a year, so that role turned over annually.

Without a strong in-house product owner and architect, the state cannot judge vendor work. That is why a rejected data model in 2019 did not stop the project, and why IV&V warnings were reportedly ignored. A change of Secretary of State in 2021 reset priorities entirely.

### Loop 5: a stakeholder web that pulls in every direction

The users who shape requirements are not the general public. They are professional treasurers, political attorneys, and the third-party filing-software vendors who handle most filings, and they are organized (the Stakeholder Input Group). Their needs are real, but their feedback continuously expands scope. By November 2026 there were **3,361 requirements and 24 change controls needed for go-live**, and Sen. Cabaldon blamed lobbying-firm input for driving budget requests. Meanwhile the Legislature keeps changing the Political Reform Act, so the target moves during the build.

**Fourteen outside vendors must each pass a three-phase certification before go-live**, which ties CARS's schedule to the schedules of 14 other companies.

### Loop 6: the legacy anchor

The old system has to keep running, keep getting patched, and keep feeding one-way syncs during the build. All of its history has to move: **282 million records** had been migrated by October 2026, in a project where data conversion was still running during UAT in 2021. Data migration is the single most consistent failure point across both attempts, and it is invisible to legislators until cutover.

### Loop 7: feedback that does not reach decision-makers

Quarterly reports to the Legislature said "on schedule" and "scope has not changed" for years. CDT's oversight rating is **Green** while the go-live slips. Spending-to-date is almost never reported; the BCPs show appropriations, not burn. Legislators found out about the November 2026 slip shortly before the date. A system whose dashboards stay green until a deadline arrives cannot correct course early.

### What is not a root cause

- **Requirements quality.** Elyon rated requirements "somewhat above average" and said the challenges were "not caused by a lack of good requirements." The problem was what happened between the requirements and the code.
- **Any single villain.** Heerwagen and Hertzberg both decline to blame individuals, and the documents support them. Every actor made locally reasonable choices inside a structure that rewarded them.

---

## 6. Being fair to the skeptic's case

"$92M for a website" is an easy line, and it isn't fair. Cal-Access is closer to a state tax-filing system than a website: it takes legally binding filings from 200,000-plus filers, enforces a thick body of law, and publishes the results to anyone who asks. Before blaming the structure (section 5), it's worth listing what any competent team would still have to pay for. Some of it is cheaper than it looks, and some of it is more expensive than it looks.

### 6.1 It is legal infrastructure, so errors cost real people

- **Filings are sworn legal documents.** Filers sign under penalty of perjury. Missing or botching a filing brings **late fees of $10 a day** from the SoS and **FPPC fines of up to $5,000 per violation**. A bug that rejects a valid filing, or accepts a wrong one, can put a treasurer in an enforcement case.
- **The deadlines are hard and spiky.** In the 90 days before an election, large contributions and expenditures trigger **24-hour reports** (Form 497). Semi-annual statements land on fixed dates such as Jan 31 and July 31. The system has to absorb those peaks without failing, which is exactly when Cal-Access has historically gone down (the four-week outage started Nov 30, 2011).
- **The business rules are law, not preferences.** About 3,361 requirements trace back to the Political Reform Act and FPPC regulations: who files what, when, with what thresholds, aggregation rules, and amendment rules. Each rule has to be interpreted correctly and signed off by the FPPC. Elyon's 2021 assessment found that requirements were not the problem, but the volume is real.
- **What it costs:** heavy testing (Elyon planned 2,779 test cases), independent verification, and a QA lead. That is a meaningful share of the support-consultant budget, and it isn't padding.

### 6.2 Twenty-six years of dirty data have to move without losing anything

- **282 million records** had been migrated as of October 2026, from an Oracle database with 87 tables and 2,142 fields, built up in layers since 2000.
- The legacy system did little validation, so the data includes misspelled names, duplicate filer IDs, impossible dates, and amendments that replace whole filings. The new system has to keep every version of every filing, because the public record includes the corrections.
- Tens of thousands of paper filings per cycle were hand-keyed by staff, which adds its own typos.
- Migration has to be auditable: every dollar on an old Form 460 must reconcile in the new system, or the state is publishing a different public record than the one filed.
- **Attempt 1 failed here first.** Elyon rated its data conversion integrity "Very Low," and migration was still on its tenth trial run in mid-2021. Attempt 2 bought a dedicated data-cleansing tool (Experian Aperture) and runs repeated conversion rehearsals. That work is slow by nature.

### 6.3 The system sits inside an ecosystem it doesn't control

- **Most filings don't come through the state's website.** About 70 to 80% arrive through **14 third-party filing-software vendors** (NetFile and others), which serve campaigns, law firms and local governments. Each vendor has to rebuild its integration against the new API and pass a three-phase certification before go-live.
- If CARS changes a field, it can break a vendor's product mid-election for thousands of committees. That forces the slow cadence the project is criticized for: twice-monthly vendor meetings, specs revised every sprint, and a freeze on new vendors until May 2027.
- **Partner agencies depend on the data.** The FPPC uses it for enforcement and the Franchise Tax Board for about 163 audits a year, so both need their own feeds and portal.

### 6.4 The users are numerous, unpaid, and not technical

- More than **125,000 recipient committees, about 45,000 other filers and about 20,000 lobbying entities** use the system. Many committee treasurers are volunteers who file a few times a year.
- SB 1239 (2018) requires **all filings to be electronic** once CARS is certified, so paper stops being a fallback. Everyone has to be able to use the new system on day one.
- That drives the training videos, user guides, help desk, external user testing (more than 80 volunteers, 524 feedback items), and the change-management contract.

### 6.5 Accessibility, language access and security are legal requirements

- **Accessibility:** California state websites must meet WCAG 2.0 AA and certify it every two years under AB 434 (2017). The legacy PDFs were flagged as not compliant. Three portals plus generated documents need independent auditing.
- **Language access:** the Dymally-Alatorre Bilingual Services Act and SoS language policy push public-facing content into multiple languages. That is likely what the $400K translation line covers, though the scope isn't public.
- **Security and privacy:** the system holds donor home addresses, which are redacted for the public but kept unredacted for data-processing requests. It needs e-signatures, retention rules and audit trails, and it's an attractive target in an election year. An independent penetration test before launch is standard practice, not gold-plating.

### 6.6 The target keeps moving

- The Legislature amends the Political Reform Act almost every year, and the FPPC revises forms to match. SB 1239 (2018), AB 909 and SB 459 all changed CARS scope mid-build.
- "Changes related to recently adopted legislation" are one of the three reasons given for the 2026 slip. Any team, including a solo builder, would face the same moving target.

### 6.7 The calendar and the budget process add real constraints

- **No cutover during an election season.** Leadership pushed the planned finish date back 170 days so go-live would land after the November 2026 election. When the November date slipped, the next safe window was February. One person can't fix the calendar either.
- **Two systems run at once.** Until go-live, the state pays to keep Cal-Access stable (24/7 monitoring since 2020, a 2023 stabilization project) while also building and hosting CARS.
- **Money comes one year at a time.** The S2AA notes that the project's funding needs annual legislative approval. A vendor can't count on year three being funded, which raises bids and slows hiring.
- **Civil-service hiring is slow.** 13 of 33 positions were vacant in late 2022. And 10 of the 33 positions exist only to backfill the regular work of experts who were pulled onto the project.

### 6.8 The $92M includes things a "build cost" wouldn't

- About $12.7M of the plan is operations within the project window, and roughly $9.4M a year after that.
- The oversight and approval layer (CDT's four approval stages, independent oversight reports, IV&V) exists because of California's earlier IT disasters, such as the cancelled 21st Century payroll project and the DCA BreEZe licensing system, which ran far over budget. It was imposed on CARS after attempt 1 failed. It costs time and money, and it is also the reason someone now independently checks the vendor's work.

### 6.9 Where the skeptic's case runs out

Granting all of the above, the numbers still don't close:

- **The state's own independent estimate was lower.** Elyon's 2021 model put the full restart build, including testing, IV&V, change management and a 15% contingency, at about **$54M**. The approved plan is $92M, and **about $40M was already lost on attempt 1**.
- **Comparable systems cost far less, even allowing for scale.** Virginia plans to replace its campaign finance systems in-house for **$3 to 3.5M**, with vendor quotes from $240K to $3.9M. Maine got ten bids for a lobbyist disclosure system at **$92K to $2M**. Both are smaller in scope, and Virginia's figure is a plan, not a finished system. Still, if California is 10 times harder, that implies tens of millions of dollars, not $130M.
- **Most of the money went to coordination and repeated work.** Less than half of each year's budget pays for software development (see `03-where-the-money-goes.md`). Two full restarts (COTS to Salesforce, then Salesforce to MapLight) each threw away most of the code.

So the fair version is this: building CARS well was always going to be a $40 to 60M, multi-year job, because the law, the data, the vendor ecosystem and the users make it hard. The gap between that and roughly $130M over ten years is the cost of how the state organized the work, which is what section 5 describes.

---

## 7. Open questions worth chasing

1. What was in CGI's contract: value, fixed price or T&M, and how change orders are priced? The S4PRA left the contract fields blank. A Public Records Act request for Attachments 4.9.1 and 4.9.2 would answer this.
2. What exactly is failing in Form 460 and bulk download? Form 460 is the single most important campaign form.
3. How much of the $92M is MapLight licensing versus CGI services?
4. What did attempt 1 actually pay Perspecta, PCC and OSaaS each?
5. The October 2021 quarterly report and the 2019 API requirements v0.12 are scanned PDFs with no text layer. Running OCR on them would close two gaps.
6. Cumulative spend to date for attempt 2: the only figure is the May 2026 testimony ($37M of $80M).

---

## 8. Groundwork for the one-person question

See `02-scope-for-a-rebuild.md` for the requirements scope, data volumes and interface specs pulled from the archive.
