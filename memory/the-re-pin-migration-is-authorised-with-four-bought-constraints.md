---
$schema: folio-memory/v1
id: the-re-pin-migration-is-authorised-with-four-bought-constraints
label: stable
summary: "the re-pin migration is authorised, with four bought constraints"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
references:
  - kind: agent
    id: convention-auditor
---
Owner, 2026-08-15: *"we want proton unless for an explicit reason (like
comparison on proton vs muon results). otherwise pin proton"* / *"fix all,
even if not visible."* Scope: bean `qou-1c4y`.

**Read `q0-pin-migration.md` in this directory before running any of it.** The
first attempt broke `main` for **208 producers** (`qou-m9xp`), and the four
constraints that came out of it are not optional: never re-pin the
anchor-DEFINING witness; the muon anchor keeps its definition; a comparison
producer needs both pins via a per-process override; and the manifest
reclassification and the witnesses it re-pins are **one change**. That file
also records why "empty `ideal_muon` in the manifest" is a disabling rather
than a migration, and the producers that refuse a proton run by design.

_Converted 2026-12-27 from `.claude/agent-memory/convention-auditor/memory-stable.md` (owner card "Traps and stable facts only")._
