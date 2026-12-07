import Mathlib.Tactic

/-!
# Algebraic half of `QOU.Archimedean.integer_stability_alpha_pos`

Strangler split: the context, the Coulomb coefficient `a_C = (q − q⁻¹)·λ_C`
and its positivity need no real power. The leading coefficient is stated for
an arbitrary positive scale `c` standing in for `A^{1/3}`; the real power
itself is supplied behind the archimedean cut in
`QOU.Transcendental.MassTheory.IntegerStability`.
-/

namespace QOU.Archimedean

/-- Abstract nuclear-binding-energy context. -/
class IntegerStabilityContext where
  /-- The substrate parameter `q`, with `q > 1`. -/
  q : ℝ
  q_gt_one : 1 < q
  /-- Coulomb scale `λ_C > 0`. -/
  lam_C : ℝ
  lam_C_pos : 0 < lam_C
  /-- Pauli asymmetry coefficient `a_A > 0`. -/
  a_A : ℝ
  a_A_pos : 0 < a_A
  /-- The mass number `A ≥ 1`. -/
  A : ℕ
  A_pos : 0 < A
  /-- The intercept `δ(A)`. -/
  δ_A : ℝ

/-- The Coulomb coefficient `a_C = (q − q⁻¹) · λ_C`.  Positive at
    `q > 1` since both factors are positive. -/
noncomputable def coulombCoeff (ctx : IntegerStabilityContext) : ℝ :=
  (ctx.q - ctx.q⁻¹) * ctx.lam_C

/-- The quadratic-leading coefficient with the volume factor `c` (`= A^{1/3}`) as a
parameter: `α = a_C / c + a_A / A`. -/
noncomputable def alphaCoeffOf (ctx : IntegerStabilityContext) (c : ℝ) : ℝ :=
  coulombCoeff ctx / c + ctx.a_A / (ctx.A : ℝ)

/-- **Coulomb coefficient is positive at `q > 1`**. -/
-- Ref: [leitner2026] quantum-observable-universe/archimedean-universe/integer-stability.md
theorem coulombCoeff_pos (ctx : IntegerStabilityContext) :
    0 < coulombCoeff ctx := by
  unfold coulombCoeff
  -- `q − q⁻¹ > 0` since `q > 1`, and `λ_C > 0` by hypothesis.
  have h_q_sub_inv : 0 < ctx.q - ctx.q⁻¹ := by
    rw [sub_pos]
    have : ctx.q⁻¹ < 1 := inv_lt_one_of_one_lt₀ ctx.q_gt_one
    linarith [ctx.q_gt_one]
  exact mul_pos h_q_sub_inv ctx.lam_C_pos

/-- `α > 0` whenever the volume factor `c` is positive. -/
theorem alphaCoeffOf_pos (ctx : IntegerStabilityContext) {c : ℝ} (hc : 0 < c) :
    0 < alphaCoeffOf ctx c := by
  unfold alphaCoeffOf
  have h_A_pos : (0 : ℝ) < ctx.A := by exact_mod_cast ctx.A_pos
  have h_first : 0 < coulombCoeff ctx / c := div_pos (coulombCoeff_pos ctx) hc
  have h_second : 0 < ctx.a_A / (ctx.A : ℝ) := div_pos ctx.a_A_pos h_A_pos
  linarith

end QOU.Archimedean
