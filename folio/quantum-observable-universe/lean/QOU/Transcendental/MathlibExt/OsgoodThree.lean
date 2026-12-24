/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.OsgoodLemma
import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-!
# Osgood's lemma in three variables

A continuous function of three complex variables that is holomorphic in each of them is analytic. The Cauchy formula
writes it as a continuous trilinear map of three Cauchy kernels, and each kernel is an analytic function of its variable
with values in the Banach algebra of continuous functions on the circle.

Archimedean step: T3 `analyticAt_of_separately_three`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex

attribute [local instance] Measure.Subtype.measureSpace

/-- Integration over the circle against a continuous function with values in a Banach space. -/
noncomputable def circlePairing {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {H : CircleParam → E}
    (hH : Continuous H) : C(CircleParam, ℂ) →L[ℂ] E :=
  LinearMap.mkContinuousOfExistsBound
    { toFun := fun m => ∫ ψ : CircleParam, m ψ • H ψ
      map_add' := fun m m' => by
        rw [← integral_add]
        · exact integral_congr_ae (Eventually.of_forall fun ψ => add_smul (m ψ) (m' ψ) (H ψ))
        all_goals exact Continuous.integrable_of_hasCompactSupport (by fun_prop) (HasCompactSupport.of_compactSpace _)
      map_smul' := fun t m => by
        rw [RingHom.id_apply, ← integral_smul]
        exact integral_congr_ae (Eventually.of_forall fun ψ => mul_smul t (m ψ) (H ψ)) } (by
    obtain ⟨M, hM⟩ := (isCompact_univ (X := CircleParam)).exists_bound_of_continuousOn hH.continuousOn
    refine ⟨M * (volume : Measure CircleParam).real univ, fun m => ?_⟩
    refine (norm_integral_le_of_norm_le_const (C := ‖m‖ * M) (Eventually.of_forall fun ψ => ?_)).trans
      (le_of_eq (by ring))
    rw [norm_smul]
    exact mul_le_mul (ContinuousMap.norm_coe_le_norm _ _) (hM ψ (mem_univ _)) (norm_nonneg _) (norm_nonneg _))

theorem circlePairing_apply {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {H : CircleParam → E}
    (hH : Continuous H) (m : C(CircleParam, ℂ)) : circlePairing hH m = ∫ ψ : CircleParam, m ψ • H ψ := rfl

/-- The Cauchy formula in three variables, as an iterated integral. -/
theorem cauchy_formula_three {f : ℂ × ℂ × ℂ → ℂ} {a b c : ℂ} {r : ℝ} (hr : 0 < r)
    (h1 : ∀ p ∈ closedBall a r ×ˢ closedBall b r ×ˢ closedBall c r, DifferentiableAt ℂ (fun z => f (z, p.2)) p.1)
    (h2 : ∀ p ∈ closedBall a r ×ˢ closedBall b r ×ˢ closedBall c r, DifferentiableAt ℂ (fun w => f (p.1, w, p.2.2)) p.2.1)
    (h3 : ∀ p ∈ closedBall a r ×ˢ closedBall b r ×ˢ closedBall c r, DifferentiableAt ℂ (fun w => f (p.1, p.2.1, w)) p.2.2)
    {z w v : ℂ} (hz : z ∈ ball a r) (hw : w ∈ ball b r) (hv : v ∈ ball c r) :
    f (z, w, v) = (2 * Real.pi * I)⁻¹ * ∫ ψ : CircleParam, (circleMap c r ψ - v)⁻¹ * (circleMap 0 r ψ * I *
      ((2 * Real.pi * I)⁻¹ * ∫ θ : CircleParam, (circleMap a r θ - z)⁻¹ * (circleMap 0 r θ * I *
        ((2 * Real.pi * I)⁻¹ * ∫ φ : CircleParam, (circleMap b r φ - w)⁻¹ * (circleMap 0 r φ * I *
          f (circleMap a r θ, circleMap b r φ, circleMap c r ψ)))))) := by
  have hcm : ∀ (c : ℂ) (θ : ℝ), circleMap c r θ ∈ closedBall c r := fun c θ =>
    circleMap_mem_closedBall c hr.le θ
  have hcl : ∀ a : ℂ, closure (ball a r) = closedBall a r := fun a => closure_ball a hr.ne'
  rw [cauchy_formula_circleParam (g := fun v => f (z, w, v)) hv (DifferentiableOn.diffContOnCl fun x hx =>
      (h3 (z, w, x) ⟨ball_subset_closedBall hz, ball_subset_closedBall hw, hcl _ ▸ hx⟩).differentiableWithinAt)]
  congr 2; ext ψ; congr 2
  rw [cauchy_formula_circleParam (g := fun z => f (z, w, circleMap c r ψ)) hz (DifferentiableOn.diffContOnCl fun x hx =>
      (h1 (x, w, _) ⟨hcl _ ▸ hx, ball_subset_closedBall hw, hcm _ _⟩).differentiableWithinAt)]
  congr 2; ext θ; congr 2
  exact cauchy_formula_circleParam (g := fun w => f (circleMap a r θ, w, circleMap c r ψ)) hw
    (DifferentiableOn.diffContOnCl fun x hx =>
      (h2 (circleMap a r θ, x, _) ⟨hcm _ _, hcl _ ▸ hx, hcm _ _⟩).differentiableWithinAt)

set_option maxSynthPendingDepth 3 in
/-- **Osgood's lemma in three variables.** -/
theorem analyticAt_of_separately_three {f : ℂ × ℂ × ℂ → ℂ} {U : Set (ℂ × ℂ × ℂ)} (hU : IsOpen U)
    (hc : ContinuousOn f U) (h1 : ∀ p ∈ U, DifferentiableAt ℂ (fun z => f (z, p.2)) p.1)
    (h2 : ∀ p ∈ U, DifferentiableAt ℂ (fun w => f (p.1, w, p.2.2)) p.2.1)
    (h3 : ∀ p ∈ U, DifferentiableAt ℂ (fun w => f (p.1, p.2.1, w)) p.2.2) {p : ℂ × ℂ × ℂ} (hp : p ∈ U) :
    AnalyticAt ℂ f p := by
  obtain ⟨r, hr, hrU⟩ := nhds_basis_closedBall.mem_iff.1 (hU.mem_nhds hp)
  obtain ⟨a, b, c⟩ := p
  rw [← closedBall_prod_same, ← closedBall_prod_same] at hrU
  have hcm : ∀ (c : ℂ) (θ : ℝ), circleMap c r θ ∈ closedBall c r := fun c θ =>
    circleMap_mem_closedBall c hr.le θ
  have hcl : ∀ a : ℂ, closure (ball a r) = closedBall a r := fun a => closure_ball a hr.ne'
  -- the values on the torus
  have hGc : Continuous fun q : CircleParam × CircleParam × CircleParam =>
      circleMap 0 r q.1 * I * (circleMap 0 r q.2.1 * I * (circleMap 0 r q.2.2 * I *
        f (circleMap a r q.1, circleMap b r q.2.1, circleMap c r q.2.2))) := by
    have : Continuous fun q : CircleParam × CircleParam × CircleParam =>
        f (circleMap a r q.1, circleMap b r q.2.1, circleMap c r q.2.2) :=
      hc.comp_continuous (by fun_prop) fun q => hrU ⟨hcm _ _, hcm _ _, hcm _ _⟩
    exact (by fun_prop : Continuous fun q : CircleParam × CircleParam × CircleParam => circleMap 0 r q.1 * I).mul
      ((by fun_prop : Continuous fun q : CircleParam × CircleParam × CircleParam => circleMap 0 r q.2.1 * I).mul
        ((by fun_prop : Continuous fun q : CircleParam × CircleParam × CircleParam => circleMap 0 r q.2.2 * I).mul this))
  let G : C(CircleParam × CircleParam × CircleParam, ℂ) := ⟨_, hGc⟩
  let slice : C(CircleParam, C(CircleParam × CircleParam, ℂ)) :=
    ContinuousMap.curry (G.comp ⟨fun q : CircleParam × CircleParam × CircleParam => (q.2.1, q.2.2, q.1), by fun_prop⟩)
  -- the pairing on the torus is linear and bounded in the kernel
  have hadd : ∀ g g' : C(CircleParam × CircleParam, ℂ), torusPairing (g - g') = torusPairing g - torusPairing g' := by
    intro g g'
    ext k l
    change (∫ p : CircleParam × CircleParam, k p.1 * l p.2 * (g p - g' p)) =
      (∫ p : CircleParam × CircleParam, k p.1 * l p.2 * g p) - ∫ p : CircleParam × CircleParam, k p.1 * l p.2 * g' p
    rw [← integral_sub]
    · refine integral_congr_ae (Eventually.of_forall fun p => ?_); ring
    all_goals exact (Continuous.integrable_of_hasCompactSupport (by fun_prop) (HasCompactSupport.of_compactSpace _))
  have hbd : ∀ g : C(CircleParam × CircleParam, ℂ),
      ‖torusPairing g‖ ≤ ‖g‖ * (volume : Measure (CircleParam × CircleParam)).real univ := fun g =>
    LinearMap.mkContinuous₂_norm_le _ (by positivity) _
  have hTc : Continuous fun ψ : CircleParam => torusPairing (slice ψ) := by
    have : LipschitzWith (Real.toNNReal ((volume : Measure (CircleParam × CircleParam)).real univ)) torusPairing := by
      refine LipschitzWith.of_dist_le_mul fun g g' => ?_
      rw [dist_eq_norm, dist_eq_norm, ← hadd, Real.coe_toNNReal _ (by positivity)]
      exact (hbd _).trans (le_of_eq (mul_comm _ _))
    exact this.continuous.comp slice.continuous
  -- the trilinear map
  have hint : ∀ m : C(CircleParam, ℂ), Integrable fun ψ : CircleParam => m ψ • torusPairing (slice ψ) := fun m =>
    Continuous.integrable_of_hasCompactSupport (by fun_prop) (HasCompactSupport.of_compactSpace _)
  set A := circlePairing hTc with hAd
  have hA : ∀ m k l, A m k l = ∫ ψ : CircleParam, m ψ * torusPairing (slice ψ) k l := fun m k l => by
    rw [hAd, circlePairing_apply, ContinuousLinearMap.integral_apply (hint m), ContinuousLinearMap.integral_apply]
    · rfl
    · exact Continuous.integrable_of_hasCompactSupport (by fun_prop) (HasCompactSupport.of_compactSpace _)
  have key : ∀ q ∈ ball a r ×ˢ ball b r ×ˢ ball c r, f q = (2 * Real.pi * I)⁻¹ * ((2 * Real.pi * I)⁻¹ *
      ((2 * Real.pi * I)⁻¹ * A (Ring.inverse (circleKernel c r - algebraMap ℂ _ q.2.2))
        (Ring.inverse (circleKernel a r - algebraMap ℂ _ q.1)) (Ring.inverse (circleKernel b r - algebraMap ℂ _ q.2.1)))) := by
    rintro ⟨z, w, v⟩ ⟨hz, hw, hv⟩
    rw [cauchy_formula_three hr (fun p hp => h1 p (hrU hp)) (fun p hp => h2 p (hrU hp)) (fun p hp => h3 p (hrU hp)) hz hw hv,
      hA]
    congr 1
    rw [← integral_const_mul, ← integral_const_mul]
    refine integral_congr_ae (Eventually.of_forall fun ψ => ?_)
    simp only [torusPairing_apply, (circleKernel_inverse hz).2, (circleKernel_inverse hw).2, (circleKernel_inverse hv).2]
    have hin : ∀ θ : CircleParam, (∫ φ : CircleParam, (circleMap b r φ - w)⁻¹ * slice ψ (θ, φ)) =
        circleMap 0 r θ * I * (circleMap 0 r ψ * I * ∫ φ : CircleParam, (circleMap b r φ - w)⁻¹ *
          (circleMap 0 r φ * I * f (circleMap a r θ, circleMap b r φ, circleMap c r ψ))) := fun θ => by
      rw [← integral_const_mul, ← integral_const_mul]
      refine integral_congr_ae (Eventually.of_forall fun φ => ?_)
      change (circleMap b r φ - w)⁻¹ * (circleMap 0 r θ * I * (circleMap 0 r φ * I * (circleMap 0 r ψ * I *
        f (circleMap a r θ, circleMap b r φ, circleMap c r ψ)))) = _
      ring
    simp only [hin]
    simp only [← integral_const_mul]
    refine integral_congr_ae (Eventually.of_forall fun θ => ?_)
    simp only
    simp only [integral_const_mul]
    ring
  have hev : f =ᶠ[𝓝 (a, b, c)] _ := eventually_of_mem (prod_mem_nhds (ball_mem_nhds a hr)
    (prod_mem_nhds (ball_mem_nhds b hr) (ball_mem_nhds c hr))) key
  refine AnalyticAt.congr ?_ hev.symm
  refine analyticAt_const.mul (analyticAt_const.mul (analyticAt_const.mul ?_))
  have k1 := (analyticAt_circleKernel_inverse (mem_ball_self (x := a) hr)).comp_of_eq
    (f := fun q : ℂ × ℂ × ℂ => q.1) (x := (a, b, c)) analyticAt_fst rfl
  have k2 := (analyticAt_circleKernel_inverse (mem_ball_self (x := b) hr)).comp_of_eq
    (f := fun q : ℂ × ℂ × ℂ => q.2.1) (x := (a, b, c)) (analyticAt_fst.comp analyticAt_snd) rfl
  have k3 := (analyticAt_circleKernel_inverse (mem_ball_self (x := c) hr)).comp_of_eq
    (f := fun q : ℂ × ℂ × ℂ => q.2.2) (x := (a, b, c)) (analyticAt_snd.comp analyticAt_snd) rfl
  have k4 := (A.analyticAt_bilinear _).comp (k3.prod k1)
  exact ((ContinuousLinearMap.id ℂ (C(CircleParam, ℂ) →L[ℂ] ℂ)).analyticAt_bilinear _).comp (k4.prod k2)

end Complex
