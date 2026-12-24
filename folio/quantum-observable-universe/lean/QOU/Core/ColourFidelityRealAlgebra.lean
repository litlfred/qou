import QOU.MassTheory.MTower.ColourFidelity
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal`
unchanged, in the same namespace, so every downstream name still resolves.
-/

set_option autoImplicit false

namespace QOU.MTower.ColourFidelity

/-- Over `ℝ` the ring colour weight at `qi = q⁻¹` is the quotient
`((q^{k+1} − q^{−(k+1)})/(q − q⁻¹))/(q + q⁻¹)^k`. -/
theorem colourWeight_eq_div (q : ℝ) (k : ℕ) :
    colourWeight q q⁻¹ k = ((q ^ (k + 1) - q⁻¹ ^ (k + 1)) / (q - q⁻¹)) / (q + q⁻¹) ^ k := by
  simp only [colourWeight, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem colourWeight_pos_real {q : ℝ} (hq : 1 < q) (k : ℕ) : 0 < colourWeight q q⁻¹ k := by
  have hq0 : 0 < q := by linarith
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hqi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  exact colourWeight_pos (mul_inv_cancel₀ hq0.ne') hq
    (isUnit_iff_ne_zero.mpr (by linarith)) (isUnit_iff_ne_zero.mpr (by linarith)) k

end QOU.MTower.ColourFidelity

