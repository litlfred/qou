---
# qou-hdif
$schema: bean/1.0.0
title: 'The holomorphic differentials of Bring''s surface are the traceless vectors of C^5 with the sign twist'
status: completed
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
- [x] An agent other than the author has read the statement and signed here.
- [x] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27: proved, `RiemannSurfaceField.bring_forms_representation` (axioms propext, Classical.choice, Quot.sound). Issue #20441. Local commit 931577f811 on `claude/bring-forms-g0novz`, not pushed; copies in the project folder `milestone-drain-2026-12-22/round5/bring-forms/`. New page `prop:bring-holomorphic-differentials`; two citing pages corrected. Waiting for the second reader.

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author). **Signed**: the statement of `RiemannSurfaceField.bring_forms_representation` with `form`, `tangent`, `pullback`, and the texts in `paper/`. Read, not compiled again by me.

- Not vacuous: `exists_bring_surface` gives such an X; F is pinned by the embedding and the equations, Φ by its action on the coordinates, L by its kernel, its zeros and surjectivity onto the space `holomorphicForms X` (the one that defines the genus), of dimension 4.
- Direction: F(Φπ·p)(π i) = c·F(p)(i) moves the coordinate at i to π(i), and Σ a_j y_j at the image point is c·Σ a_{π i} x_i, so π^*ω_a = sgn(π) ω_{a∘π} is right. Then g ↦ (g⁻¹)^* is a left action, a ↦ sgn(g) a∘g⁻¹, which is [4,1] ⊗ sgn = [2,1,1,1].
- Independent check of the sign: a transposition has 6 fixed points, so 6 = 2(2h - 2) + 6 gives h = 1 for the quotient, and its trace on the differentials is 1 - 3 = -2. The trace on [4,1] is 2. So the sign twist is needed.
- The page on Weierstrass points: weight 1 follows from `reyesCaroccaThm2` (direction from Bring's curve), the total weight from `exists_weierstrass_finset`, and the 3 + 1 split from (iii). Right.
- Item 3 of the strand page: the split between proved and cited is honest.

Small additions, no further reading needed:
1. Proof page, (i): say the other direction, all a_i equal gives ω_a = 0 because Σ x_i = 0. Name the source of "the genus is 4".
2. Proof page, the residue: when x_l = x_k the comparison still holds (take q with the two different values as roots), so the formula is true for all orderings. One clause.
3. Strand page, item 3: say that g acts by (g⁻¹)^*. Also say why the surface of the Bring map is the curve: it has genus 4 and 120 automorphisms (`card_biholo_genus_four`). Every automorphism of S₅ is inner, so the two copies of S₅ give isomorphic representations.

2026-12-27: merged with PR #20446 (5d7a276405 2026-12-27T05:26:33Z).
