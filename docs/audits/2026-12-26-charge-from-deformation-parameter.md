# Does the paper prescribe the total charge N? (2026-12-26)

Follows `2026-12-26-charged-matter-coupling.md`: contact dimension 3, a doublet ψ on S³ with θ = lη and |f| = T/l, where T = 1/2 or 3/2. There κcT³ = 2l², so one number (N, or l/c, or κ/c)
is free. Here N is the integral of |ψ|² over the base sphere. Measured G is not used.

## Answer

**One rule would do it, and main states it only as an expectation.** On these solutions the weight q(p) = 1 + c|f| is constant. If that constant is the deformation parameter q of the ring, then

    κ/c = 2 / (T (q − 1)²),        N = 2πT q (3q − 1) / (q − 1).

For T = 1/2 this is κ/c = 4/(q − 1)²; for T = 3/2 it is κ/c = 4/(3(q − 1)²). Both lie in ℚ(q) (`coupling_of_weight_iff`, `charge_of_weight`).

**Status of the rule.** `rem:c-aether-via-levi` says that over ℝ the categorical parameter "evaluates to" the field q(p). `rem:aether-parameter-interpolation` says that this specialisation is expected and that the
characterisation it would follow from is not established. So the formula is conditional. It is not adopted.

**What it is not.** It is not Newton's constant: κ is measured in the unit of θ in which c = 1, and nothing on main ties that unit to a mass (`2026-12-26-contact-unit-and-mass-unit.md`). It is also a different function of q from
G_q = q²/(q − 1)⁴ of `def:gravitational-constant`, and nothing relates the two.

## The other candidates

| Rule | Result |
|---|---|
| ψ has norm 1 | No solution, for the base, for all of S³, or (c = 1) for the measure of total mass 1, where \|a\|² > 2 (`two_lt_amplitude`). `prop:positive-definite-dagger` asks only for a positive norm, not norm 1. |
| Flux quantisation | A = tη is a global form on S³, so no flux is quantised. Its phase 2πt around a Reeb circle is π modulo 2π in both cases, whatever κ is. |
| ħN is 2π times an integer | A family: for T = 1/2, c/l = 4(m − 1)/3 with m ≥ 2. Main gives no such rule and no m. |
| Residue 1 (`conj:topological-charge-quantization`) | A residue of the observer trace, not an integral of \|ψ\|². Nothing on main relates them. |
| Reeb field of period 2π, with c = 1 | `def:categorical-reeb` normalises the generator of the circle action. If its dual form is the θ of the action, then l = c, so q(p) = 1 + T, which is 3/2 or 5/2 (`weight_of_unit_scale`). Then κ/c = 16 or 16/27. |
| The holonomy of `def:reeb-bundle` | Its phase is 2π/[2]_q. For real q > 0 it equals the phase of A only at q = 1 (`holonomy_forces_one`), where ħ = 0. So for q ≠ 1 that connection is not this A. |

**Two rules exclude each other.** The period-2π rule makes q(p) a fixed rational number, so it cannot hold together with the rule above unless q is 3/2 or 5/2.

## What is still chosen

1. The identification of q(p) with q.
2. The sign of the matter term, or equivalently which doublet: this decides between T = 1/2 and T = 3/2, a factor 3 in κ/c.
3. The doublet and S³. On another bundle T may differ, and κ/c with it.
4. The metric in |∇_Hψ|²: here its area form is dθ. With dθ(X, JX) = 2|X|² instead, T is 2 or 0, and the formula for general T still holds for T = 2.
5. Contact dimension 3. `def:q-yang-mills-levi` is stated for F⁺, which needs dimension 5.

## Limits

The search for rules was a text search on main for normalised states, quantised charges and fluxes, and Reeb periods, plus a reading of the definitions named here. A rule stated in other words could have been missed.

**Not in Lean:** that q(p) is constant on these solutions, the flux and holonomy statements beyond the algebra, the family for integral ħN/2π, and everything listed in the preceding note.
