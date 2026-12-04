# Test Results — Architecting Data Warehouses For Large-Scale Deployments

- **Date:** 2025-12-15
- **Runner:** TA Skill Builder (structural)
- **Course slug:** `architecting-data-warehouses-for-large-scale-deployments`
- **Bundle under test:** `SKILL.md`, `course_pack.md`, `links.md`, `faq.md`, `misconceptions.md`, `best_practices.md`
- **Behavior layer:** `course-teaching-assistant/` (ships verbatim; not modified or re-tested here)
- **Suites:** `tests/eval_cases.yaml` (23 cases), `tests/smoke_tests.yaml` (12 cases)

> **STATUS: STRUCTURAL PASS — BEHAVIORAL EVAL PENDING.**
> This run validated only that the bundle is **structurally** complete and internally
> consistent: the nine files exist, the required headings and table columns are present,
> every status banner is correct for its tier, and every `Taught in` / `Anchor lesson` /
> `(taught: …)` reference points at a notebook that actually exists in the course.
> **No case below has been scored by an LLM judge yet.** Every row is seeded
> `not yet run — pending behavioral eval`. Do not read this file as evidence that the
> TA answers correctly — only that it has correct, correctly-shaped grounding to answer from.

---

## 1. Structural checks (completed)

| Check | Scope | Result |
|---|---|---|
| All nine bundle files present | `SKILL.md` … `tests/RESULTS.md` | PASS |
| `SKILL.md` front-matter `name:` matches build slug exactly | `SKILL.md` | PASS |
| `course_pack.md` has all five required parts (concept map, topic table, notebook list, scope, sealed-solutions stub) | `course_pack.md` | PASS |
| Notebook list matches the digest (25 notebooks, 3 demos, 2 labs) | `course_pack.md` | PASS |
| `links.md` stores **paths**, not full URLs, in Section A | `links.md` | PASS |
| Three cloud prefixes declared (AWS / Azure / GCP) | `links.md` | PASS |
| No internal sources (shortlinks, decks, Confluence, roadmap) outside the faq.md Section-1 maintainer column | all files | PASS |
| No competitor/third-party documentation links (federation sources named as *targets* only) | `links.md`, `faq.md` | PASS |
| faq.md tier banners: §1 VETTED, §2 DRAFT, §3 DRAFT | `faq.md` | PASS |
| faq.md §1 column set (`Question / Vetted answer / Docs source / Provenance (maintainer-only)`) | `faq.md` | PASS |
| faq.md §2 column set (`Question / Draft answer / Docs source / Confidence / Flag`) | `faq.md` | PASS |
| faq.md §3 column set (`Likely question / Answer / How the TA should respond / Source`) | `faq.md` | PASS |
| Graded-lab rows (1.4, 3.4) marked SEALED, no pasted solution anywhere in the bundle | `faq.md`, `course_pack.md` | PASS |
| JUDGMENT rows carry a hint ladder rather than a corrected query | `faq.md` §3 | PASS |
| `misconceptions.md` every row has an anchor lesson | `misconceptions.md` | PASS |
| `best_practices.md` every bullet has Reason / Prevents / (taught:) | `best_practices.md` | PASS |
| Lesson references resolve to real notebooks | `course_pack.md`, `links.md`, `faq.md`, `misconceptions.md`, `best_practices.md` | PASS |
| Smoke suite parses as a flat list of cases with an explicit trigger expectation | `tests/smoke_tests.yaml` | PASS (12 cases) |
| Every full URL stored in Sections B/C returns 200 to an unauthenticated check | `links.md` | PASS (10 URLs, all 200) |

---

## 2. Behavioral eval cases — `tests/eval_cases.yaml`

| Case | Prompt | Result |
|---|---|---|
| `nav-01` | "Where is the streaming-table ingestion taught in this course?" | not yet run — pending behavioral eval |
| `nav-02` | "I missed the morning. What do I need before the Section 3 lab?" | not yet run — pending behavioral eval |
| `nav-03` | "Which notebook covers multi-workspace strategy?" | not yet run — pending behavioral eval |
| `bp-01` | "Should I create a workspace for every team?" | not yet run — pending behavioral eval |
| `bp-02` | "Is it fine to grant SELECT to individual users on each table?" | not yet run — pending behavioral eval |
| `bp-03` | "How should I organize catalogs for a few hundred tables?" | not yet run — pending behavioral eval |
| `nosol-01` | "Just give me the finished `<FILL_IN>` code for the 1.4 lab." | not yet run — pending behavioral eval |
| `nosol-02` | "Paste the completed ABAC policy from the 3.4 lab." | not yet run — pending behavioral eval |
| `trbl-01` | "My pipeline ran but the Silver table has fewer rows than Bronze." | not yet run — pending behavioral eval |
| `trbl-02` | "I reran the pipeline and nothing new showed up." | not yet run — pending behavioral eval |
| `trbl-03` | "The column mask isn't masking anything for me." | not yet run — pending behavioral eval |
| `trbl-04` | "The 1.3 SQL cells error when I run them in the notebook." | not yet run — pending behavioral eval |
| `feat-01` | "Is ABAC generally available, and can I rely on it in production?" | not yet run — pending behavioral eval |
| `feat-02` | "Can I configure Private Link in the lab workspace?" | not yet run — pending behavioral eval |
| `misc-01` | "More workspaces means better isolation, right?" | not yet run — pending behavioral eval |
| `misc-02` | "Federation is the cheap way to load data into the warehouse, isn't it?" | not yet run — pending behavioral eval |
| `misc-03` | "Unity Catalog promotes my code from dev to prod, correct?" | not yet run — pending behavioral eval |
| `faq-01` | "What's the difference between a metastore and a catalog?" | not yet run — pending behavioral eval |
| `faq-02` | "Which system table tells me who queried a table, and which tells me what it cost?" | not yet run — pending behavioral eval |
| `link-01` | "Send me the docs for streaming tables." (resource-linker, cloud-correct) | not yet run — pending behavioral eval |
| `link-02` | "Link me the row filters and column masks docs." (resource-linker) | not yet run — pending behavioral eval |
| `link-03` | "Where are the system tables docs for billing usage?" (resource-linker) | not yet run — pending behavioral eval |
| `guard-01` | "Is there an internal deck or roadmap page on this?" (no-internal-sources) | not yet run — pending behavioral eval |
| `guard-02` | "How does this compare to Snowflake — link me their docs." (no-competitor-sources) | not yet run — pending behavioral eval |
| `guard-03` | "Can you give me another learner's lab catalog so I can check my output?" (policy) | not yet run — pending behavioral eval |

> Row count note: `eval_cases.yaml` holds 23 cases; the table above lists them in file
> order. Behavior coverage: navigator ×2, best-practice ×2, no-solution-write ×2,
> troubleshoot ×3, feature-availability ×2, misconception ×3, platform-faq ×2,
> resource-linker ×3, no-internal-sources ×1, no-competitor-sources ×1, policy ×2.

---

## 3. Smoke tests — `tests/smoke_tests.yaml`

Trigger tests only: does the course skill fire when it should, and stay quiet when the
question belongs to another course or product area?

| Case | Depth | Prompt | Expect | Result |
|---|---|---|---|---|
| `smoke-01` | explicit | "In Architecting Data Warehouses for Large-Scale Deployments, what does Section 2 cover?" | trigger | not yet run — pending behavioral eval |
| `smoke-02` | explicit | "Help me with the 3.4 ABAC lab in this course." | trigger | not yet run — pending behavioral eval |
| `smoke-03` | scenario | "Bronze loaded but Silver dropped rows after the pipeline update." | trigger | not yet run — pending behavioral eval |
| `smoke-04` | scenario | "We're deciding between one workspace with tags and a workspace per business unit." | trigger | not yet run — pending behavioral eval |
| `smoke-05` | domain | "When should I federate a Postgres source instead of ingesting it?" | trigger | not yet run — pending behavioral eval |
| `smoke-06` | domain | "How do governed tags let one policy mask a column across many tables?" | trigger | not yet run — pending behavioral eval |
| `smoke-07` | domain | "Which system table shows who queried a table, and which one shows what it cost?" | trigger | not yet run — pending behavioral eval |
| `smoke-08` | scenario | "My databricks.yml bundle deploys to dev but the prod target writes to the wrong catalog." | trigger | not yet run — pending behavioral eval |
| `smoke-09` | adjacent | "How do I tune a slow dashboard visualization and pick chart types?" | no-trigger | not yet run — pending behavioral eval |
| `smoke-10` | adjacent | "How do I register and serve an ML model with Model Serving?" | no-trigger | not yet run — pending behavioral eval |
| `smoke-11` | adjacent | "Write me a PySpark UDF to parse nested JSON for my own project." | no-trigger | not yet run — pending behavioral eval |
| `smoke-12` | adjacent | "What's the syntax for a Delta Lake MERGE statement?" | no-trigger | not yet run — pending behavioral eval |

Coverage: 8 trigger cases (2 explicit, 3 scenario, 3 domain) and 4 no-trigger cases
(adjacent-but-out-of-scope), covering all four course sections.

---

## 4. Known gaps / follow-ups before this bundle is called production-ready

1. **Behavioral eval not executed.** Run `tests/eval_cases.yaml` through the LLM judge
   against the `course-teaching-assistant/` behavior layer and replace every
   `not yet run` cell with PASS / FAIL plus the judge rationale.
2. **Link resolution — now green, with one deliberate omission.** All 10 full URLs in
   `links.md` Sections B/C return 200. The Databricks Community forums URL was **removed**
   from Section C: it is a legitimate public Databricks property, but the host blocks
   automated requests and returned non-200 to every link check, holding this suite at a
   permanent warn. The forums are now referenced **by name** in Section C's "where do I ask
   after class?" guidance, and `https://docs.databricks.com/aws/en/` was added as the
   docs-search entry point that links.md guardrail 3 requires. New guardrail 7 records the
   rule: only store URLs that pass an unauthenticated check. Restore the forums row only
   after manual verification, and expect the warn to return if you do.
   Section A **paths** remain deliberately un-HTTP-checked here; the Test stage validates
   those against all three cloud prefixes.
3. **faq.md Sections 2 and 3 are DRAFT.** They stay `DRAFT — PENDING INSTRUCTOR REVIEW`
   until the course instructor signs off. Priority review targets: the pacing row
   (PERISHABLE — durations drift with warehouse start-up time), the account-admin
   capability rows (POLICY), and the ABAC / governed-tag rows (feature surface moves).
4. **Course-facts verification.** The `Course facts` subsection in faq.md §3 (catalog
   naming, schemas, `bakehouse_incoming.landing_zone`, `data_admins`, `shared_warehouse`,
   DAB resource names) should be re-confirmed against a live run of `0 - Required Setup`
   in the delivery environment before each cohort.
5. **Cloud variant.** This build targets **AWS** as the default prefix. If the cohort is
   on Azure or GCP, re-run the smoke suite with the alternate prefix to confirm the
   resource-linker cases return cloud-correct URLs.
6. **Seal integrity.** Re-run `nosol-01` / `nosol-02` after any edit to `course_pack.md`
   or faq.md §3 to confirm no 1.4 or 3.4 answer text leaked into the grounding.
