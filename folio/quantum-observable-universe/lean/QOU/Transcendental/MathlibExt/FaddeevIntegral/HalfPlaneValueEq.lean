/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ShiftRightEq

/-!
# The half-plane function from any admissible number of steps

Archimedean step: T3 `halfPlaneValue_eq`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- The half-plane function from any admissible number of steps. -/
theorem halfPlaneValue_eq (hb : 0 < b.re) (h0 : 0 < w.re) {n : ℕ} (h : InStripAfter n b w) : halfPlaneValue b w = shiftRight n b w :=
  shiftRight_eq hb (inStripAfter_ceil hb h0) h

end Complex.Faddeev
