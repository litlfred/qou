import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.ContDiffDot
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.FderivDotSymm

/-!
# `KhesinHelicityR3`: `fderiv_radialPrimitive`

A `C¹` field on `ℝ³` with zero curl is the gradient of `f(x) = ∫₀¹ B(tx) ⬝ᵥ x dt`: differentiate
under the integral; by symmetry of `DB` the integrand is the derivative of `t ↦ t B(tx) ⬝ᵥ h`. The file's
overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 fderiv_radialPrimitive
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory

/-- The radial primitive of the 1-form `B ⬝ᵥ ·`: `f(x) = ∫₀¹ B(tx) ⬝ᵥ x dt`. -/
noncomputable def radialPrimitive (B : E3 → E3) (x : E3) : ℝ := ∫ t in (0 : ℝ)..1, B (t • x) ⬝ᵥ x

/-- **Poincaré lemma for 1-forms on `ℝ³`.** -/
theorem fderiv_radialPrimitive {B : E3 → E3} (hB : ContDiff ℝ 1 B) (hc : ∀ y, curl B y = 0)
    (x : E3) : DifferentiableAt ℝ (radialPrimitive B) x ∧
      ∀ h, fderiv ℝ (radialPrimitive B) x h = B x ⬝ᵥ h := by
  set G : E3 × ℝ → ℝ := fun z => B (z.2 • z.1) ⬝ᵥ z.1 with hG
  have hGc : ContDiff ℝ 1 G :=
    contDiff_dot (hB.comp (contDiff_snd.smul contDiff_fst)) contDiff_fst
  set F' : E3 → ℝ → E3 →L[ℝ] ℝ := fun y t =>
    (fderiv ℝ G (y, t)).comp (ContinuousLinearMap.inl ℝ E3 ℝ) with hF'
  have hGf : Continuous (fderiv ℝ G) := hGc.continuous_fderiv le_rfl
  have hF'c : Continuous fun z : E3 × ℝ => F' z.1 z.2 := by
    have hinl : Continuous fun _ : E3 × ℝ => ContinuousLinearMap.inl ℝ E3 ℝ := continuous_const
    exact hGf.clm_comp hinl
  have hd : ∀ y t, HasFDerivAt (fun y => B (t • y) ⬝ᵥ y) (F' y t) y := fun y t => by
    have h1 : HasFDerivAt G (fderiv ℝ G (y, t)) (y, t) :=
      (hGc.differentiable le_rfl _).hasFDerivAt
    exact HasFDerivAt.comp (f := fun y : E3 => (y, t)) y h1 (hasFDerivAt_prodMk_left y t)
  obtain ⟨C, hC⟩ := ((isCompact_closedBall x 1).prod (isCompact_Icc (a := (0 : ℝ)) (b := 1))
    ).exists_bound_of_continuousOn hF'c.continuousOn
  have hcont : ∀ y, Continuous fun t : ℝ => B (t • y) ⬝ᵥ y := fun y =>
    hGc.continuous.comp (Continuous.prodMk_right y)
  have key := intervalIntegral.hasFDerivAt_integral_of_dominated_of_fderiv_le (μ := volume)
    (F := fun y t => B (t • y) ⬝ᵥ y) (F' := F') (x₀ := x) (a := 0) (b := 1) (bound := fun _ => C)
    (ε := 1) one_pos (Filter.Eventually.of_forall fun y => (hcont y).aestronglyMeasurable)
    ((hcont x).intervalIntegrable _ _)
    (hF'c.comp (Continuous.prodMk_right x)).aestronglyMeasurable
    (Filter.Eventually.of_forall fun t ht y hy =>
      hC (y, t) ⟨Metric.ball_subset_closedBall hy, by
        rw [Set.uIoc_of_le zero_le_one] at ht; exact ⟨ht.1.le, ht.2⟩⟩)
    intervalIntegrable_const (Filter.Eventually.of_forall fun t _ y _ => hd y t)
  have hF'x : Continuous (F' x) := hF'c.comp (Continuous.prodMk_right x)
  refine ⟨key.differentiableAt, fun h => ?_⟩
  rw [show fderiv ℝ (radialPrimitive B) x = _ from key.fderiv,
    ContinuousLinearMap.intervalIntegral_apply (hF'x.intervalIntegrable _ _)]
  have hBd := hB.differentiable le_rfl
  have hval : ∀ t : ℝ, F' x t h = B (t • x) ⬝ᵥ h + t * (fderiv ℝ B (t • x) x ⬝ᵥ h) := fun t => by
    have hs : HasFDerivAt (fun y : E3 => t • y) (t • ContinuousLinearMap.id ℝ E3) x :=
      (hasFDerivAt_id x).const_smul t
    have hc1 : HasFDerivAt (fun y : E3 => B (t • y))
        ((fderiv ℝ B (t • x)).comp (t • ContinuousLinearMap.id ℝ E3)) x :=
      (hBd (t • x)).hasFDerivAt.comp x hs
    rw [← (hd x t).fderiv, fderiv_dot_apply hc1.differentiableAt differentiableAt_fun_id,
      show fderiv ℝ (fun y => B (t • y)) x = _ from hc1.fderiv]
    simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.smul_apply,
      ContinuousLinearMap.id_apply, map_smul, smul_dotProduct, smul_eq_mul, fderiv_id']
    rw [fderiv_dot_symm_of_curl_eq_zero (hBd _) (hc _) h x]
    ring
  have hder : ∀ t : ℝ, HasDerivAt (fun t : ℝ => t * (B (t • x) ⬝ᵥ h)) (F' x t h) t := fun t => by
    have h2 : HasDerivAt (fun t : ℝ => B (t • x)) (fderiv ℝ B (t • x) x) t := by
      simpa using (hBd (t • x)).hasFDerivAt.comp_hasDerivAt t ((hasDerivAt_id t).smul_const x)
    have h3 : HasDerivAt (fun t : ℝ => B (t • x) ⬝ᵥ h) (fderiv ℝ B (t • x) x ⬝ᵥ h) t := by
      unfold dotProduct
      exact HasDerivAt.fun_sum fun i _ => ((hasDerivAt_pi.mp h2) i).mul_const _
    have h4 := (hasDerivAt_id t).mul h3
    rw [hval]
    simpa using h4
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hder t)
    ((hF'x.clm_apply continuous_const).intervalIntegrable _ _)]
  simp

end QOU.FluidDynamics.KhesinHelicityR3
