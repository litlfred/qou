# Does the paper prescribe the total charge N? (2026-12-26)

Follows `2026-12-26-charged-matter-coupling.md`: contact dimension 3, a doublet ψ on S³ with θ = lη and |f| = T/l, where T = 1/2 or 3/2. There κcT³ = 2l², so one number (N, or l/c, or κ/c)
is free. Here N is the integral of |ψ|² over the base sphere. Measured G is not used.

## Answer

**One rule would do it. Main uses it in several remarks and examples but does not prove it, and one remark says it is only expected.** On these solutions the weight q(p) = 1 + c|f| is constant. If that constant is the deformation parameter q of the ring, then

    κ/c = 2 / (T (q − 1)²),        N = 2πT q (3q − 1) / (q − 1).

For T = 1/2 this is κ/c = 4/(q − 1)²; for T = 3/2 it is κ/c = 4/(3(q − 1)²). Both, and N/2π, lie in ℚ(q). Lean: `coupling_of_weight_iff`, `charge_of_weight`.

**Status of the rule.** `rem:c-aether-via-levi` says that over ℝ the categorical parameter "evaluates to" the field q(p), and `ex:aether-parameter-brings` reads a local q(p) from the braiding, without a curvature
formula. `rem:aether-parameter-interpolation` says that this specialisation is expected, and that the characterisation it would follow from is not established. So the formula is conditional. It is not adopted.

**What it is not.** It is not Newton's constant: κ is measured in the unit of θ in which c = 1, and nothing on main ties that unit to a mass (`2026-12-26-contact-unit-and-mass-unit.md`). It is also a different function of q from
G_q = q²/(q − 1)⁴ of `def:gravitational-constant`, and nothing relates the two.

## The other candidates

| Rule | Result |
|---|---|
| ψ has norm 1 | No solution over the base, or, for c = 1, over all of S³ or for the measure of total mass 1, where \|a\|² > 2 (`two_lt_amplitude`). `prop:positive-definite-dagger` asks only for a positive norm, not norm 1. |
| Flux quantisation | A = tη is a global form on S³, so no flux is quantised. Its phase 2πt around a Reeb circle is π modulo 2π in both cases, whatever κ is. |
| ħN is 2π times an integer | A family: for T = 1/2, c/l = 4(m − 1)/3 with m ≥ 2. Main gives no such rule and no m. |
| Residue 1 (`conj:topological-charge-quantization`) | A residue of the observer trace, not an integral of \|ψ\|². Nothing on main relates them. |
| The scale of θ in the paper's examples, with c = 1 | `ex:categorical-reeb-derivation-su2` uses the standard form, l = 1, so q(p) = 1 + T, which is 3/2 or 5/2 (`weight_of_unit_scale`), and κ/c = 16 or 16/27. `ex:reeb-su2` has a factor ½ in ξ; read as i times that matrix it gives l = 2, q(p) = 5/4 or 7/4, and κ/c = 64 or 64/27. The two disagree, and neither is stated as a rule for the action. `def:categorical-reeb` only asks for θ(ξ) = 1, which fixes no l. |
| Flow period 2π/ħ (`rem:discrete-planck-step`) as the Reeb period, c = 1 | l = 1/ħ allows only T = 3/2, with q(p) = 3/2 and κ/c = 16/3. The block states it for the rotation of a coordinate, not for the θ of the action. |
| The holonomy of `def:reeb-bundle` | Its phase is 2π/[2]_q. For real q > 0 it equals the phase of A only at q = 1 (`holonomy_forces_one`), where ħ = 0. So for q ≠ 1 that connection is not this A. |

**The rules compete.** A rule that fixes l makes q(p) a fixed rational number, so it is compatible with q(p) = q only for that one value of q.

## What is still chosen

1. The identification of q(p) with q.
2. The sign of the matter term, or equivalently which doublet: this decides between T = 1/2 and T = 3/2, a factor 3 in κ/c.
3. The doublet and S³. On another bundle T may differ, and κ/c with it.
4. The metric in |∇_Hψ|²: here its area form is dθ. With dθ(X, JX) = 2|X|² instead, T is 2 or 0 (no charged solution), and the formula for general T still holds for T = 2.
5. Contact dimension 3. `def:q-yang-mills-levi` is stated for F⁺, which needs dimension 5.

## A slip found on the way

In `ex:categorical-reeb-derivation-su2` the stated form and derivation give θ(ξ) = |β|² − |α|², not 1: with ξα = iα and ξβ = −iβ the two terms have opposite signs. With the minus sign in front of the α terms the
value is 1. This does not affect the scale used above, and the block is not changed here.

## Limits

The search for rules was a text search on main for normalised states, quantised charges and fluxes, and Reeb periods, plus a reading of the definitions named here. A rule stated in other words could have been missed.

**Not in Lean:** that q(p) is constant on these solutions, the flux and holonomy statements beyond the algebra, the family for integral ħN/2π, and everything listed in the preceding note. An independent review checked the note and led to
corrections, which are included.
