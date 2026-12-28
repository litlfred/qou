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
updated_at: 2026-12-28T16:10:00Z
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

## 2026-12-28 16:10Z — MathlibContrib lives in the fork litlfred/mathlib4 (issue #21316)

Owner: "This includes the split to the little Fred mathlib fork" (12:59Z); card tap 15:52Z "Now, only port-free files". MathlibContrib is a Lake package in the `MathlibContrib/` directory of litlfred/mathlib4, required by commit from the qou paper lakefile. Batch 1 is 43 files: litlfred/mathlib4#36 and the qou branch claude/project-thread-jap8e4. Of 1,951 candidates, 790 are not touched by the 4.35 port (#20482); the other 1,161 wait for it. Each later batch is asked before its pull requests open. For lean-direct, build the package with scripts/lean-mathlib-contrib-direct.sh.

## 2026-12-28 — batch 2 in draft

Owner card tap 16:47Z "Move these 268 only". Drafts: litlfred/mathlib4#37 and qou #21334, stacked on mathlib4#36 and qou #21317. Merge order: mathlib4#36, qou #21317, mathlib4#37, qou #21334. Port-free files left: 479; ask before the next batch. 19 of those fail on Lean 4.35 and most of the rest mention qou in their text.
