import QOU.MassTheory.CategoricalMassAtOne
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# QOU.Transcendental.MassTheory.CategoricalMassAtOneReal — Real `log q` Instantiation

Instantiates the strict-ordered-ring cut bounds of `QOU/MassTheory/CategoricalMassAtOne.lean`
with `L = Real.log q` (`(q - 1)/q ≤ log q ≤ q - 1` for `q ≥ 1`).
-/

namespace QOU.MassTheory.CategoricalMassAtOne

/-- Dividing the cell energy `2 E₀ log q` by `c_q²` gives `2 m (1 - 1/q) log q`. -/
theorem cell_mass_eq (m q : ℝ) (hq : 1 < q) :
    (2 * (m * (1 / (q - 1)) ^ 2 * (1 - 1 / q)) * Real.log q) / (1 / (q - 1)) ^ 2
      = 2 * m * (1 - 1 / q) * Real.log q := by
  have := cell_mass_eq_of_cut m q (Real.log q) (isUnit_iff_ne_zero.mpr (by linarith))
  simpa only [Ring.inverse_eq_inv', one_div] using this

/-- For `q ≥ 1`, `0 ≤ (1 - 1/q) log q ≤ (q - 1)²`. -/
theorem hbar_log_bounds (q : ℝ) (hq : 1 ≤ q) :
    0 ≤ (1 - 1 / q) * Real.log q ∧ (1 - 1 / q) * Real.log q ≤ (q - 1) ^ 2 := by
  have := hbar_cut_bounds hq (isUnit_iff_ne_zero.mpr (by linarith)) (Real.log_nonneg hq)
    (Real.log_le_sub_one_of_pos (by linarith))
  simpa only [Ring.inverse_eq_inv', one_div] using this

/-- For `q > 1`, `2 / q² ≤ 2 log q / (q (q - 1))`. -/
theorem cell_energy_ratio_ge (q : ℝ) (hq : 1 < q) :
    2 / q ^ 2 ≤ 2 * Real.log q / (q * (q - 1)) := by
  have hq0 : 0 < q := by linarith
  have hlog : (q - 1) / q ≤ Real.log q := by
    have h := Real.add_one_le_exp (-Real.log q)
    rw [Real.exp_neg, Real.exp_log hq0] at h
    have : (q - 1) / q = 1 - q⁻¹ := by field_simp
    rw [this]; linarith
  have h := cell_energy_ratio_ge_of_cut (L := Real.log q) hq (isUnit_iff_ne_zero.mpr hq0.ne')
    (isUnit_iff_ne_zero.mpr (by linarith)) (by rwa [Ring.inverse_eq_inv', ← div_eq_mul_inv])
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using h

end QOU.MassTheory.CategoricalMassAtOne
