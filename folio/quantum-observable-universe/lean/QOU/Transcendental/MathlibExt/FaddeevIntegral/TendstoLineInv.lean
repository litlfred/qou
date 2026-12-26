/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `tendsto_line_inv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- `1/(t + ic)` tends to `0` as `|t|` grows. -/
theorem tendsto_line_inv (c : ℝ) {l : Filter ℝ} (hl : Tendsto (fun t : ℝ => |t|) l atTop) :
    Tendsto (fun t : ℝ => ((t : ℂ) + c * I)⁻¹) l (𝓝 0) := by
  refine tendsto_inv₀_cobounded.comp (tendsto_norm_atTop_iff_cobounded.1 (tendsto_atTop_mono (fun t => ?_) hl))
  simpa using abs_re_le_norm ((t : ℂ) + c * I)

end Complex.Faddeev
