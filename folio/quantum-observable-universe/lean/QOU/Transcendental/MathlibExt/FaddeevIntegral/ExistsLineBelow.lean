/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# There is a height admissible for `b` and `1/b`

Archimedean step: T3 `exists_lineBelow`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b : ℂ}

/-- There is a height admissible for `b` and `1/b`. -/
theorem exists_lineBelow (hb : 0 < b.re) : ∃ c, LineBelow c b ∧ LineBelow c b⁻¹ := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hn := normSq_pos.2 hb0
  have hr : 0 < b⁻¹.re := by rw [inv_re]; positivity
  have hn' := normSq_pos.2 (inv_ne_zero hb0)
  have h1 : 0 < 2 * Real.pi * b.re / normSq b := by positivity
  have h2 : 0 < 2 * Real.pi * b⁻¹.re / normSq b⁻¹ := by positivity
  obtain ⟨c, h0, hc⟩ := exists_between (lt_min h1 h2)
  exact ⟨c, ⟨h0, hb, (lt_div_iff₀ hn).1 (hc.trans_le (min_le_left _ _))⟩,
    ⟨h0, hr, (lt_div_iff₀ hn').1 (hc.trans_le (min_le_right _ _))⟩⟩

end Complex.Faddeev
