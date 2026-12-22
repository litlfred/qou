/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralHeight

/-!
# The value does not depend on the chosen height

Archimedean step: T3 `stripValue_eq`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- The value does not depend on the chosen height. -/
theorem stripValue_eq (hg : LineBelow c b) (hg' : LineBelow c b⁻¹) (h0 : 0 < w.re) (h1 : w.re < b.re + b⁻¹.re) :
    stripValue b w = expNegIntegral c b w := by
  have h : ∃ c, LineBelow c b ∧ LineBelow c b⁻¹ := ⟨c, hg, hg'⟩
  unfold stripValue; rw [dif_pos h]
  exact expNegIntegral_height h.choose_spec.1 h.choose_spec.2 hg hg' h0 h1

end Complex.Faddeev
