import QOU.Transcendental.MassTheory.CategoricalMassAtOneReal.HbarLogBounds

/-!
# QOU.Transcendental.MassTheory.CategoricalMassAtOneReal — Real `log q` Instantiation

Instantiates the strict-ordered-ring cut bounds of `QOU/MassTheory/CategoricalMassAtOne.lean`
with `L = Real.log q` (`(q - 1)/q ≤ log q ≤ q - 1` for `q ≥ 1`).

The earlier steps of this file are a chain of modules under `CategoricalMassAtOneReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 cell_energy_ratio_ge
-/

namespace QOU.MassTheory.CategoricalMassAtOne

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
