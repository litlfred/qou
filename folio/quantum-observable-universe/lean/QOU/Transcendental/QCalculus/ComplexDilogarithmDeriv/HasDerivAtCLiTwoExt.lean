import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.HasDerivAtIntegrand
import QOU.Core.ComplexCutDomains
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit.HasDerivAtCLiTwoExtRadial
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-!
# `ComplexDilogarithmDeriv`, step 4 of 8: `hasDerivAt_cLiTwoExt`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 hasDerivAt_cLiTwoExt
-/

namespace QOU.MathlibExt
open Complex MeasureTheory Metric Set Interval

/-- **`cLiTwoExt` is complex-differentiable off the cut**, with derivative given
by the integral of the differentiated integrand.

The value is stated as an integral rather than in closed form on purpose — see
the module docstring: `-(log (1−w)/w)` is Lean-junk `0` at `w = 0`. -/
theorem hasDerivAt_cLiTwoExt {w : ℂ} (hw : w ∈ notCut) :
    HasDerivAt cLiTwoExt (-∫ z in (0 : ℝ)..1, -(1 - w * (z : ℂ))⁻¹) w := by
  obtain ⟨ε, hε, δ, hδ, hball, hbound⟩ := exists_uniform_lower_bound hw
  set F : ℂ → ℝ → ℂ := fun x z => Complex.log (1 - x * (z : ℂ)) / (z : ℂ) with hF
  set F' : ℂ → ℝ → ℂ := fun x z => -(1 - x * (z : ℂ))⁻¹ with hF'
  -- every `x` in the ball is off the cut, hence has an integrable integrand
  have hint : ∀ x ∈ closedBall w ε, IntervalIntegrable (F x) volume 0 1 := fun x hx =>
    intervalIntegrable_log_one_sub_div_of_notCut (mem_notCut_iff.1 (hball x hx))
  have hslit : ∀ x ∈ closedBall w ε, ∀ z ∈ Icc (0 : ℝ) 1,
      1 - x * (z : ℂ) ∈ slitPlane := fun x hx z hz =>
    mem_slitPlane_one_sub_mul (mem_notCut_iff.1 (hball x hx)) hz.1 hz.2
  -- `F'` is continuous in `z` on `[0,1]` for each such `x`
  have hF'cont : ∀ x ∈ closedBall w ε, ContinuousOn (F' x) (Icc (0 : ℝ) 1) := by
    intro x hx z hz
    refine ContinuousWithinAt.neg (ContinuousWithinAt.inv₀ ?_ ?_)
    · exact ((continuous_const.sub
        (continuous_const.mul Complex.continuous_ofReal)).continuousWithinAt)
    · exact Complex.slitPlane_ne_zero (hslit x hx z hz)
  -- Mathlib's hypotheses, one by one
  have hmeasF : ∀ᶠ x in nhds w, AEStronglyMeasurable (F x) (volume.restrict (Ι (0:ℝ) 1)) := by
    filter_upwards [Metric.closedBall_mem_nhds w hε] with x hx
    rw [Set.uIoc_of_le (by norm_num : (0:ℝ) ≤ 1)]
    exact ((hint x hx).1).aestronglyMeasurable
  have hmeasF' : AEStronglyMeasurable (F' w) (volume.restrict (Ι (0:ℝ) 1)) := by
    refine (ContinuousOn.aestronglyMeasurable ?_ measurableSet_Ioc)
    have : Ι (0:ℝ) 1 ⊆ Icc (0:ℝ) 1 := by
      rw [Set.uIoc_of_le (by norm_num : (0:ℝ) ≤ 1)]
      exact Set.Ioc_subset_Icc_self
    exact (hF'cont w (mem_closedBall_self hε.le)).mono this
  have hb : ∀ᵐ z ∂volume, z ∈ Ι (0:ℝ) 1 → ∀ x ∈ ball w ε, ‖F' x z‖ ≤ δ⁻¹ := by
    filter_upwards with z hz x hx
    have hzI : z ∈ Icc (0:ℝ) 1 := by
      rw [Set.uIoc_of_le (by norm_num : (0:ℝ) ≤ 1)] at hz
      exact Set.Ioc_subset_Icc_self hz
    have hxb : x ∈ closedBall w ε := ball_subset_closedBall hx
    have := hbound x hxb z hzI
    simp only [hF', norm_neg, norm_inv]
    exact inv_anti₀ hδ this
  have hbint : IntervalIntegrable (fun _ : ℝ => δ⁻¹) volume 0 1 :=
    intervalIntegrable_const
  have hdiff : ∀ᵐ z ∂volume, z ∈ Ι (0:ℝ) 1 →
      ∀ x ∈ ball w ε, HasDerivAt (fun x => F x z) (F' x z) x := by
    filter_upwards with z hz x hx
    have hzI : z ∈ Icc (0:ℝ) 1 := by
      rw [Set.uIoc_of_le (by norm_num : (0:ℝ) ≤ 1)] at hz
      exact Set.Ioc_subset_Icc_self hz
    have hzne : z ≠ 0 := by
      rw [Set.uIoc_of_le (by norm_num : (0:ℝ) ≤ 1)] at hz
      exact ne_of_gt hz.1
    exact hasDerivAt_integrand hzne (hslit x (ball_subset_closedBall hx) z hzI)
  have key := intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (bound := fun _ : ℝ => δ⁻¹) (Metric.ball_mem_nhds w hε) hmeasF (hint w (mem_closedBall_self hε.le))
    hmeasF' hb hbint hdiff
  have h := key.2.fun_neg
  simp [hF, hF'] at h
  first | exact h | (convert h using 1 <;> first | rfl | (funext z; rfl) | simp [intervalIntegral.integral_neg] | simp [cLiTwoExt])
end QOU.MathlibExt
