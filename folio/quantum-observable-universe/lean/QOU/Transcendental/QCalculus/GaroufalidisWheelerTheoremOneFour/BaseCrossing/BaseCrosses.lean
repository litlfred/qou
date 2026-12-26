/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BaseCrossing.LineRegularTwoEventually

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `base_crosses`

The state integral extends across the positive real axis at the base points.

Archimedean step: T3 `base_crosses`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- the state integral crosses the positive real axis near the base point -/
theorem base_crosses [Nonempty ι] {τ₀ : ℂ} (h0 : 0 < τ₀.re) (hi : τ₀.im = 0) : CrossesReal (splitIntegral (ι := ι)) τ₀ (basePoint ι τ₀) := by
  have hs : τ₀ ∈ slitPlane := Or.inl h0
  have hτ0 := slitPlane_ne_zero hs
  obtain ⟨hU, hR⟩ := base_unif (ι := ι) h0 hi
  have hβa : ContinuousAt sqrtBranch τ₀ := (analyticAt_id.cpow analyticAt_const hs).continuousAt
  have cd : ContinuousAt (fun q : StateParam ι => I * sqrtBranch q.2) (basePoint ι τ₀, τ₀) :=
    continuousAt_const.mul (ContinuousAt.comp (g := sqrtBranch) hβa continuousAt_snd)
  have hR' : ∀ᶠ q : StateParam ι in 𝓝 (basePoint ι τ₀, τ₀), LineRegularTwo (I * sqrtBranch q.2) q := by
    have h1 : ContinuousAt (fun q : StateParam ι => ((I * sqrtBranch q.2, q) : ℂ × StateParam ι)) (basePoint ι τ₀, τ₀) := cd.prodMk continuousAt_id
    exact h1.eventually (hR.eventually hτ0)
  have hU' := UnifDecay.eventually hU
  obtain ⟨δ, hδ, C, hC⟩ := hU
  set D := ‖I * sqrtBranch τ₀‖ + 1
  have hD : ∀ᶠ q : StateParam ι in 𝓝 (basePoint ι τ₀, τ₀), ‖I * sqrtBranch q.2‖ < D := cd.norm.eventually (gt_mem_nhds (lt_add_one _))
  have hsl : ∀ᶠ q : StateParam ι in 𝓝 (basePoint ι τ₀, τ₀), q.2 ∈ slitPlane := continuousAt_snd.eventually (isOpen_slitPlane.mem_nhds hs)
  have hall := hR'.and (hU'.and (hC.and (hD.and hsl)))
  rw [nhds_prod_eq] at hall
  obtain ⟨pa, ha, pb', hb, hab⟩ := Filter.eventually_prod_iff.1 hall
  obtain ⟨R, hR0, hR1⟩ := Metric.eventually_nhds_iff_ball.1 ha
  obtain ⟨d, hd, hd1⟩ := Metric.eventually_nhds_iff_ball.1 hb
  have hC0 : 0 ≤ C := by simpa using (norm_nonneg _).trans (hC.self_of_nhds 0).2
  refine ⟨fun x τ => -(lineIntegral (I * sqrtBranch τ) (x, τ) / (2 * Real.pi * I)), R, hR0, d / 2, by positivity,
    (∫ s : ℝ, C * Real.exp (-(δ * |s|)) * D) / ‖(2 * Real.pi * I : ℂ)‖, fun x hx => ?_⟩
  have key : ∀ τ ∈ ball τ₀ d, _ := fun τ hτ => hab (hR1 x hx) (hd1 τ hτ)
  have hdiff : ∀ τ ∈ ball τ₀ d, DifferentiableAt ℂ (fun τ => -(lineIntegral (I * sqrtBranch τ) (x, τ) / (2 * Real.pi * I))) τ := fun τ hτ => by
    obtain ⟨-, k2, -, -, k5⟩ := key τ hτ
    have hφ : ContinuousAt (fun τ : ℂ => ((x, τ) : StateParam ι)) τ := by fun_prop
    have := stateLine_differentiableAt (c := fun _ => 0) (d := fun τ => I * sqrtBranch τ) (z := fun _ => x.1) (T := fun τ => τ)
      (A := fun _ => x.2.1) (B := fun _ => x.2.2) k5 analyticAt_const analyticAt_id analyticAt_const
      (analyticAt_const.mul (analyticAt_id.cpow analyticAt_const k5)) (fun _ => analyticAt_const) (fun _ => analyticAt_const)
      (UnifDecay.comp (φ := fun τ : ℂ => ((x, τ) : StateParam ι)) k2 hφ)
    exact (this.div_const _).neg
  have hsub : closedBall τ₀ (d / 2) ⊆ ball τ₀ d := closedBall_subset_ball (by linarith)
  refine ⟨(DifferentiableOn.diffContOnCl fun τ hτ => (hdiff τ (hsub (closure_ball_subset_closedBall hτ))).differentiableWithinAt), fun τ hτ => ?_, fun τ hτ hi' => ?_⟩
  · obtain ⟨-, -, k3, k4, -⟩ := key τ (hsub hτ)
    rw [norm_neg, norm_div]
    refine div_le_div_of_nonneg_right ?_ (norm_nonneg _)
    unfold lineIntegral stateLine
    refine norm_integral_le_of_norm_le (((RamanujanMaster.integrable_exp_neg_mul_abs hδ).const_mul C).mul_const _) (Eventually.of_forall fun s => ?_)
    rw [norm_mul]
    exact mul_le_mul (k3 s).2 k4.le (norm_nonneg _) (by positivity)
  · obtain ⟨k1, -, k3, -, -⟩ := key τ (hsub hτ)
    exact (splitIntegral_eq k1 hi' fun s => (k3 s).1).symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
