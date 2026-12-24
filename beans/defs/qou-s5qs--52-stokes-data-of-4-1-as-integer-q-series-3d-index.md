---
# qou-s5qs
$schema: bean/1.0.0
title: '5.2 Stokes data of 4_1 as integer q-series (3D index), beside the Habiro route'
status: completed
type: task
priority: normal
tags:
    - constructive
created_at: 2026-11-28T19:58:00Z
updated_at: 2026-12-22T19:40:29Z
parent: qou-dk7p
---

Child of qou-gfsr (item 5, option 5.2), opened alongside 5.1 (qou-28qh), not instead of it. Owner pick 2026-11-28T19:50Z on the card "Track Stokes data as integer q-series for 4_1 in a new bean?" (option "Yes, open a bean under qou-gfsr"). Thread "Assess alien calculus for open gaps"; report https://claude.ai/artifact/1JqD2vjJhzDHNpnqZ1k5h8.

## Goal

Define the Stokes data of the figure-eight knot as ring elements, not quoted numbers: entries of the Stokes matrices as elements of Z((q^{1/2})), built from the Dimofte-Gaiotto-Gukov tetrahedral index

    I_Delta(m,e)(q) = sum_n (-1)^n q^{n(n+1)/2 - (n+e/2)m} / ((q)_n (q)_{n+m})

following Garoufalidis-Gu-Marino (arXiv 2012.00062), where the 4_1 Stokes constants are coefficients of 3D-index q-series (e.g. S+ diagonal 1 - 8q - 9q^2 + 18q^3 + 46q^4 + ...). No Borel transform and no Laplace integral outside QOU/Transcendental/. The identification "these are the Stokes constants of the resummed series" stays one cited statement inside the boundary.

## Plan (no Lean until the owner says go; share q-Pochhammer setup with qou-28qh P1)

1. Tetrahedral index over any CommRing as a formal Laurent series in q^{1/2}; well-definedness (finitely many terms per degree).
2. The 4_1 combination giving the Stokes entries; check the first coefficients against GGM eq. (21) as a decidable computation, not a fit.
3. Rewire `QOU/Nuclear/StokesDTBPSBridge.lean` and `QOU/StandardModel/StokesConstantQDimCategoricity.lean` to consume the ring elements instead of literal integers.
4. Boundary: the analytic identification enters as one hypothesis/citation in QOU/Transcendental/; shrink the boundary baseline if any analytic import goes away.

## Scope

Moves content to the algebraic side. Derives no physical number and closes no derivation gap. No empirical value in any proof.

## 2026-11-28 — stage 1 on branch claude/stokes-q-series-4-1-2026-11-28 (commit 92434a208, no PR yet; owner asked first)

- Lean `QCalculus/FigureEightStokesQSeries.lean`, sorry-free, axioms propext/Classical.choice/Quot.sound: G^0, G^1, E_1, W_{-1}, 2S^+, 2S^- over any CommRing as formal power series; cut-off independence proved; W_{-1}(0) = [[0,-2],[1,1]], det = 2, S^+(0) = [[1,3],[0,1]], S^-(0) = [[1,0],[-3,1]].
- Erratum found in GGM (5.59a) as printed in the v3 TeX source held at library/arxiv-2012.00062v3: left factor's first row has the wrong sign (gives S^+(0) = [[-1,-3],[0,1]], det S^+ = -1). Fixed independently by eq. (21): rotated 3D index from the DGG tetrahedral index gives 1 - 8q - 9q^2 + 18q^3 + 46q^4 + 90q^5 + 62q^6, matching (61).
- Probe `computations/probes/figure_eight_stokes_q_series_probe.py` + witness, int/Fraction only, 8/8 checks; det S^+ = 1 to q^8.
- Not yet: the tetrahedral index in Lean (needs Laurent series in q^{1/2}); integrality of S^+ beyond q^0; rewiring StokesDTBPSBridge / StokesConstantQDimCategoricity (plan step 3).

## Literature Handoff (2026-11-28)
- **OA Literature Handoff (`qou-oatr`, 2026-11-28, PR #10174 `f98cd3e35806`):** Ingested 10 OA transseries/resurgence works + linked `dimofte-gaiotto-gukov2014` on `origin/main`.

## 2026-12-03 — triage (dk7p dispatch)
State on main 7d3442341: stage 1 merged (#10142, `FigureEightStokesQSeries`); #10256 merged (`FigureEightRotated3DIndexConvention`: NZ weight cancellation, meridian degree bounds, CommRing sign derivation of S⁺). Not done: (1) the DGG tetrahedral index itself as a Laurent series in q^{1/2} in Lean (only degree bounds exist); (2) integrality of S⁺ beyond q⁰; (3) plan step 3 — `StokesDTBPSBridge` and `StokesConstantQDimCategoricity` still consume literal integers, neither imports the q-series file. Class: formalize-first work, not started this session (time-boxed on qou-28qh / qou-tr5s). Status left in-progress (claimed 2026-11-28, no live PR).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:32:47Z ("Complete the Standard Model and isotope results", round-5 lane F5)
FigureEightStokesDeterminant.lean (commit dcab23379c): S+ and S- exist over any commutative ring, the three-term recursion holds from the row m = -1, det W_{-1} = 2, and det S+ = det S- = 1 where 2 can be cancelled, all to every order in q. The m >= 0 case of GGM Theorem 9 was already on main (GGMFigureEight.det_WR). Plan step 3: StokesDTBPSBridge already reads its value 3 from StokesQZeroDTCount, not from a literal. Still open: the DGG tetrahedral index as a Laurent series in q^(1/2), its equality with S+ to all orders, and stokesDesc in StokesConstantQDimCategoricity, which is a truncated literal. The PR waits on an owner card.

## 2026-12-22T16:47:03Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** equality of the figure-eight 3D index with S+ to all orders; it is checked to q^12 only.

## 2026-12-22T17:51:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
The equality is proved for every power of q, on branch claude/project-thread-khtbm3 at 37e49cf3df (owner card open, not on main). `QOU/Nuclear/FourOneIndexStokes.lean`, `rotIndex_eq_stokes`: Ind^rot(0,1;q) of the figure-eight knot, built from the DGG tetrahedron coefficients `tetCoeff`, equals S+_11 = G^0_0 G^1_0; `rotIndex_odd`: no half-integral powers; `stokes_m01`: S+_12 from the same lattice sums. Route: the shifted sums satisfy the recursion of G_m in the shift, and are explicit far out. Correction to the notes above: the DGG index already existed in Lean (`TetIndexDegree.tetCoeff`), as did its triality.
**Missing before this can close:** the merge, and `stokesDesc` in `StokesConstantQDimCategoricity`, which is still a truncated literal.

## 2026-12-22T17:55:12Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Draft PR https://github.com/litlfred/qou/pull/17456 (issue #17455) carries the results at 81793316f7 (owner tapped "Open one PR", 2026-12-22T17:51Z). Merging waits on its own card.

## 2026-12-22T18:04:15Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Pushed to PR #17456 at 61448cba64 (owner tapped "Add to the open PR", 2026-12-22T18:03Z). Merging waits on its own card.

## 2026-12-22T19:40:29Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Merged to main in PR #17456 (owner approved the merge on a card, 2026-12-22 18:09Z; merged). Closing.
