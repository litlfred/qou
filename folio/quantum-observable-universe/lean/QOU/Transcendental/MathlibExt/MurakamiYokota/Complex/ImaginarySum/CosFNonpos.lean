import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ImaginarySum.CosFNonneg

/-!
# The sum for imaginary parameters: `cosF_nonpos`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cosF_nonpos`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

variable {b y : ℝ}

/-- the last factors are not positive -/
theorem cosF_nonpos (hs : |b| ≤ 1 / 10) {x : ℝ} (h0 : 2 * Real.pi - (|b|) ≤ x)
    (h1 : x ≤ 2 * Real.pi + b) : cosF b x ≤ 0 := by
  have hpi := Real.pi_gt_three
  have hb := abs_nonneg b
  have : Real.cos (|b|) ≤ Real.cos (|2 * Real.pi - x|) :=
    Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith)
      (abs_le.2 ⟨by linarith [le_abs_self b], by linarith⟩)
  rw [Real.cos_abs, Real.cos_abs, Real.cos_two_pi_sub] at this
  rw [cosF]; linarith

end MathlibExt.MurakamiYokota
