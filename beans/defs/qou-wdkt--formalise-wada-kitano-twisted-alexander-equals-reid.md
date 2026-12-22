---
# qou-wdkt
$schema: bean/1.0.0
title: 'Formalise Wada–Kitano: the Wada quotient is the Reidemeister torsion (4₁ exterior, Fig8ExactTorsion)'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - cited-result
    - muon
created_at: 2026-12-18T18:00:00Z
updated_at: 2026-12-22T15:20:08Z
parent: qou-sd9s
---

Citation-to-formalise bean (owner, 2026-12-11: "external citation counts as a proof.... but then needs bean to formalize in lean").

`QOU/MassTheory/MuonConditional/Fig8ExactTorsion.lean` (PR litlfred/qou#15483) proves over any commutative ring with ω² + ω + 1 = 0 that det Φ(∂r₂/∂x) = T_N · det(Φ(z) − 1) for N = 2, 4, 6 and both spin lifts, with `Kern.det` proved equal to the Leibniz determinant. It cites, and does not prove:

1. The Wada quotient is the Reidemeister torsion of the knot exterior. M. Wada, *Twisted Alexander polynomial for finitely presentable groups*, Topology 33 (1994) 241–256, doi:10.1016/0040-9383(94)90013-2. T. Kitano, *Twisted Alexander polynomial and Reidemeister torsion*, Pacific J. Math. 174 (1996) 431–442, doi:10.2140/pjm.1996.174.431.
2. The peripheral signs (meridian trace ±2, longitude trace −2, both checked in Lean) are Park's spin-structure labels (ε_m, ε_ℓ). J. Park, *Reidemeister torsion, complex volume and Zograf infinite product for hyperbolic 3-manifolds*, Geom. Topol. 23 (2019) 3687–3734, arXiv:1712.08270, §5.

Done when: a Lean statement over a commutative ring (Kern operators, no Matrix, no ℝ) identifies the Wada quotient of a two-generator one-relator presentation with the torsion of the presentation 2-complex, and Fig8ExactTorsion uses it.
