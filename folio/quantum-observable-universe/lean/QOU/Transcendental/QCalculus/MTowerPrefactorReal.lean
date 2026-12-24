import QCalculus.BraidKnot.MTowerPrefactor
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Archimedean `HasSum` Specialization of `MTowerPrefactor` (`ℝ`, `q > 1`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QCalculus/BraidKnot/MTowerPrefactor.lean`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MTowerPrefactor

/-- The radial weights `q^{−(2m+1)}` sum to `1/(q − q⁻¹)` for `q > 1`. -/
theorem radial_weights_hasSum (q : ℝ) (hq : 1 < q) :
    HasSum (fun m : ℕ => q⁻¹ ^ (2 * m + 1)) (1 / (q - q⁻¹)) := by
  have hq0 : 0 < q := by linarith
  have hr0 : 0 ≤ q⁻¹ ^ 2 := by positivity
  have hr1 : q⁻¹ ^ 2 < 1 := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    have h0 : 0 ≤ q⁻¹ := by positivity
    nlinarith
  have hg := (hasSum_geometric_of_lt_one hr0 hr1).mul_left q⁻¹
  have hfun : (fun m : ℕ => q⁻¹ * (q⁻¹ ^ 2) ^ m) = fun m : ℕ => q⁻¹ ^ (2 * m + 1) := by
    funext m; rw [← pow_mul, pow_succ]; ring
  rw [hfun] at hg
  convert hg using 1
  have hne : q ≠ 0 := hq0.ne'
  have h2 : q ^ 2 - 1 ≠ 0 := by nlinarith
  field_simp

/-- Real-order wrapper for `markov_param_convD_units`. -/
theorem markov_param_convD (q : ℝ) (hq : 0 < q) :
    q - 1 / (q + q⁻¹) = q ^ 3 / (q ^ 2 + 1) := by
  have h := markov_param_convD_units (Units.mk0 q hq.ne')
    (Units.mk0 (q ^ 2 + 1) (by positivity)) rfl
  simpa [Ring.inverse_eq_inv', div_eq_mul_inv] using h

end QOU.BraidKnot.MTowerPrefactor
