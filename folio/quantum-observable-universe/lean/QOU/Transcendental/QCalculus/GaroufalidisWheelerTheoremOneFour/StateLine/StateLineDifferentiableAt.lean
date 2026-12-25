/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.StateLine.AnalyticAtIntegrand

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateLine_differentiableAt`

The state integral along a line, and its analyticity in the parameters.

Archimedean step: T3 `stateLine_differentiableAt`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open MathlibExt.QPochhammerTheta (qPochInf)

variable {ι : Type*} [Fintype ι]

/-- The state integral is analytic in a parameter. -/
theorem stateLine_differentiableAt {c d z T : ℂ → ℂ} {A B : ℂ → ι → ℂ} {u₀ : ℂ} (h : T u₀ ∈ slitPlane)
    (hz : AnalyticAt ℂ z u₀) (hT : AnalyticAt ℂ T u₀) (hc : AnalyticAt ℂ c u₀) (hd : AnalyticAt ℂ d u₀)
    (hA' : ∀ i, AnalyticAt ℂ (fun u => A u i) u₀) (hB : ∀ i, AnalyticAt ℂ (fun u => B u i) u₀)
    (hdec : UnifDecay c d z A B T u₀) :
    DifferentiableAt ℂ (fun u => stateLine (c u) (d u) (z u) (A u) (B u) (T u)) u₀ := by
  obtain ⟨δ, hδ, C, hC⟩ := hdec
  have hdb : ∀ᶠ u in 𝓝 u₀, ‖d u‖ < ‖d u₀‖ + 1 := hd.continuousAt.norm.eventually (gt_mem_nhds (lt_add_one _))
  obtain ⟨r, hr, hU⟩ := eventually_nhds_iff_ball.1 (hC.and (hdb.and (hz.eventually_analyticAt.and (hT.eventually_analyticAt.and
    (hc.eventually_analyticAt.and (hd.eventually_analyticAt.and ((eventually_all.2 fun i => (hA' i).eventually_analyticAt).and
      ((eventually_all.2 fun i => (hB i).eventually_analyticAt).and (hT.continuousAt.eventually (isOpen_slitPlane.mem_nhds h))))))))))
  unfold stateLine
  have key : ∀ u ∈ ball u₀ r, ∀ s : ℝ, AnalyticAt ℂ (fun u => integrand (z u) (A u) (B u) (T u) (c u + s * d u)) u := fun u hu s => by
    obtain ⟨h1, -, h2, h3, h4, h5, h6, h7, h8⟩ := hU u hu
    exact analyticAt_integrand h8 (h1 s).1 h2 h3 (h4.add (analyticAt_const.mul h5)) h6 h7
  refine differentiableAt_integral_of_dominated (g := fun s => C * Real.exp (-(δ * |s|)) * (‖d u₀‖ + 1)) hr (fun u hu => ?_) (fun s u hu => ?_) (fun u hu s => ?_)
    (((RamanujanMaster.integrable_exp_neg_mul_abs hδ).const_mul C).mul_const _)
  · obtain ⟨h1, -, h2, h3, h4, h5, h6, h7, h8⟩ := hU u hu
    refine (Continuous.mul (continuous_iff_continuousAt.2 fun s => ?_) continuous_const).aestronglyMeasurable
    exact continuousAt_integrand (P := ℝ) (T := fun _ => T u) (z := fun _ => z u) (A := fun _ => A u) (B := fun _ => B u) (y := fun s : ℝ => c u + s * d u)
      h8 (h1 s).1 continuousAt_const continuousAt_const (by fun_prop) (fun _ => continuousAt_const) fun _ => continuousAt_const
  · obtain ⟨h1, -, h2, h3, h4, h5, h6, h7, h8⟩ := hU u hu
    exact ((key u hu s).mul h5).differentiableAt.differentiableWithinAt
  · obtain ⟨h1, h2, -⟩ := hU u hu
    rw [norm_mul]
    exact mul_le_mul (h1 s).2 h2.le (norm_nonneg _) ((norm_nonneg _).trans (h1 s).2)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
