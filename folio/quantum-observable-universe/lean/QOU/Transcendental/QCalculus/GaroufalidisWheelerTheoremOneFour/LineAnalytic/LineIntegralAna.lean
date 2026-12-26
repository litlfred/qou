/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineAnalytic.LineRegularEventuallyP

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lineIntegral_ana`

The state integral is analytic in all parameters.

Archimedean step: T3 `lineIntegral_ana`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι]

theorem lineIntegral_ana {d : ℂ} {p : StateParam ι} (h : LineRegular d p) : MultiAnalytic (lineIntegral d) p := by
  filter_upwards [h.eventually_p] with p h
  have hs : p.2 ∈ slitPlane := Or.inr h.im_pos.ne'
  constructor
  · obtain ⟨δ, hδ, C, hC⟩ := h.unif (φ := id) (d := fun _ => d) continuousAt_id continuousAt_const
    simp only [id] at hC
    have coordA : ∀ (q : StateParam ι) i, ContinuousAt (fun q : StateParam ι => q.1.2.1 i) q := fun q i => by fun_prop
    have coordB : ∀ (q : StateParam ι) i, ContinuousAt (fun q : StateParam ι => q.1.2.2 i) q := fun q i => by fun_prop
    unfold lineIntegral stateLine
    refine continuousAt_of_dominated (bound := fun s => C * Real.exp (-(δ * |s|)) * ‖d‖) ?_ ?_
      (((RamanujanMaster.integrable_exp_neg_mul_abs hδ).const_mul C).mul_const _) (Eventually.of_forall fun s => ?_)
    · filter_upwards [hC, h.eventually_p] with q h1 h2
      refine (Continuous.mul (continuous_iff_continuousAt.2 fun s => ?_) continuous_const).aestronglyMeasurable
      exact continuousAt_integrand (P := ℝ) (T := fun _ => q.2) (z := fun _ => q.1.1) (A := fun _ => q.1.2.1) (B := fun _ => q.1.2.2)
        (y := fun s : ℝ => 0 + s * d) (Or.inr h2.im_pos.ne') (h1 s).1 continuousAt_const continuousAt_const (by fun_prop)
        (fun _ => continuousAt_const) fun _ => continuousAt_const
    · filter_upwards [hC] with q h1
      refine Eventually.of_forall fun s => ?_
      rw [norm_mul]; exact mul_le_mul_of_nonneg_right (h1 s).2 (norm_nonneg _)
    · refine ContinuousAt.mul ?_ continuousAt_const
      exact continuousAt_integrand (P := StateParam ι) (T := fun q => q.2) (z := fun q => q.1.1) (A := fun q => q.1.2.1) (B := fun q => q.1.2.2)
        (y := fun _ => 0 + s * d) hs (h.off s) (by fun_prop) (by fun_prop) continuousAt_const (coordA p) (coordB p)
  · intro u s hu hs'
    have a1 : AnalyticAt ℂ (fun s => (u s).1.1) s := analyticAt_fst.comp (analyticAt_fst.comp hu)
    have a2 : AnalyticAt ℂ (fun s => (u s).2) s := analyticAt_snd.comp hu
    have a3 : ∀ i, AnalyticAt ℂ (fun s => (u s).1.2.1 i) s := fun i =>
      ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : ι => ℂ) i).analyticAt _).comp
        (analyticAt_fst.comp (analyticAt_snd.comp (analyticAt_fst.comp hu)))
    have a4 : ∀ i, AnalyticAt ℂ (fun s => (u s).1.2.2 i) s := fun i =>
      ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : ι => ℂ) i).analyticAt _).comp
        (analyticAt_snd.comp (analyticAt_snd.comp (analyticAt_fst.comp hu)))
    have h' : LineRegular d (u s) := by rw [hs']; exact h
    exact stateLine_differentiableAt (c := fun _ => 0) (d := fun _ => d) (z := fun s => (u s).1.1) (T := fun s => (u s).2)
      (A := fun s => (u s).1.2.1) (B := fun s => (u s).1.2.2) (Or.inr h'.im_pos.ne') a1 a2 analyticAt_const analyticAt_const a3 a4
      (h'.unif (d := fun _ => d) hu.continuousAt continuousAt_const)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
