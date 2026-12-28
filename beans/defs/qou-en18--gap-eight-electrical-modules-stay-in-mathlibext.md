---
# qou-en18
$schema: bean/1.0.0
title: "GAP: eight electrical modules stay in MathlibExt until their linear-map or matrix content has a ring-first home"
status: todo
type: task
priority: normal
tags:
    - lean-hierarchy
    - strangler
created_at: 2026-12-28T05:20:00Z
updated_at: 2026-12-28T05:20:00Z
parent: qou-en17
---

Split from qou-en17 on the swarm manager's A+B choice (2026-12-28 04:24Z, for the owner's 01:29Z ask "do lean refactor so paper content is light"): leave these in `MathlibExt/Electrical/` (one in `ToricConicOpt/`) with this bean saying why, and restate only the two Facet files.

Why each stays (measured with `scripts/strangler-ratchet-diff.py`, slice 4 of the stability drain, bean qou-en17 2026-12-28 section):

| module | debt inside `QOU/` | why a mechanical restatement does not clear it |
|---|---|---|
| MarkovKron, MarkovKronBlock, MarkovKronLadder | pre-transcription stage 3 (`LinearMap`, `→ₗ[`) | the subject is a linear map `E : A →ₗ[k] B`; the map is the content, not a convenience |
| TetFlipWindow | stage 4 (`Matrix`) | statements are about explicit matrices |
| CartanMaxwellContinuumLimit | stage 4; under Transcendental also matrix-use 51 | Cartan matrices are the subject |
| ConstructiveStrataClassification | stage 4; matrix-use 19 | matrix strata are the subject |
| ToricConicOpt.ElectricalCollisionSaddle | stage 4; matrix-use 18 | Hessian matrices are the subject |
| TopologicalFoldingRebound | stage 4 (`[Field`) and stage 3 (`LinearMap`) | both a field and a linear map |

Moving any of them under `QOU/Transcendental/` instead gives `transcendental-per-theorem` and `matrix-use` crossings, so no destination is free.

Done when: each module either has a ring-first restatement (matrices as `Fin n → Fin n → R` sums, linear maps as explicit `R`-module data the paper's ratchets accept) that crosses no ratchet and is moved to `QOU/Electrical/`, or the owner rules it stays in MathlibExt for good. Never grow a baseline to move one.
