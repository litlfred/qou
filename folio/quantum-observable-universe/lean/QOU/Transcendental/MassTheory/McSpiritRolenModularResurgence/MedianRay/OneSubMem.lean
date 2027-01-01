import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianRay.AnalyticAtRem

/-!
# The mean of two ray integrals is a median sum, and the series is modular resurgent: `one_sub_mem`

A step of `MedianRay`.

Archimedean step: T2 one_sub_mem
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

theorem one_sub_mem {x : ℂ} (hx : ‖x‖ < 1) : 1 - x ∈ slitPlane := by
  left
  have := (abs_re_le_norm x).trans_lt hx
  simp only [sub_re, one_re]; linarith [le_abs_self x.re]

end QOU.MassTheory.McSpiritRolenModularResurgence
