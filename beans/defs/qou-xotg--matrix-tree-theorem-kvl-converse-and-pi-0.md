---
# qou-xotg
$schema: bean/1.0.0
title: Matrix-tree theorem, KVL converse, and pi_0 / b_1 / ends per tower level
status: in-progress
type: task
created_at: 2026-11-29T18:05:00Z
updated_at: 2026-12-15T12:40:00Z
parent: qou-tpzf
---

Leftovers from the Kirchhoff work: (1) Kirchhoff's matrix-tree theorem (not in Mathlib as of the pinned rev; Foster was proved without it); (2) the KVL converse: an antisymmetric voltage with zero sum around every closed walk is d(phi) on a connected network; (3) per-level invariants for the towers: pi_0 and b_1 = |E| - |V| + pi_0 of each level, the space of ends as lim pi_0(G minus F_n), Mittag-Leffler / lim^1 for H^1 of the inverse system, Lueck approximation b1^(2) = lim b1(G_k)/index for HD/R level by level.
## Done when
(1) and (2) proved in MathlibExt/Electrical; (3) computed for the two-row TL Bratteli tower and the gamma^m tower.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).

## 2026-12-22 claimed
Thread "Work the backlog, lane 1 of 3 (evening)": item (1), the matrix-tree theorem, in MathlibExt/Electrical.

### Result
Item (1) proved: `MathlibExt/Electrical/MatrixTree.lean` on local branch wip-mtree (copy: /mnt/project-files/backlog-lanes-2026-12-20/lane1-MatrixTree.lean). `MatrixTree.matrix_tree` (LinearMap.det of the grounded Laplacian = sum over spanning trees), `det_groundLap` (Tutte, directed), `RNetwork.det_redLap_eq_trees`. Any CommRing, standard axioms, ratchets clean. Owner card asks whether to open the PR. Item (3) (per-level invariants of the towers) is not done.
