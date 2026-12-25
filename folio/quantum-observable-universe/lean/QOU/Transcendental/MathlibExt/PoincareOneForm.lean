/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The Poincaré lemma for one-forms

A continuously differentiable one-form `ω` on a real normed space whose closed balls are compact
is the derivative of a function as soon as it is closed, that is `Dω(x)(u)(v) = Dω(x)(v)(u)`.
The primitive is `f(x) = ∫₀¹ ω(tx)(x) dt`. Differentiating under the integral and using that `ω` is
closed gives `∫₀¹ (d/dt) (t ω(tx)(v)) dt = ω(x)(v)` for the derivative of `f` in the direction `v`.

Archimedean step: T3 `exists_hasFDerivAt_of_closed`
-/

namespace MathlibExt

open MeasureTheory Set Metric

/-- **Poincaré lemma** for `C¹` one-forms on the whole space. -/
theorem exists_hasFDerivAt_of_closed {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [ProperSpace E] {ω : E → E →L[ℝ] ℝ} (hω : ContDiff ℝ 1 ω)
    (hcl : ∀ x u v, fderiv ℝ ω x u v = fderiv ℝ ω x v u) :
    ∃ f : E → ℝ, ∀ x, HasFDerivAt f (ω x) x := by
  have hd : Differentiable ℝ ω := hω.differentiable (by simp)
  have hcω : Continuous ω := hω.continuous
  have hcD : Continuous (fderiv ℝ ω) := hω.continuous_fderiv (by simp)
  -- the derivative of the integrand in `x`
  let F' : E → ℝ → E →L[ℝ] ℝ := fun x t =>
    ω (t • x) + t • (ContinuousLinearMap.apply ℝ ℝ x).comp (fderiv ℝ ω (t • x))
  have hF'c : Continuous fun p : E × ℝ => F' p.1 p.2 := by
    have h1 : Continuous fun p : E × ℝ => p.2 • p.1 := continuous_snd.smul continuous_fst
    refine (hcω.comp h1).add (continuous_snd.smul ?_)
    exact ((ContinuousLinearMap.apply ℝ ℝ : E →L[ℝ] _).continuous.comp continuous_fst).clm_comp
      (hcD.comp h1)
  have hdiff : ∀ x t, HasFDerivAt (fun y => ω (t • y) y) (F' x t) x := by
    intro x t
    have h1 : HasFDerivAt (fun y : E => t • y) (t • ContinuousLinearMap.id ℝ E) x :=
      (hasFDerivAt_id x).const_smul t
    have h2 := ((hd (t • x)).hasFDerivAt.comp x h1).clm_apply (hasFDerivAt_id x)
    refine h2.congr_fderiv ?_
    ext v
    simp [F']
  refine ⟨fun x => ∫ t in (0 : ℝ)..1, ω (t • x) x, fun x => ?_⟩
  obtain ⟨C, hC⟩ := ((isCompact_closedBall x 1).prod (isCompact_Icc (a := (0 : ℝ)) (b := 1)))
    |>.exists_bound_of_continuousOn hF'c.continuousOn
  have hFc : ∀ y, Continuous fun t : ℝ => ω (t • y) y := fun y =>
    (hcω.comp (continuous_id.smul continuous_const)).clm_apply continuous_const
  have hF'x : Continuous (F' x) := hF'c.comp (Continuous.prodMk_right x)
  have key := intervalIntegral.hasFDerivAt_integral_of_dominated_of_fderiv_le (𝕜 := ℝ)
    (μ := volume) (a := 0) (b := 1) (F := fun y t => ω (t • y) y) (F' := F') (x₀ := x)
    (bound := fun _ => C) (Metric.ball_mem_nhds x one_pos)
    (Filter.Eventually.of_forall fun y => (hFc y).aestronglyMeasurable)
    ((hFc x).intervalIntegrable _ _) hF'x.aestronglyMeasurable
    (Filter.Eventually.of_forall fun t ht y hy => hC (y, t)
      ⟨ball_subset_closedBall hy, by
        rw [uIoc_of_le zero_le_one] at ht; exact Ioc_subset_Icc_self ht⟩)
    intervalIntegrable_const
    (Filter.Eventually.of_forall fun t _ y _ => hdiff y t)
  refine key.congr_fderiv ?_
  ext v
  rw [ContinuousLinearMap.intervalIntegral_apply (hF'x.intervalIntegrable _ _)]
  have hder : ∀ t ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun s : ℝ => s * ω (s • x) v) (F' x t v) t := by
    intro t _
    have h1 : HasDerivAt (fun s : ℝ => s • x) x t := by
      simpa using (hasDerivAt_id t).smul_const x
    have h2 := (hd (t • x)).hasFDerivAt.comp_hasDerivAt t h1
    have h3 := h2.clm_apply (hasDerivAt_const t v)
    have h4 := (hasDerivAt_id t).mul h3
    refine h4.congr_deriv ?_
    simp [F', hcl (t • x) x v]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hder
    ((hF'x.clm_apply continuous_const).intervalIntegrable _ _)]
  simp

end MathlibExt
