/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowParamNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.IsOpenRegDomain
import QOU.Transcendental.MathlibExt.FaddeevIntegral.DifferentiableOnRegIntegrand
import QOU.Transcendental.MathlibExt.FaddeevIntegral.MemRegDomain

/-!
# The integrand is bounded on bounded parts of the strip, away from the pole

Archimedean step: T3 `bounded_on_strip`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a w : ℂ}

/-- The integrand is bounded on bounded parts of the strip, away from the pole. -/
theorem bounded_on_strip (hg : LineBelow c a) (R : ℝ) :
    ∃ C, ∀ s : ℂ, c ≤ s.re → s.re ≤ c + (expPeriod a).im → 1 ≤ |s.im| → |s.im| ≤ R →
      ‖regIntegrand a w s / (s - (expPeriod a).im)‖ ≤ C := by
  have hcl : IsClosed {y : ℝ | 1 ≤ |y|} := isClosed_le continuous_const continuous_abs
  have hK : IsCompact (Icc c (c + (expPeriod a).im) ×ℂ (Icc (-R) R ∩ {y | 1 ≤ |y|})) :=
    isCompact_Icc.reProdIm (isCompact_Icc.inter_right hcl)
  have hco : ContinuousOn (fun s => regIntegrand a w s / (s - (expPeriod a).im))
      (Icc c (c + (expPeriod a).im) ×ℂ (Icc (-R) R ∩ {y | 1 ≤ |y|})) := by
    intro s hs
    rw [mem_reProdIm] at hs
    have h2 := mem_regDomain hg hs.1.1 hs.1.2
    have h3 : s - (expPeriod a).im ≠ 0 := fun h3 => by
      have h4 : (1:ℝ) ≤ |s.im| := hs.2.2
      rw [sub_eq_zero.1 h3, ofReal_im, abs_zero] at h4; linarith
    have h5 : ContinuousAt (regIntegrand a w) s :=
      ((differentiableOn_regIntegrand hg.param_ne_zero w).differentiableAt ((isOpen_regDomain a).mem_nhds h2)).continuousAt
    have h6 : ContinuousAt (fun s : ℂ => s - (expPeriod a).im) s := by fun_prop
    exact (h5.div h6 h3).continuousWithinAt
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn hco
  refine ⟨C, fun s h1 h2 h3 h4 => hC s ?_⟩
  rw [mem_reProdIm]
  exact ⟨⟨h1, h2⟩, abs_le.1 h4, h3⟩

end Complex.Faddeev
