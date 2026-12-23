/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtFactor
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtShiftLeftNumerator

/-!
# For fixed `b` the extension is meromorphic in `w`

Archimedean step: T3 `meromorphicAt_extension`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- For fixed `b` the extension is meromorphic in `w`. -/
theorem meromorphicAt_extension (hb : 0 < b.re) (w : ℂ) : MeromorphicAt (extension b) w := by
  obtain ⟨m, h1⟩ := exists_steps_left hb w
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have a1 : MeromorphicAt (shiftLeft m b) w := by
    unfold shiftLeft
    have regIntegrand : ∀ j ∈ Finset.range m, AnalyticAt ℂ (fun w => 1 - expMul b (w + j * b)) w := fun j _ =>
      (analyticAt_factor j (w, b)).along_fst
    have hn : AnalyticAt ℂ (fun w => halfPlaneValue b (w + m * b)) w := (analyticAt_shiftLeft_numerator hb h1).along_fst
    have hd : AnalyticAt ℂ (fun w => ∏ j ∈ Finset.range m, (1 - expMul b (w + j * b))) w :=
      Finset.analyticAt_fun_prod _ regIntegrand
    exact hn.meromorphicAt.div hd.meromorphicAt
  refine a1.congr ?_
  have t1 : ContinuousAt (fun v : ℂ => (v + m * b).re) w := by fun_prop
  have t3 : ∀ᶠ v in 𝓝[≠] w, ∀ j ∈ Finset.range m, expMul b (v + j * b) ≠ 1 :=
    (Finset.eventually_all _).2 fun j hj => by
      have hd : HasDerivAt (fun v => expMul b (v + j * b)) (expMul b (w + j * b) * (1 * (2 * Real.pi * I * b))) w :=
        (((hasDerivAt_id w).add_const (j * b)).mul_const (2 * Real.pi * I * b)).cexp
      exact hd.eventually_ne (mul_ne_zero (exp_ne_zero _) (by rw [one_mul]; exact mul_ne_zero two_pi_I_ne_zero hb0))
  filter_upwards [(t1.eventually (lt_mem_nhds h1)).filter_mono nhdsWithin_le_nhds, t3] with v a1 a2
  exact (extension_eq hb a1 fun j hj => sub_ne_zero.2 (a2 j (Finset.mem_range.2 hj)).symm).symm

end Complex.Faddeev
