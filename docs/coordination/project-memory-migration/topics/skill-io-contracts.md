---
name: skill-io-contracts
description: Skill I/O contract rule (2026-12-04): every skill declares input/output; message root in bootstrap, 3 cores in cat-harness; PRs and open asks
metadata:
  type: project
  modified: 2026-12-04T08:16:40.713Z
---
Owner ruled 2026-12-04: a skill with no I/O contract is a defect. Owner card choice "A. Few shared cores, extend". Agent/human contracts are a markdown root plus enrichment. System-to-system contracts are plain schemas with no markdown. Reduce/reuse/recycle: extend one schema by $ref; more than 3 schema docs means consolidate. Goal: lower cognitive load. Rulings recorded in qou docs/coordination/owner-rulings.md.

Layout (owner: "keep minimium there" in bootstrap):
- message (markdown root): bootstrap, IRI https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json, generated from bootstrap-tools schemas/message.ts.
- target, findings, change-set: cat-harness schemas/skills/shared/, IRI https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/<name>.schema.json; each $refs the message IRI.
- Checks: kg-audit skill-contract-declared (critical) and skill-contract-cohesive. KG requirement req:skill-io-contract, satisfied by skills skill-registration, data-modelling, crdm-requirements-workflow.

PRs (merge order: bootstrap-tools/bootstrap, then cat-harness-tools/cat-harness, then the rest):
- bootstrap-tools 105, bootstrap 63
- cat-harness-tools 2617, cat-harness 1464
- core 938, sci 266, fhir 467, smart-base 459
- qou 11243 (119 local skills; merge thread may merge)

Open: who-iris needs the GitHub App before push. QA-report sibling will add optional source/run/fix fields to kg-qa/v1 KgFindingSchema; align the findings core afterwards.

**Why:** a contract is what lets a Tool and a skill be checked against each other.
**How to apply:** a new skill names a shared core first and writes its own contract only for extra fields.
