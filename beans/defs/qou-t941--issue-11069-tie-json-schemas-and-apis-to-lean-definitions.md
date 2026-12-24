---
# qou-t941
$schema: bean/1.0.0
title: 'Issue #11069: Tie JSON schemas and APIs to Lean definitions (design + mockups)'
status: draft
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-23T07:14:30Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/11069 (no bean was named in it).
Merged PRs that reference it: #11070, #11120, #11235, #11241, #11250.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

Owner, 2026-12-03: *"where appropriate for APIs, we should tie them as tightly to things like lean definitions. make sure schemas (e.g. JSON) can be consistent as much as possible..... look at using existing harness API/UML/json for that. I want to see mockups and existing UML"*

Design first. No implementation PR until a direction is picked.

## Mockups and existing UML
Private artifact page: https://claude.ai/artifact/R7JT6P2hgFEcrRUEtW7mHT (existing harness UML, a drift table, three options with mockups).

## What exists
- Generated UML from JSON Schema in cat-harness: `uml/harness-schemas.puml`, `uml/harness-object-model.puml` (generator `cat-harness-tools/scripts/gen-uml-overview.ts`). Each class carries `<<json: XSchema>>` and a glossary link.
- `cat-harness:leanRef` KG term (`cat-harness/ns/content/v1.jsonld`), resolver `cat-harness-tools/schemas/formal-ref.ts`, `lean-packages.ts`.
- qou: block `lean.ref` (1,610), `glossary-lean-links.json` (#11068 adds `modelTerms`), `schemas/qou-types.ts` (`GlossaryEntry.lean_name`), `tool-defs` io `$type`.

## Drift measured on main (grep-level, not elaborated Lean)
| link | agree | drift |
|---|---:|---|
| block `lean.ref` → declaration in source | 1,275 | 316 bare-name only, 19 not found (e.g. `QOU.Confinement.TLIsXXZChain`) |
| glossary `scopeNote` "Lean: …" → defining block's `lean.ref` | 199 | 87 differ, 20 none |
| `proof-objects.json` | | 106 objects vs 1,610 refs, legacy `lean.decl` shape and paths |
| Rust `hecke_engine::gr

[... truncated; see the issue]

2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Kept open. Done: lean-ref check and tags (#11070, #11120), Rust hub table and layout (#11235, #11250), BPMN step (#11241), source-link tags and inherited coverage (#11323). Open: Python API chips (needs #11252 rows), sending satisfies: to cat-harness I/O contracts (needs Carl's card), official markovZ declaration (14 copies), coverage backlog (1,742 items, 38 tagged).

2026-12-05: Python API chips in PR #11739; cat-harness satisfies-links next (Carl's standing pick on the Do both card).

## 2026-12-15 — re-checked against merged PRs (milestone drain, batch D)
The issue was already checked against its merged PRs in the 2026-12-05 triage (comment on the issue), and its open items still stand. No PR merged since then settles them. Stays todo; the issue stays open.

## 2026-12-23 — parked until the stability milestone closes

Owner card tap 07:13:41Z 2026-12-23, verbatim option "Keep them parked" on "Keep six paused or design items parked until stabilization ends?" (thread "Drain the stability backlog chores"). Status set to draft, out of the stability count; set it back to todo when qou-5vkl closes.
