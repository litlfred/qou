---
# qou-sfxj
$schema: bean/1.0.0
title: Kirchhoff over a commutative ring R with divided powers (algebraic half)
status: completed
type: task
priority: normal
created_at: 2026-11-29T18:40:00Z
updated_at: 2026-12-22T22:28:56Z
parent: qou-tpzf
---

Owner 2026-11-29: R is the commutative base ring of the category; divided powers allowed. Restate the algebraic half of MathlibExt/Electrical over CommRing R: KCL/KVL, Green identity with gamma_2 (no 1/2), Kron as Schur complement with unit pivots, naturality, Foster given a Green function, solutions affine; replace 'connected' by 'reduced Laplacian is a unit' (= spanning-tree polynomial is a unit, matrix-tree). Positivity results stay over ordered fields.
## Done when
A RingKirchhoff.lean over CommRing R with these statements, and the ordered-field versions shown to be instances.

## Progress 2026-11-29
Merged in #10410 (`RingKirchhoff.lean`): RNetwork over CommRing, kcl, sum_lap, green, green_symm (no 1/2), green_self_order, green_self_dpow (gamma_2 via Mathlib DividedPowers), starMesh_lap (unit pivot), ofNetwork. Remaining: Foster given a Green function, solutions affine / Dirichlet with unit reduced Laplacian, matrix-tree link.
- 2026-11-29: Merged #10414 (RingFoster: solutions_affine, foster_grounded, foster_of_unit with redLap/greenGround). Remaining: matrix-tree identification det(redLap) = spanning-tree polynomial.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Status in-progress -> todo. No update since 2026-11-30 or earlier and no live owner in the 2026-12-03 swarm status (/mnt/project-files/swarm-status/status.md, section 4). Not closed: the bean's own open items still stand. Nothing in the body was changed. Re-claim with `beans update <id> --status in-progress` when working it.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).


## 2026-12-22, backlog lane 2 (evening)

The remaining item, the matrix-tree identification, is proved: `MathlibExt/Electrical/MatrixTree.lean`, `det_redLap_eq_sum_trees` (det of the reduced Laplacian = sum over spanning trees of the product of conductances, over any commutative ring), `isUnit_redLap_iff`, `foster_of_isUnit_treePoly`. Standard axioms, no sorry. On the local branch lane2-next, not on main yet; close when it merges.


## 2026-12-22, backlog lane 2 (evening)

PR 17536 merged into main 2026-12-22T22:18Z (b2f27ad6ce). The last remaining item, the matrix-tree identification, is on main: `RNetwork.det_redLap_eq_trees` (MathlibExt/Electrical/MatrixTree.lean:342), with `isUnit_redLap_iff` and `foster_of_isUnit_treePoly` (SpanningTreeCount.lean). Closed.
