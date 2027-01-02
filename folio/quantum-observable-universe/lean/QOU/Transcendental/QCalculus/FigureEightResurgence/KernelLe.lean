import QOU.Transcendental.QCalculus.FigureEightResurgence.OneSubDivSinh

/-!
# An integrable majorant

One step of the chain in `FigureEightResurgence.lean`.

Use `1 − r/sinh r ≤ r²/2` for small `r` and `≤ 1` for large `r`.

Archimedean step: T2 kernel_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `(1 − r/sinh r)/r² ≤ 2/(1 + r²)`, and the same with the weights that occur below. -/
theorem kernel_le {r : ℝ} (hr : 0 < r) :
    0 ≤ (1 - r / Real.sinh r) / r ^ 2 ∧ (1 - r / Real.sinh r) / r ^ 2 ≤ 2 * (1 + r ^ 2)⁻¹ := by
  obtain ⟨h1, h2⟩ := one_sub_div_sinh hr
  have h3 : 0 < r / Real.sinh r := div_pos hr (Real.sinh_pos_iff.2 hr)
  refine ⟨by positivity, ?_⟩
  rw [← div_eq_mul_inv, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [sq_nonneg r]

end QOU.QCalculus.FigureEightResurgence
