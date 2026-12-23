---
# qou-hstb
$schema: bean/1.0.0
title: Homological stability for GL_N(R) in Lean, any coefficients, fields and rings of integers included
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-22T23:11:06Z
updated_at: 2026-12-23T00:18:30Z
parent: qou-g7f9
---

Item 2 of qou-g7f9 (issue #17599). Interface agreed with the lead thread: for each n an explicit N(n) such that `KTheory.homologyMap k` of the inclusion `levelGL R N ≤ levelGL R (N+1)` is bijective in degree n for all N ≥ N(n), for any commutative coefficient ring k. Stay on `levelGL` (no Matrix).

## Claimed
Session https://claude.ai/code/session_01Qmmkt7AzQgyMqDFTWau7EB, project thread "Prove homological stability for GL_N", branch `claude/project-thread-7txkb2`. No PR before an owner card.

## Route (on paper; nothing here is proved until a slice below says so)
levelGL R N acts on sequences of pairs (v_i, φ_i) with φ_i(v_j) = δ_ij. Stabilisers are the smaller levelGL. Long exact sequences replace the spectral sequence. First ring condition: every linear form on R^(s+1) kills a unimodular vector (s = 1: fields, PIDs; s = 2: Dedekind domains). Target range N(n) = 2s(n+1).

## Slices
1. acyclicity of the complex of split frames in a range
2. transitivity and stabilisers
3. group homology: Shapiro for a transitive G-set, conjugation acts trivially, the long-exact-sequence argument
4. the theorem, instances for fields and Euclidean domains / PIDs
5. Dedekind domains, so rings of integers
6. finite stable rank (van der Kallen 1980), and sharper ranges

## Status
Slices 1 to 6 compile on branch `claude/project-thread-7txkb2` (commit 97cbb72912), no sorry, axioms propext / Classical.choice / Quot.sound only. Not on main, no PR yet (owner card open); stacked on #17775.
- `KTheory.homologyMap_levelGL_bijective_of_stableRange`: any ring of stable range s ≥ 1, range n ≥ 2q+s+1; `..._stableGL_...` for GL_n → GL.
- `stableRange_one_of_isLocalRing`, `stableRange_two_of_isDedekindDomain` (range 2q+3).
- `KTheory.homologyMap_levelGL_bijective`: rings with `KillsUnimodular s R`, range 2s(q+1); for s = 1 (principal ideal domains, Bézout domains) this is 2q+2, one better than stable range 2 gives.
Not done: Bass's theorem that a noetherian ring of dimension d has stable range d+1; optimal ranges.

## Done when
Slices 1 to 6 are on main with no sorry and no new axioms. A slice on its own does not finish this bean.
