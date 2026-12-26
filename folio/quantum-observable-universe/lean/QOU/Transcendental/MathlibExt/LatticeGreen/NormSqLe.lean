import Mathlib.Analysis.Fourier.AddCircleMulti
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The symbol on the circle

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 norm_sq_le
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

/-- Jordan's inequality on the circle: `1 - cos 2πu ≥ 8 ‖u‖²`. -/
theorem norm_sq_le (u : UnitAddCircle) : 8 * ‖u‖ ^ 2 ≤ 1 - (fourier 1 u).re := by
  obtain ⟨x, hx, rfl⟩ : ∃ x : ℝ, |x| ≤ 1 / 2 ∧ (x : UnitAddCircle) = u := by
    obtain ⟨x, hx, rfl⟩ := AddCircle.coe_image_Icc_eq (1 : ℝ) (-1 / 2) ▸ mem_univ u
    exact ⟨x, by rw [abs_le]; constructor <;> linarith [hx.1, hx.2], rfl⟩
  have h1 : ‖(x : UnitAddCircle)‖ = |x| :=
    (AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).2 (by rwa [abs_one])
  have h2 : (fourier 1 (x : UnitAddCircle)).re = Real.cos (2 * Real.pi * x) := by
    rw [fourier_coe_apply, show 2 * (Real.pi : ℂ) * Complex.I * (1 : ℤ) * x / (1 : ℝ)
      = ((2 * Real.pi * x : ℝ) : ℂ) * Complex.I by push_cast; ring, Complex.exp_ofReal_mul_I_re]
  have hpi := Real.pi_pos
  have h3 := Real.cos_le_one_sub_mul_cos_sq (x := 2 * Real.pi * x) (by
    rw [abs_mul, abs_of_pos (by positivity : 0 < 2 * Real.pi)]; nlinarith)
  rw [h1, h2, sq_abs]
  have : 2 / Real.pi ^ 2 * (2 * Real.pi * x) ^ 2 = 8 * x ^ 2 := by field_simp; ring
  linarith

end LatticeGreen
