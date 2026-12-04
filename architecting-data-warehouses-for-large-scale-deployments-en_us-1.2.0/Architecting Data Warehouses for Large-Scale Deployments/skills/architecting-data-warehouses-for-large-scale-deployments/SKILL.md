---
name: architecting-data-warehouses-for-large-scale-deployments
description: >-
  Course-specific grounding for the Databricks instructor-led course
  "Architecting Data Warehouses For Large-Scale Deployments" (advanced; 4 sections —
  Efficient Data Ingestion and Storage, Multi-Workspace Strategy, Security and
  Governance at Scale, Identity and Administration). Use this skill when a learner or
  instructor asks about this course's lessons, labs, or lab environment: cloud storage
  and landing-zone design, batch vs. streaming ingestion, Lakeflow Connect, Spark
  Declarative Pipelines (streaming tables, materialized views, EXPECT constraints,
  CDC/SCD Type 2), Lakehouse Federation and foreign catalogs, account/workspace/metastore
  hierarchy, multi-workspace patterns and anti-patterns, Unity Catalog at scale
  (catalogs vs. metastores, RBAC, FGAC row filters/column masks/dynamic views, ABAC
  governed tags and policies), data sharing vs. replication (D2D/D2O, Marketplace,
  Clean Rooms), enterprise security (shared responsibility, Private Link, CMK,
  exfiltration controls), identities (users/groups/service principals, SSO, SCIM,
  OAuth vs. PAT), Git folders, Declarative Automation Bundles (DABs) and GitOps, and
  auditing/monitoring with system tables. Read course_pack.md for the concept map and
  where each topic is taught, links.md for cloud-prefixed documentation paths, faq.md
  for vetted and draft Q&A plus course facts (bakehouse_incoming.landing_zone volume,
  bronze/silver/gold schemas, shared_warehouse), misconceptions.md for false premises
  to correct, and best_practices.md for the practices the course teaches and why.
  Pair with the course-teaching-assistant skill, which supplies the behavior layer.
---

# Architecting Data Warehouses For Large-Scale Deployments — course grounding

This skill is the **course-specific knowledge pack** for *Architecting Data Warehouses
For Large-Scale Deployments*; it carries no behavior of its own and must be paired with
the reusable **course-teaching-assistant** skill, which owns the TA persona, the hint
ladder for judgment questions, sealed-solution handling for graded labs, and the
public-Databricks-sources-only link policy. When a question touches this course, load
`course_pack.md` first to locate the topic in the teaching order (Section 1 ingestion
and storage → Section 2 multi-workspace strategy → Section 3 security and governance →
Section 4 identity, deployment, and monitoring) and to respect scope boundaries — SQL
and Delta Lake fundamentals, query tuning, BI/dashboard authoring, and ML/GenAI are out
of scope, and several Section 3–4 topics (SSO, SCIM, Private Link, customer-managed
keys, budget policies) are discussed rather than configured because they need account
admin access. Use `links.md` to answer with the right cloud-prefixed documentation path
(default AWS: `https://docs.databricks.com/aws/en/<path>`), `faq.md` for vetted SME
answers, draft instructor answers, and the concrete lab facts learners ask about,
`misconceptions.md` to correct false premises such as "more workspaces means better
isolation" or "a column mask hides data from everyone", and `best_practices.md` for the
architecture recommendations with their reason and the failure they prevent. Never paste
a completed lab answer for the `<FILL_IN>` cells in *1.4 Lab — Ingestion and
Transformation using Lakeflow* or the ABAC steps in *3.4 Lab*: those are sealed, so give
one hint at a time and point back to the matching 1.3 or 3.3 demo. Treat anything marked
DRAFT in `faq.md` as pending instructor review, and keep every learner-facing citation on
public Databricks documentation.
