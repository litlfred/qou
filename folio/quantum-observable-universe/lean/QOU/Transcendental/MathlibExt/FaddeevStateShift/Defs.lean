import QOU.Transcendental.MathlibExt.FaddeevStateKernel
import QOU.Transcendental.MathlibExt.DoublePoleLineShift

/-!
# `FaddeevStateShift`: definitions

The overview is in `FaddeevStateShift.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

noncomputable section

/-- `w · extension b w`, continued to `w = 0`. -/
def regExtension (b w : ℂ) : ℂ :=
  extension b (w + b) * (-(2 * Real.pi * I * b) * dslope exp 0 (2 * Real.pi * I * b * w))⁻¹

/-- `w² · stateKernel b ζ w`, continued to `w = 0`. -/
def stateNumer (b ζ w : ℂ) : ℂ :=
  regExtension b w ^ 2 * exp (-(Real.pi * I * (w ^ 2 - (b + b⁻¹) * w))) *
    exp (2 * Real.pi * I * ζ * w)

end

end Complex.Faddeev
