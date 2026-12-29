import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy

/-!
# Asymptotic uniqueness at a normal-crossing corner

Pentagon groundwork (Step 1 of `docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md`).

Near a corner `{a = 0} ∩ {b = 0}` of a normal-crossing divisor, a solution of the two-variable
KZ system is normalised by its asymptotics `F(a, b) a^X b^Y` with `F` holomorphic and
`F(0, 0) = 1`. This file proves that such a normalisation determines the solution: if
`F₁ a^X b^Y = F₂ a^X b^Y K` on a small real quadrant, then `K = 1` (`corner_eq_one`).

* `gauge_const` — **one-variable step.** If `U` is holomorphic at `0` and, along the real
  segment `(0, δ)`, `U(t) = t^X C t^{−X}`, then `C = U(0)` and `[X, U(0)] = 0`, provided every
  indicial operator `Y ↦ kY − [X, Y]` (`k ≥ 1`) is injective. Proof: `g(z) = z U'(z) − [X, U(z)]`
  is holomorphic at `0` and vanishes on `(0, δ)` (differentiate `t^X C t^{−X}` along the real
  line), so by the identity theorem it vanishes near `0`; the constant `U(0)` solves the same
  gauge equation, and `eventuallyEq_of_gauge` gives `U = U(0)` near `0`.
* `corner_eq_one` — apply `gauge_const` in `a` for each small fixed `β`, to
  `U(a) = F₂(a, β)⁻¹ F₁(a, β)`, giving `F₂(0, β)⁻¹ F₁(0, β) = β^Y K β^{−Y}`; then apply it again
  in `b` to `V(b) = F₂(0, b)⁻¹ F₁(0, b)`, giving `K = V(0) = 1`.

No commutation hypothesis between `X` and `Y` is needed.

Base: complete normed `ℂ`-algebra (archimedean by necessity). Sorry-free.

-- Ref: [leitner2026] docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md §2 Step 1

Archimedean step: T3 `cpowA_mul_cpowA_neg`. The remaining 8 statement(s) of this file are one per module in the `KZCorner/` chain; import `QOU.Transcendental.BraidsAndKnots.KZCorner.CornerEqOne` for all of them.
-/

namespace QOU.KZ.KZCorner
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- Lean v4.35 port: `NormedSpace.exp` now needs a `ℚ`-algebra structure; restrict scalars
from `ℂ` (as in `KZComplex`). -/
noncomputable local instance (priority := 10) normedAlgebraRatOfC2 : NormedAlgebra ℚ R :=
  NormedAlgebra.restrictScalars ℚ ℂ R

theorem cpowA_mul_cpowA_neg (X : R) (z : ℂ) : cpowA X z * cpowA (-X) z = 1 := by
  unfold cpowA
  rw [← NormedSpace.exp_add_of_commute (((Commute.refl X).neg_right.smul_left _).smul_right _),
    smul_neg, add_neg_cancel, NormedSpace.exp_zero]

end QOU.KZ.KZCorner
