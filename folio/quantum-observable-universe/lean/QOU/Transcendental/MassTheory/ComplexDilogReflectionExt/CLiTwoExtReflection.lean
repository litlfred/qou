import QOU.Transcendental.MassTheory.ComplexDilogReflectionExt.AnalyticOnNhdReflCombo
import QOU.Transcendental.QCalculus.ComplexDilogBridge
import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique
import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique.EqOnOfAnalyticOnNhdOfEventuallyEq
import QOU.Transcendental.QCalculus.ComplexRogersDilog.BranchIm

/-!
# `ComplexDilogReflectionExt`, step 5 of 5: `cLiTwoExt_reflection`

Split from `QOU.Transcendental.MassTheory.ComplexDilogReflectionExt` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwoExt_reflection
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.ConstantOffOnePoint _root_.DilogReflection
open Complex QOU.MathlibExt Set

/-- **The complex Euler reflection identity, on all of `ℂ ∖ ((−∞,0] ∪ [1,∞))`.**

    Li₂ z + Li₂ (1 − z) = π²/6 − log z · log (1 − z)

with `Li₂ = cLiTwoExt` and principal `log`. Continued from `ball(½,½)`
(`cLiTwo_reflection`) by the identity theorem. -/
theorem cLiTwoExt_reflection {z : ℂ} (hz : z ∈ reflDomain) :
    cLiTwoExt z + cLiTwoExt (1 - z)
      = (Real.pi : ℂ) ^ 2 / 6 - Complex.log z * Complex.log (1 - z) := by
  have hev : ∀ᶠ w in nhds (1 / 2 : ℂ),
      (fun w => cLiTwoExt w + cLiTwoExt (1 - w) + Complex.log w * Complex.log (1 - w)) w
        = (fun _ => (Real.pi : ℂ) ^ 2 / 6) w := by
    filter_upwards [Metric.ball_mem_nhds (1 / 2 : ℂ) (by norm_num : (0 : ℝ) < 1 / 2)]
      with w hw
    have h1 := cLiTwoExt_eq_cLiTwo (norm_lt_one_of_mem_ball_half hw)
    have h2 := cLiTwoExt_eq_cLiTwo (norm_lt_one_of_mem_ball_half (one_sub_mem_ball_half hw))
    have hr := cLiTwo_reflection hw
    simp only [h1, h2]
    linear_combination hr
  have heq := analyticOnNhd_reflCombo.eqOn_of_preconnected_of_frequently_eq
    (fun _ _ => analyticAt_const) isPreconnected_reflDomain half_mem_reflDomain
    (hev.filter_mono nhdsWithin_le_nhds).frequently hz
  beta_reduce at heq
  linear_combination heq


end QOU.Archimedean
