---
# qou-tcvs
$schema: bean/1.0.0
title: 'Lean refactor: light papers, core and theme packages, write-ups'
status: in-progress
type: epic
priority: high
tags:
    - lean-hierarchy
    - lcc
created_at: 2026-12-28T01:32:09Z
updated_at: 2026-12-28T01:32:09Z
parent: qou-5vkl
---

Owner, 2026-12-28 (QOU project chat, verbatim): "Keep lean hierarchy and themes=lean package with extended mathlib contrib thematic areasa. add LCC as secondary hierarchy. Support multiple. And then write the human narrative like litlfred/marthlib for each lean package for the core library", "And do lean recactor so paper content is light", "Add as epic under stabilizer milestone", "(allow multiple LCC per paper as needed)".

Plan of record: Claude Doc "Lean package hierarchy", draft 3 (https://claude.ai/artifact/6e8YXyDJkiYyCuayAC7wTB).

Scope:
1. Classify every candidate module (script, then content read): table of module, target package, reason.
2. Create MathlibContrib (Mathlib areas and namespaces) and the theme packages (QuantumAlgebra, LowDimTopology, ArithmeticGeometry, QSeries, ComplexGeometry, RandomWalks, HomologicalAlgebra, ElectricalNetworks, OperatorAlgebras, ConicOptimization, AnalyticMechanics reserved).
3. Move one theme at a time out of the papers, leaving a one-line import shim at each old path, so content blocks and importers keep compiling. Up to about 4,346 paper modules are candidates.
4. Retire shims theme by theme (old files to fsh-guts, never deleted), updating lean.ref.
5. One mathlib4-style volume per core package (woven prose, lemma-box convention, lean-narrative-flow, blind QA).
6. Speculations gets its own package; reseed the Lean cache.

LCC is the second index: lists per scheme, first entry shelves. Papers: qou folio/classifications.json, checked by scripts/check-paper-classifications.py (PR #21091). Ingest skills: folio-assistant-core PR #1028.

Thread: "Propose Lean package hierarchy and refactor" in the QOU project. Branch claude/project-thread-qyour9.
