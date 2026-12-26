import QOU.Transcendental.Observations.BianeConcentration.CellIntegral

/-!
# The factor of one cell in Biane's equation (1.1)

A tent over the content `c` contributes the factor `(c - z)² / ((c - 1 - z)(c + 1 - z))` to the exponential.

Archimedean step: T1 exp_integral_tentSlope

-- Ref: [biane2001] eq. (1.1) (arXiv math/0006111v2)
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open MeasureTheory

/-- The integral over the slope of one tent exists, and its exponential is the factor of the cell. -/
theorem exp_integral_tentSlope {z : ℂ} (hz : z.im ≠ 0) (c : ℤ) :
    Integrable (fun x : ℝ => ((tentSlope (x - c) : ℝ) : ℂ) / ((x : ℂ) - z)) ∧
    Complex.exp (∫ x : ℝ, ((tentSlope (x - c) : ℝ) : ℂ) / ((x : ℂ) - z)) =
      ((c : ℂ) - z) / ((c : ℂ) - 1 - z) / (((c : ℂ) + 1 - z) / ((c : ℂ) - z)) := by
  have hi : ∀ a b : ℝ, Integrable ((Set.Ioc a b).indicator fun x : ℝ => ((x : ℂ) - z)⁻¹) := fun a b =>
    ((((Complex.continuous_ofReal.sub continuous_const).inv₀ (ofReal_sub_ne_zero hz)).integrableOn_Icc).mono_set
      Set.Ioc_subset_Icc_self).integrable_indicator measurableSet_Ioc
  simp only [tentSlope_mul]
  refine ⟨(hi _ _).sub (hi _ _), ?_⟩
  rw [integral_sub (hi _ _) (hi _ _),
    integral_indicator measurableSet_Ioc, integral_indicator measurableSet_Ioc,
    ← intervalIntegral.integral_of_le (by linarith), ← intervalIntegral.integral_of_le (by linarith),
    Complex.exp_sub, exp_integral_inv_sub hz, exp_integral_inv_sub hz]
  push_cast; rfl

end QOU.Observations.BianeConcentration
