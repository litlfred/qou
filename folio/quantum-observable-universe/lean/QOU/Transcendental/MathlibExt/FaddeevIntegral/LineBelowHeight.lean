/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# Faddeev's integral: an explicit admissible height

Archimedean step: T3 `lineBelow_height`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- `height b` is admissible for `b` and `1/b`. -/
theorem lineBelow_height {b : ℂ} (hb : 0 < b.re) : LineBelow (height b) b ∧ LineBelow (height b) b⁻¹ := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hn := normSq_pos.2 hb0
  have hr : 0 < b⁻¹.re := by rw [inv_re]; positivity
  have hn' := normSq_pos.2 (inv_ne_zero hb0)
  have h1 : 0 < b.re / normSq b := by positivity
  have h2 : 0 < b⁻¹.re / normSq b⁻¹ := by positivity
  have h0 : 0 < height b := mul_pos Real.pi_pos (lt_min h1 h2)
  have key : ∀ r n : ℝ, 0 < r → 0 < n → height b ≤ Real.pi * (r / n) → height b * n < 2 * Real.pi * r := by
    intro r n hr hn h
    have h3 := mul_le_mul_of_nonneg_right h hn.le
    rw [mul_assoc, div_mul_cancel₀ _ hn.ne'] at h3
    linarith [mul_pos Real.pi_pos hr]
  exact ⟨⟨h0, hb, key _ _ hb hn (mul_le_mul_of_nonneg_left (min_le_left _ _) Real.pi_pos.le)⟩,
    ⟨h0, hr, key _ _ hr hn' (mul_le_mul_of_nonneg_left (min_le_right _ _) Real.pi_pos.le)⟩⟩

end Complex.Faddeev
