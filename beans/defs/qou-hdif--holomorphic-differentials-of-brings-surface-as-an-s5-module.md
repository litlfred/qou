---
# qou-hdif
$schema: bean/1.0.0
title: 'The holomorphic differentials of Bring''s surface are the traceless vectors of C^5 with the sign twist'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T04:12:00Z
updated_at: 2026-12-27T04:12:00Z
parent: qou-5vkl
---

Cited (farkas-kra1992) in `prop:strand-charges-are-holomorphic-differentials` item 3, and quoted in the Scope of `prop:bring-weierstrass-point-orbits` (action of a transposition on the differentials).

Goal: on every Riemann surface of Bring's curve, a linear isomorphism from the vectors a in C^5 with sum zero to the holomorphic 1-forms (`ReyesCaroccaCorrected.holomorphicForms`), with pullback by the permutation pi equal to sgn(pi) times the permutation of a.

Route, no Hodge star and no triangulation. Along the curve, z and dz are both orthogonal to 1, z, z^2. So z_i dz_j - z_j dz_i is one form L times plus or minus the Vandermonde determinant of the other three coordinates. L has degree -1 and takes the sign of the permutation. The forms (sum a_i z_i) L are holomorphic, because three coordinates differ at each point, and there are four of them, which is the genus. The algebra holds over every commutative ring.

## Done when
- [x] A theorem with no `sorry` or axiom states it.
- [ ] An agent other than the author has read the statement and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27: proved, `RiemannSurfaceField.bring_forms_representation` (axioms propext, Classical.choice, Quot.sound). Issue #20441. Local commit 931577f811 on `claude/bring-forms-g0novz`, not pushed; copies in the project folder `milestone-drain-2026-12-22/round5/bring-forms/`. New page `prop:bring-holomorphic-differentials`; two citing pages corrected. Waiting for the second reader.
