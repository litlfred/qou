---
# qou-en18
$schema: bean/1.0.0
title: "GAP: eight electrical modules stay in MathlibExt until their linear-map or matrix content has a ring-first home"
status: in-progress
type: task
priority: normal
tags:
    - lean-hierarchy
    - strangler
created_at: 2026-12-28T05:20:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg1
---

Split from qou-en17 on the swarm manager's A+B choice (2026-12-28 04:24Z, for the owner's 01:29Z ask "do lean refactor so paper content is light"): leave these in `MathlibExt/Electrical/` (one in `ToricConicOpt/`) with this bean saying why, and restate only the two Facet files.

Why each stays (measured with `scripts/strangler-ratchet-diff.py`, slice 4 of the stability drain, bean qou-en17 2026-12-28 section):

| module | debt inside `QOU/` | why a mechanical restatement does not clear it |
|---|---|---|
| MarkovKron, MarkovKronBlock, MarkovKronLadder | pre-transcription stage 3 (`LinearMap`, `→ₗ[`) | the subject is a linear map `E : A →ₗ[k] B`; the map is the content, not a convenience *(ring-first Stage-T2 relocation in Ready PR `#21703`)* |
| TetFlipWindow | stage 4 (`Matrix`) | statements are about explicit matrices *(ring-first Stage-T2 relocation in Ready PR `#21703`)* |
| CartanMaxwellContinuumLimit | stage 4; under Transcendental also matrix-use 51 | Cartan matrices are the subject *(owner post-`#21168`/`#21664` disposition below)* |
| ConstructiveStrataClassification | stage 4; matrix-use 19 | matrix strata are the subject *(owner post-`#21168`/`#21664` disposition below)* |
| ToricConicOpt.ElectricalCollisionSaddle | stage 4; matrix-use 18 | Hessian matrices are the subject *(owner post-`#21168`/`#21664` disposition below)* |
| TopologicalFoldingRebound | stage 4 (`[Field`) and stage 3 (`LinearMap`) | both a field and a linear map *(owner post-`#21168`/`#21664` disposition below)* |

Moving any of them under `QOU/Transcendental/` instead gives `transcendental-per-theorem` and `matrix-use` crossings, so no destination is free.

Done when: each module either has a ring-first restatement (matrices as `Fin n → Fin n → R` sums, linear maps as explicit `R`-module data the paper's ratchets accept) that crosses no ratchet and is moved to `QOU/Electrical/`, or the owner rules on its split/relocation disposition. Never grow a baseline to move one.

## 2026-12-30 03:05Z — Owner Decision Card Approved (`Question 2`) + Ready PR `#21703` (`4 / 8` Modules, `9/9 PASS`)

- **Owner ruling (`2026-12-30 ~02:51Z`, Question 2):**
  1. **Approved opening Ready Lean-only PR immediately** for the **4** completed Stage-T2 ring-first electrical modules (`TetFlipWindow`, `MarkovKron`, `MarkovKronBlock`, `MarkovKronLadder`): opened **[`litlfred/qou#21703`](https://github.com/litlfred/qou/pull/21703)** (`Closes #21702`, branch `claude/en18-electrical-ringfirst-2026-12-30` @ `a8f5d8d78b010c097c0b65c1c0a921339cb256b5`, **`9/9 PASS`** on `merge-guard`, `0` strangler-ratchet growth).
  2. **Approved post-`#21168` / post-`#21664` disposition for the remaining 4 physics-coupled modules (`TopologicalFoldingRebound`, `CartanMaxwellContinuumLimit`, `ConstructiveStrataClassification`, `ToricConicOpt.ElectricalCollisionSaddle`):** once PR `#21168` and 5-volume split PR `#21664` merge onto `main`, relocate the physics-coupled modules into `QOU/` (with ring-first restatement so zero strangler baseline grows) and split their pure `[CommRing]` algebraic/combinatorial lemmas upstream into `MathlibContrib`.

## Progress Reconciliation (`2026-12-30T17:35Z`)
- Reconciliation (`2026-12-30T17:35Z` on `origin/main @ 50ff25cfb8c`): First `4 / 8` electrical modules (`TetFlipWindow`, `MarkovKron`, `MarkovKronBlock`, `MarkovKronLadder`) **landed** at Stage `T2` via PR `#21703` (`10c2b50db17b`). **Still open:** remaining `4 / 8` physics-coupled modules (`TopologicalFoldingRebound`, `CartanMaxwellContinuumLimit`, `ConstructiveStrataClassification`, `ToricConicOpt.ElectricalCollisionSaddle`) sequenced after `#21168`.
