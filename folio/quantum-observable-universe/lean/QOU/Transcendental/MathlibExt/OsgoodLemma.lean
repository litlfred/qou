/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.OsgoodLemma.Defs
import QOU.Transcendental.MathlibExt.OsgoodLemma.CircleKernelInverse
import QOU.Transcendental.MathlibExt.OsgoodLemma.AnalyticAtCircleKernelInverse
import QOU.Transcendental.MathlibExt.OsgoodLemma.TorusPairingApply
import QOU.Transcendental.MathlibExt.OsgoodLemma.CauchyFormulaCircleParam

/-!
# Osgood's lemma

Archimedean step: T3 `analyticAt_of_separately`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex

attribute [local instance] Measure.Subtype.measureSpace

set_option maxHeartbeats 1000000 in
/-- **Osgood's lemma.** A continuous function of two complex variables, holomorphic in each one, is analytic. -/
theorem analyticAt_of_separately {f : ℂ × ℂ → ℂ} {U : Set (ℂ × ℂ)} (hU : IsOpen U)
    (hc : ContinuousOn f U) (h1 : ∀ p ∈ U, DifferentiableAt ℂ (fun z => f (z, p.2)) p.1)
    (h2 : ∀ p ∈ U, DifferentiableAt ℂ (fun w => f (p.1, w)) p.2) {p : ℂ × ℂ} (hp : p ∈ U) :
    AnalyticAt ℂ f p := by
  obtain ⟨r, hr, hrU⟩ := nhds_basis_closedBall.mem_iff.1 (hU.mem_nhds hp)
  obtain ⟨a, b⟩ := p
  rw [← closedBall_prod_same] at hrU
  have hcm : ∀ (c : ℂ) (θ : ℝ), circleMap c r θ ∈ closedBall c r := fun c θ =>
    circleMap_mem_closedBall c hr.le θ
  have hGc : Continuous fun q : CircleParam × CircleParam => circleMap 0 r q.1 * I *
      (circleMap 0 r q.2 * I * f (circleMap a r q.1, circleMap b r q.2)) := by
    have : Continuous fun q : CircleParam × CircleParam => f (circleMap a r q.1, circleMap b r q.2) :=
      hc.comp_continuous (by fun_prop) fun q => hrU ⟨hcm _ _, hcm _ _⟩
    exact (by fun_prop : Continuous fun q : CircleParam × CircleParam => circleMap 0 r q.1 * I).mul
      ((by fun_prop : Continuous fun q : CircleParam × CircleParam => circleMap 0 r q.2 * I).mul this)
  let expNegIntegral : C(CircleParam × CircleParam, ℂ) := ⟨_, hGc⟩
  have hcl : closure (ball a r) = closedBall a r := closure_ball a hr.ne'
  have hcl' : closure (ball b r) = closedBall b r := closure_ball b hr.ne'
  have key : ∀ q ∈ ball a r ×ˢ ball b r, f q = (2 * Real.pi * I)⁻¹ * ((2 * Real.pi * I)⁻¹ *
      torusPairing expNegIntegral (Ring.inverse (circleKernel a r - algebraMap ℂ _ q.1)) (Ring.inverse (circleKernel b r - algebraMap ℂ _ q.2))) := by
    rintro ⟨z, w⟩ ⟨hz, hw⟩
    have e1 := cauchy_formula_circleParam (g := fun z => f (z, w)) hz (DifferentiableOn.diffContOnCl fun x hx =>
      (h1 (x, w) (hrU ⟨hcl ▸ hx, ball_subset_closedBall hw⟩)).differentiableWithinAt)
    have e2 : ∀ θ : CircleParam, f (circleMap a r θ, w) = _ := fun θ =>
      cauchy_formula_circleParam (g := fun w => f (circleMap a r θ, w)) hw (DifferentiableOn.diffContOnCl fun x hx =>
      (h2 (circleMap a r θ, x) (hrU ⟨hcm _ _, hcl' ▸ hx⟩)).differentiableWithinAt)
    rw [torusPairing_apply]
    refine e1.trans ?_
    congr 1
    rw [← integral_const_mul]
    refine integral_congr_ae (Eventually.of_forall fun θ => ?_)
    simp only [(circleKernel_inverse hz).2, (circleKernel_inverse hw).2]
    rw [e2 θ]
    have : ∫ φ : CircleParam, (circleMap b r φ - w)⁻¹ * expNegIntegral (θ, φ) = circleMap 0 r θ * I *
        ∫ φ : CircleParam, (circleMap b r φ - w)⁻¹ * (circleMap 0 r φ * I * f (circleMap a r θ, circleMap b r φ)) := by
      rw [← integral_const_mul]; congr 1; ext φ; simp only [expNegIntegral, ContinuousMap.coe_mk]; ring
    rw [this]; ring
  have hev : f =ᶠ[𝓝 (a, b)] fun q => (2 * Real.pi * I)⁻¹ * ((2 * Real.pi * I)⁻¹ *
      torusPairing expNegIntegral (Ring.inverse (circleKernel a r - algebraMap ℂ _ q.1)) (Ring.inverse (circleKernel b r - algebraMap ℂ _ q.2))) :=
    eventually_of_mem (prod_mem_nhds (ball_mem_nhds a hr) (ball_mem_nhds b hr)) key
  refine AnalyticAt.congr ?_ hev.symm
  refine analyticAt_const.mul (analyticAt_const.mul ?_)
  have k1 := (analyticAt_circleKernel_inverse (mem_ball_self (x := a) hr)).comp_of_eq (f := Prod.fst) (x := (a, b)) analyticAt_fst rfl
  have k2 := (analyticAt_circleKernel_inverse (mem_ball_self (x := b) hr)).comp_of_eq (f := Prod.snd) (x := (a, b)) analyticAt_snd rfl
  exact ((torusPairing expNegIntegral).analyticAt_bilinear _).comp (k1.prod k2)

end Complex
