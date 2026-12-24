---
# qou-wdkt
$schema: bean/1.0.0
title: 'Formalise Wada–Kitano: the Wada quotient is the Reidemeister torsion (4₁ exterior, Fig8ExactTorsion)'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - muon
created_at: 2026-12-18T18:00:00Z
updated_at: 2026-12-24T11:41:00Z
parent: qou-sd9s
---

Citation-to-formalise bean (owner, 2026-12-11: "external citation counts as a proof.... but then needs bean to formalize in lean").

`QOU/MassTheory/MuonConditional/Fig8ExactTorsion.lean` (PR litlfred/qou#15483) proves over any commutative ring with ω² + ω + 1 = 0 that det Φ(∂r₂/∂x) = T_N · det(Φ(z) − 1) for N = 2, 4, 6 and both spin lifts, with `Kern.det` proved equal to the Leibniz determinant. It cites, and does not prove:

1. The Wada quotient is the Reidemeister torsion of the knot exterior. M. Wada, *Twisted Alexander polynomial for finitely presentable groups*, Topology 33 (1994) 241–256, doi:10.1016/0040-9383(94)90013-2. T. Kitano, *Twisted Alexander polynomial and Reidemeister torsion*, Pacific J. Math. 174 (1996) 431–442, doi:10.2140/pjm.1996.174.431.
2. The peripheral signs (meridian trace ±2, longitude trace −2, both checked in Lean) are Park's spin-structure labels (ε_m, ε_ℓ). J. Park, *Reidemeister torsion, complex volume and Zograf infinite product for hyperbolic 3-manifolds*, Geom. Topol. 23 (2019) 3687–3734, arXiv:1712.08270, §5.

Done when: a Lean statement over a commutative ring (Kern operators, no Matrix, no ℝ) identifies the Wada quotient of a two-generator one-relator presentation with the torsion of the presentation 2-complex, and Fig8ExactTorsion uses it.


## Design (2026-12-22, proton-mass thread)
Basis-free layer, no Matrix: M free finite over a commutative ring, d1 : M -> M x M, m |-> ((X-1)m, (Z-1)m); d2 : M x M -> M, (u,v) |-> A u + B v with A = Phi(dr/dx), B = Phi(dr/dz); d2 d1 = 0 is the Fox fundamental formula. For any section S (d2 S = id) the Milnor torsion is tau_S = det(d1.coprod S). Key identity, no invertibility or exactness needed: [[A,B],[0,1]] * [[X-1,S1],[Z-1,S2]] = [[0,1],[Z-1,S2]], so det A * tau_S = (-1)^n det(Z-1). Hence tau is independent of S when det A is a nonzerodivisor, and the Wada quotient det A / det(Z-1) = (-1)^n / tau (Kitano).
Blocker found: Mathlib has no basis-free block-triangular det on M x M (only det_prodMap, det_comp). Proving det[[A,B],[0,1]] = det A and det[[0,1],[C,D]] = (-1)^n det C needs a Matrix bridge (fromBlocks), and a new file using the identifier Matrix fails matrix-use --check (NEW). Options: a MathlibExt helper allowed by the matrix-to-end skill item 4 (needs a baseline decision), or prove the two block lemmas on Kern directly (needs Kern det multiplicativity, not yet in Fig8ExactTorsion). Owner card cmsg_01H9cBvdoT3vcjHkS7QAyTqg5x8tiph2wjuNimWC284ju3 pending.


2026-12-22: kitano and torsion_indep proved on branch claude/two-term-torsion-2026-12-22 (523d9a84195), QOU/Algebra/TwoTermTorsion.lean, on top of qou-i7ip. Remaining for Done-when: Fig8ExactTorsion uses it, which needs a bridge Kern.det K = LinearMap.det (Kern.toEnd K); the obvious proof names Matrix.det_apply (matrix-use ratchet).



## 2026-12-24 00:53Z claimed
Claimed by 'Derive electric charge from braid writhe'. The general torsion theorem is on main (PR 17434). What is left is the bridge Kern.det K = LinearMap.det (Kern.toEnd K), proved without Matrix.det_apply, and its use in Fig8ExactTorsion.



## 2026-12-24 02:11Z electric charge thread (relayed)
The bridge is proved in litlfred/qou#18626, which is with the merge steward. Kern.det_toEnd gives LinearMap.det (Kern.toEnd K) = Kern.det K over any commutative ring without Matrix. Fig8WadaKitano.lean applies the Wada–Kitano identity to the figure-eight relator: T_N·τ = 1 for N = 2, 4, 6 and both lifts. Close this bean when 18626 merges. Still cited: that the presentation complex has the torsion of the knot exterior (Kitano 1996), and Park's names for the two spin structures.

## 2026-12-24 11:41Z — closed post-merge (qou-bstl audit)
Verified landed on `origin/main` (`c02fe860a7a`) via merged PR #18626 (`c155eeebc4f`, closes #18624): `QOU/MassTheory/MuonConditional/Fig8WadaKitano.lean` (305 lines, 0 sorry, `Kern.det_toEnd` & `kitano_word`, `T_N · τ = 1` for N = 2, 4, 6) is on `origin/main`.
