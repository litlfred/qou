import QOU.MassTheory.MTower.ColourFidelity
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Core.ColourFidelityRealAlgebra

/-!
# `ColourFidelityReal`, step 1 of 3: `colourWeight_hasSum`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ColourFidelityReal.lean`.

Archimedean step: T2 colourWeight_hasSum
-/

set_option autoImplicit false

namespace QOU.MTower.ColourFidelity

theorem colourWeight_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (colourWeight q q⁻¹) ((q + q⁻¹) ^ 2) := by
  rw [show colourWeight q q⁻¹ = fun k => ((q ^ (k + 1) - q⁻¹ ^ (k + 1)) / (q - q⁻¹)) /
    (q + q⁻¹) ^ k from funext (colourWeight_eq_div q)]
  have hq0 : 0 < q := by linarith
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hqi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hb : 0 < q + q⁻¹ := by linarith
  have hh : q - q⁻¹ ≠ 0 := by linarith
  set b := q + q⁻¹ with hbdef
  have r1lt : q / b < 1 := by rw [div_lt_one hb]; linarith
  have r2lt : q⁻¹ / b < 1 := by rw [div_lt_one hb]; linarith
  have g1 := (hasSum_geometric_of_lt_one (by positivity) r1lt).mul_left (q / (q - q⁻¹))
  have g2 := (hasSum_geometric_of_lt_one (by positivity) r2lt).mul_left (q⁻¹ / (q - q⁻¹))
  have hs := g1.sub g2
  convert hs using 1
  · funext k
    rw [div_pow, div_pow, pow_succ, pow_succ]
    field_simp
  · have e1 : 1 - q / b ≠ 0 := by linarith
    have e2 : 1 - q⁻¹ / b ≠ 0 := by linarith
    have e3 : q ^ 2 - 1 ≠ 0 := by nlinarith
    have e4 : -1 + q ^ 2 ≠ 0 := by nlinarith
    rw [hbdef] at e1 e2 ⊢
    field_simp
    ring

end QOU.MTower.ColourFidelity
