---
# qou-hysr
$schema: bean/1.0.0
title: 'Gist §3.2: Formalize Kuperberg sl_3 spider 6-cycle irreducibility, [2]_q [10 choose 2]_q = [9]_q[10]_q bigon identity, and annular blob gluing'
status: in-progress
type: task
priority: normal
tags:
    - webs
    - alpha-em
    - lean
created_at: 2026-12-08T14:04:42Z
updated_at: 2026-12-26T22:28:40Z
parent: qou-o9iw
---

From Gist `35e9fe5c41880fc549b66e553a6bc00b` §3.2. (1) Prove over `[CommRing R]` the `9+1=10`-strand quantum exterior-square bigon identity `[2]_q * qBinom 10 2 = [9]_q * [10]_q` backing the non-Specht `alpha_EM^{-1}` factor alongside `AlphaEmParabolicCosetDim.lean`; (2) formalize Kuperberg (`10.1007/BF02101184`) `sl_3` spider tadpole/bigon/square degree reduction showing 6-cycles are non-collapsing; (3) verify and add `kuperberg1996`, `martin-saleur1994` (`10.1007/BF00739420`), and `morrison-walker2012` (`10.2140/gt.2012.16.1481`) to `folio/references/`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 drain (thread "Close Lean backing gaps and formalise gists")

Part (1) is already on main: `QOU.StandardModel.AlphaEmParabolicCosetDim.two_mul_qWedge2Dim q 9` proves [2]_q * qWedge2Dim q 10 = [9]_q [10]_q over any CommRing (qWedge2Dim q 10 = [10 choose 2]_q), and `quantum_schur_weyl_nine_ten` bundles it. Part (2), Kuperberg sl_3 spider reduction and 6-cycle irreducibility, is not started. Stays todo.

## 2026-12-19 part (2) Lean (thread "Finish colour SU(3) and strong CP")

Branch `claude/kuperberg-web-face-count-2026-12-19` (d163e07c0), file `QOU/EightfoldWay/KuperbergWebFaceCount.lean`, sorry-free, axioms propext/Classical.choice/Quot.sound, lean-direct rc 0. Proves the counting behind Kuperberg's elliptic/flat picture with Euler's formula as a hypothesis (Mathlib has no planar Euler formula): sum (6 - d_f) = 6 chi; a closed planar bipartite web has a face with <= 4 sides (circle, bigon or square); on a torus a non-elliptic web is all hexagons (hexagons are the flat faces, no relation applies); a disk web has sum_int (6-d) + sum_bd (4-e) = 6, so a non-elliptic disk web has a boundary face meeting <= 3 edges. Not done: the web embedding itself, the evaluation map, and linear independence of non-elliptic webs (Kuperberg's basis theorem). Math PR waits on an owner card. Stays todo.

## 2026-12-24 claim, part (2)
Thread "Clear stalled milestone items, part 2", issue #18685. PROVED in Lean over any commutative ring with generic q: the trivalent vertices as U_q(gl_d)-module maps, the bigon and square relations, that the stacked webs span the commutant on V^(tensor n) for every n and d, and the basis of six webs on three strands for d >= 3 (BraidKnotOctonion/WebSpan.lean). The PR follows once PR 18658 has merged. Open: linear independence of the non-elliptic webs for every n, which the paper does not use.

2026-12-24: PR 18692 MERGED; paper text is PR 18769.

## Progress 2026-12-24T13:18:09Z (PR #18769 merged; kept open)

- Paper text PR #18769 (`90a6a0b988`, merged 2026-12-24T13:11:13Z) landed on `origin/main` (alongside Lean PR #18692). Bean kept `in-progress` because linear independence of non-elliptic webs for general `n` and item (3) reference entries (`kuperberg1996`, `martin-saleur1994`, `morrison-walker2012` in `folio/references/`) remain open.

2026-12-26: item (3) is done: `kuperberg1996`, `martin-saleur1994` and `morrison-walker2012` are in `folio/references/` on main. What remains is linear independence of the non-elliptic webs for every n, which the paper does not use.
