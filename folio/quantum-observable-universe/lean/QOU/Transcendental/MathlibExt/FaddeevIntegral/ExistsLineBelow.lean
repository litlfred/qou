/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowHeight

/-!
# There is a height admissible for `b` and `1/b`

Archimedean step: T3 `exists_lineBelow`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b : ℂ}

/-- There is a height admissible for `b` and `1/b`. -/
theorem exists_lineBelow (hb : 0 < b.re) : ∃ c, LineBelow c b ∧ LineBelow c b⁻¹ :=
  ⟨height b, lineBelow_height hb⟩

end Complex.Faddeev
