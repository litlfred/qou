/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpInvBound
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousExpInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.DifferentiableAtExpInv

/-!
# The kernel `1/(e^{at}-1)`

Archimedean step: T3 `kernelFamily_expInv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a : ℂ}

/-- The kernel `1/(e^{at}-1)`. -/
theorem kernelFamily_expInv {c : ℝ} {a : ℂ} (h : LineBelow c a) : KernelFamily (fun a x => expInv a (contour c x)) re a where
  cont := h.eventually.mono fun _ h => continuous_expInv h
  diff := h.eventually.mono fun _ h => differentiableAt_expInv h
  bound := expInv_bound h
  rho := continuous_re.continuousAt

end Complex.Faddeev
