---
# qou-hstb
$schema: bean/1.0.0
title: Homological stability for GL_N(R) in Lean, any coefficients, fields and rings of integers included
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-22T23:11:06Z
updated_at: 2026-12-22T23:48:47Z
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
Slices 1 to 5 compile on branch `claude/project-thread-7txkb2` (commit 1ba40d77c9), no sorry, axioms propext / Classical.choice / Quot.sound only. Not on main, no PR yet; stacked on #17775.
- `KTheory.homologyMap_levelGL_bijective`: any ring with `KillsUnimodular s R`, s ≥ 1, range n ≥ 2s(q+1).
- `killsUnimodular_of_chain`, `killsUnimodular_bezout`: s = 1. `killsUnimodular_dedekind`: s = 2, range n ≥ 4(q+1).
- `KTheory.homologyMap_levelGL_stableGL_bijective`, `..._stableGL_dedekind_bijective`: GL_n → GL.
Slice 6 is open. The present proof cannot give it: over k[x_1, .., x_m] localised at the origin the stable rank is 1, but the form (x_1, .., x_m) kills no unimodular vector. The step that restricts to the kernel of an arbitrary form has to be replaced.

## Done when
Slices 1 to 6 are on main with no sorry and no new axioms. A slice on its own does not finish this bean.
