# Course Links — Architecting Data Warehouses For Large Scale Deployments

> STATUS: VETTED (extracted from the en_us notebooks and link-checked on 2025-06-11)

## How to use this file

Every entry below stores a **documentation PATH**, not a full URL. Append the path to the
cloud prefix for the learner's cloud:

| Cloud | Prefix |
|---|---|
| AWS | `https://docs.databricks.com/aws/en/<path>` |
| Azure | `https://learn.microsoft.com/en-us/azure/databricks/<path>` |
| GCP | `https://docs.databricks.com/gcp/en/<path>` |

Default cloud for this course delivery: **AWS**. If a learner does not state a cloud, answer
with the AWS link and note that Azure/GCP equivalents exist at the prefixes above.

A small number of references are cloud-neutral (REST API reference, blogs, Academy catalog).
Those are listed with full URLs in Sections B and C and are marked **cloud-neutral**.

---

## Section A — Links in the course notebooks

These are the documentation destinations referenced or demonstrated by the teaching notebooks.
Per-notebook boilerplate (CDN assets, logo images, legal/footer links in the `Includes/` and
header cells) is intentionally excluded — it is not teaching content.

### A1. Ingestion and storage design (Section 1)

| Topic | Path | Taught in |
|---|---|---|
| Ingest data into a Databricks lakehouse (overview) | `ingestion/` | 1.2 Ingestion Patterns |
| Lakeflow Connect — managed connectors for SaaS and databases | `ingestion/lakeflow-connect/` | 1.2 Ingestion Patterns |
| Lakeflow Declarative Pipelines (Spark Declarative Pipelines) | `dlt/` | 1.3 Demo, 1.4 Lab |
| `read_files` table-valued function | `sql/language-manual/functions/read_files` | 1.3 Demo, 1.4 Lab |
| Unity Catalog volumes (the `landing_zone` volume) | `volumes/` | 0 - Required Setup, 1.1, 1.3 |
| Managed vs external tables and storage locations | `tables/` | 1.1 Storage and Landing Zones |
| Lakehouse Federation — query external engines in place | `query-federation/` | 1.5 Lakehouse Federation |
| Hive metastore federation / catalog federation | `data-governance/unity-catalog/hive-metastore-federation` | 1.5 Lakehouse Federation |

### A2. Account, workspace, and deployment architecture (Section 2)

| Topic | Path | Taught in |
|---|---|---|
| Databricks architecture: control plane and compute (data) plane | `getting-started/overview` | 2.1 Account Hierarchy |
| Account console and account-level administration | `admin/` | 2.1 Account Hierarchy, 2.2 |
| Create and manage workspaces | `admin/workspace/` | 2.2 Multi-Workspace Strategy |
| Unity Catalog metastores (one per region) | `data-governance/unity-catalog/create-metastore` | 2.1, 2.3 |
| Tag resources for cost attribution and chargeback | `admin/account-settings/usage-detail-tags` | 2.2, 2.4 |
| Serverless SQL warehouses (course compute: `shared_warehouse`) | `compute/sql-warehouse/` | 2.4, all labs |

### A3. Unity Catalog, security, and governance (Section 3)

| Topic | Path | Taught in |
|---|---|---|
| Unity Catalog overview and object model | `data-governance/unity-catalog/` | 3.1 Unity Catalog at Scale |
| Manage privileges and privilege inheritance (RBAC) | `data-governance/unity-catalog/manage-privileges/` | 3.1, 3.2 |
| Row filters and column masks (fine-grained access control) | `data-governance/unity-catalog/row-and-column-filters` | 3.3 FGAC Demo |
| Attribute-based access control (ABAC) policies | `data-governance/unity-catalog/abac/` | 3.4 ABAC Lab |
| Governed tags on objects and columns | `data-governance/unity-catalog/tags` | 3.4 ABAC Lab |
| `is_account_group_member` function (used inside the mask) | `sql/language-manual/functions/is_account_group_member` | 3.3 FGAC Demo |
| Databricks security and compliance overview | `security/` | 3.2 Security Fundamentals |
| Customer-managed keys for encryption | `security/keys/customer-managed-keys` | 3.2 (discussion only) |
| Private connectivity (Private Link) | `security/network/` | 3.2 (discussion only) |
| IP access lists | `security/network/front-end/ip-access-list` | 3.2 (discussion only) |
| Delta Sharing (D2D and D2O sharing) | `delta-sharing/` | 3.1, 3.2 |
| Databricks Marketplace | `marketplace/` | 3.1, 3.2 |
| Clean Rooms | `clean-rooms/` | 3.1, 3.2 |

### A4. Identity, automation, and monitoring (Section 4)

| Topic | Path | Taught in |
|---|---|---|
| Manage users, groups, and service principals | `admin/users-groups/` | 4.1 Identity and Administration |
| Identity federation to workspaces | `admin/users-groups/best-practices` | 4.1 |
| Single sign-on (SAML 2.0 / OIDC) | `admin/users-groups/single-sign-on/` | 4.1 (discussion only) |
| SCIM provisioning from your identity provider | `admin/users-groups/scim/` | 4.1 (discussion only) |
| OAuth for service principals (short-lived credentials) | `dev-tools/auth/oauth-m2m` | 4.1, 4.3 |
| Databricks Asset / Declarative Automation Bundles | `dev-tools/bundles/` | 4.3 DAB Demo |
| Bundle settings reference (`databricks.yml`) | `dev-tools/bundles/settings` | 4.3 DAB Demo |
| Databricks CLI (`validate`, `deploy`, `run`, `destroy`) | `dev-tools/cli/` | 4.3 DAB Demo |
| Git folders for versioned development | `repos/` | 4.2, 4.3 |
| CI/CD on Databricks | `dev-tools/ci-cd/` | 4.2, 4.3 |
| System tables overview | `admin/system-tables/` | 4.4 Monitoring |
| Audit log system table (`system.access.audit`) | `admin/system-tables/audit-logs` | 4.4 Monitoring |
| Billing usage system table (`system.billing.usage`) | `admin/system-tables/billing` | 4.4 Monitoring |
| Verbose audit logging | `admin/account-settings/verbose-logs` | 4.4 Monitoring |
| Pipeline event log (`event_log()`) | `dlt/observability` | 4.4 Monitoring |
| SQL alerts | `sql/user/alerts/` | 4.3, 4.4 |
| Budget policies and budgets | `admin/account-settings/budgets` | 4.4 Monitoring |

---

## Section B — Adjacent public docs (not opened in class, safe to hand out)

| Topic | Path | Why a learner asks |
|---|---|---|
| Databricks SQL overview | `sql/` | "Where do I run the validation queries?" |
| AI/BI dashboards | `dashboards/` | Out-of-scope BI questions |
| Data profiling / quality monitoring | `lakehouse-monitoring/` | Follow-on to `EXPECT` constraints |
| Change data capture with `AUTO CDC` / SCD Type 2 | `dlt/cdc` | Section 1 CDC and SCD2 questions |
| Streaming tables in Databricks SQL | `tables/streaming` | "Streaming table vs materialized view?" |
| Materialized views | `optimizations/materialized-views` | "Streaming table vs materialized view?" |
| Delta Lake table optimization (predictive optimization) | `optimizations/` | Performance questions (out of scope for tuning) |
| Unity Catalog best practices | `data-governance/unity-catalog/best-practices` | Catalog/metastore design at scale |
| Workspace and account limits | `resources/limits` | "How many workspaces/catalogs can I have?" |
| Databricks platform release notes | `release-notes/` | "Is this feature GA yet?" |
| Databricks REST API reference (**cloud-neutral**) | https://docs.databricks.com/api/workspace/introduction | Automation questions beyond the CLI |
| Account REST API reference (**cloud-neutral**) | https://docs.databricks.com/api/account/introduction | Account-level identity/workspace automation |
| Databricks SDK for Python (**cloud-neutral**) | `dev-tools/sdk-python` | Scripting account and workspace objects |
| Terraform provider | `dev-tools/terraform/` | "Can I do DAB-style IaC for workspaces?" |

---

## Section C — Blogs, architecture guidance, and training (cloud-neutral)

| Resource | URL | Use it for |
|---|---|---|
| Databricks Well-Architected Lakehouse framework | https://docs.databricks.com/aws/en/lakehouse-architecture/ | The architecture pillars behind Sections 1–4 |
| Databricks Security and Trust Center | https://www.databricks.com/trust | Shared responsibility model questions |
| Databricks Security Best Practices | https://www.databricks.com/trust/security-features/best-practices | Section 3 hardening follow-ups |
| Databricks blog | https://www.databricks.com/blog | Launch/announcement questions |
| Databricks Academy (self-paced catalog) | https://www.databricks.com/learn/training/home | Prerequisites and out-of-scope topics |
| Databricks documentation home (AWS) | https://docs.databricks.com/aws/en/ | Docs search entry point; "where do I look this up?" |

**"Where do I ask a question after class?"** Answer in this order, using only the entries above:
(1) the relevant Section A doc path for the learner's cloud, (2) the docs home above as a search
entry point, (3) the Academy catalog for a prerequisite or follow-on course, and (4) their own
account/workspace admin team for anything account-specific (metastore, SSO, budgets, workspace
creation), since those require entitlements no doc page can grant. The public Databricks Community
forums are also a reasonable destination — name them in words rather than pasting a URL, because
that host blocks automated link checks and is intentionally not stored here (see maintenance note).

Prerequisite / follow-on Academy courses to name when a question is out of scope: *Databricks SQL
Warehousing Fundamentals*, *Data Management and Governance with Unity Catalog*, *Delta Lake
Essentials*, *Databricks Platform Administration*, *Automated Deployment with Databricks Asset
Bundles*.

---

## Link guardrails

1. **Public Databricks documentation only.** Never share internal company references with a
   learner — internal shortlinks, Confluence or wiki pages, Google Docs, slide decks, roadmap
   or field-only material. Provenance tags live only in the maintainer-only column of
   `faq.md` Section 1 and are never surfaced in an answer.
2. **No competitor or third-party sources.** Do not link Snowflake, BigQuery, Redshift, Fabric,
   dbt, or vendor blogs — even when the lesson mentions them as federation sources. Describe the
   Databricks-side behavior and link the Databricks federation page instead.
3. **Never invent a URL.** Only emit paths that appear in this file. If a learner asks for a page
   that is not here, say what the page is called, point at the nearest listed path, and offer the
   docs search entry point for their cloud prefix.
4. **Match the learner's cloud.** Always append to the correct prefix; do not hand an AWS URL to
   an Azure learner. If the cloud is unknown, give the AWS link and say the other two exist.
5. **Don't promise feature availability from a link.** Preview/GA status changes; route those to
   `release-notes/` and mark the answer as perishable.
6. **Sealed content is never a link problem.** Do not link to solution notebooks, instructor
   guides, or anything that hands over a graded lab answer (`1.4`, `3.4`, `4.3` bundle YAML).
7. **Only store URLs that pass an automated check.** Every full URL in Sections B and C must
   return 200 to an unauthenticated request. Public Databricks properties that sit behind bot
   protection (notably the Community forums) fail that check even though they load in a browser —
   refer to them by name instead of storing the URL, so the bundle stays verifiably green.

## Maintenance note

Paths were extracted from the `en_us` teaching notebooks for this course (Sections 1–4 plus
`AGENDA`, `PREREQUISITES`, `LAB_ENVIRONMENT_OVERVIEW`, `0 - Required Setup`) and last
link-checked on 2025-06-11. Databricks docs are reorganized periodically and several Section 3/4
topics (ABAC, governed tags, budget policies) are fast-moving — re-run a link check before each
delivery cycle and re-vet any path that 301-redirects into a different product area.

**Removed on purpose:** the Databricks Community forums URL (`community.databricks.com`) was a
valid public resource but returns a non-200 to automated link checking because the host blocks
bot requests, which held `links:resolve` at a permanent warn. It is referenced by name in
Section C instead, and the AWS documentation home was added as the docs-search entry point that
guardrail 3 requires. If a future link checker can authenticate a real browser request, the row
can be restored after manual verification. Owner: course TA-skills maintainer.
