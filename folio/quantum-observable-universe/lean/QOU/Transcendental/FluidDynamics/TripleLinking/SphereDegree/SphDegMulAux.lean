import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.ContDiffPDer
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.ContDiffStar
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.ContinuousVolPull
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IntegralDivPeriodic
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsImLogL
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsImLogR
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsPerPDer
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerLogL
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerLogR
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerMul
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.VolPullEqLogR
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.VolPullMul

/-!
# The degree of maps of the 3-torus into the 3-sphere: `sphDeg_mul_aux`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `sphDeg_mul_aux`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The degree of maps into the 3-sphere is additive**, for twice differentiable maps. -/
lemma sphDeg_mul_aux {f g : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 2 f) (hg : ContDiff ℝ 2 g) (pf : IsPer f) (pg : IsPer g)
    (hf1 : ∀ x, ‖f x‖ = 1) (hg1 : ∀ x, ‖g x‖ = 1) : sphDeg (fun x => f x * g x) = sphDeg f + sphDeg g := by
  have f1 : ContDiff ℝ 1 f := hf.of_le (by norm_num)
  have g1 : ContDiff ℝ 1 g := hg.of_le (by norm_num)
  have cA : ∀ i, ContDiff ℝ 1 (logL f i) := fun i => (contDiff_star (n := 1) f1).mul (contDiff_pDer hf i)
  have cB : ∀ i, ContDiff ℝ 1 (logR g i) := fun i => (contDiff_pDer hg i).mul (contDiff_star (n := 1) g1)
  have pA : ∀ i, IsPer (logL f i) := fun i x j => by simp only [logL, pf x j, pf.pDer i x j]
  have pB : ∀ i, IsPer (logR g i) := fun i x j => by simp only [logR, pg x j, pg.pDer i x j]
  let re : ℍ[ℝ] →L[ℝ] ℝ := ⟨⟨⟨fun q => q.re, fun _ _ => rfl⟩, fun _ _ => rfl⟩, Quaternion.continuous_re⟩
  let V : Fin 3 → Fin 3 → E3 → ℝ := fun i j x => (logL f i x * logR g j x - logL f j x * logR g i x).re
  let W : Fin 3 → E3 → ℝ := ![V 1 2, V 2 0, V 0 1]
  have cV : ∀ i j, ContDiff ℝ 1 (V i j) := fun i j => re.contDiff.comp (((cA i).mul (cB j)).sub ((cA j).mul (cB i)))
  have pV : ∀ i j, IsPer (V i j) := fun i j x k => by simp only [V, pA _ x k, pB _ x k]
  have dV : ∀ i j k x, pDer (V i j) k x = (pDer (logL f i) k x * logR g j x + logL f i x * pDer (logR g j) k x -
      (pDer (logL f j) k x * logR g i x + logL f j x * pDer (logR g i) k x)).re := fun i j k x => by
    have hA := fun i => (cA i).differentiable one_ne_zero x
    have hB := fun i => (cB i).differentiable one_ne_zero x
    have h : HasFDerivAt (V i j) _ x := re.hasFDerivAt.comp x (((hA i).mul (hB j)).sub ((hA j).mul (hB i))).hasFDerivAt
    have h2 := fderiv_sub ((hA i).mul (hB j)) ((hA j).mul (hB i))
    show fderiv ℝ (V i j) x _ = _
    rw [h.fderiv, h2]
    show ((pDer (fun y => logL f i y * logR g j y) k x) - (pDer (fun y => logL f j y * logR g i y) k x)).re = _
    rw [pDer_mul (hA i) (hB j), pDer_mul (hA j) (hB i)]
    congr 1; abel
  have hW : ∫ x in Icc (0 : E3) 1, ∑ i, pDer (W i) i x = 0 :=
    integral_div_periodic (by intro i; fin_cases i <;> exact cV _ _) (by intro i; fin_cases i <;> exact pV _ _)
  have pt : ∀ x, volPull (fun y => f y * g y) x = volPull f x + volPull g x + 2⁻¹ * ∑ i, pDer (W i) i x := fun x => by
    have key := vol3_add (A := fun i => logL f i x) (B := fun i => logR g i x) (dA := fun k i => pDer (logL f i) k x)
      (dB := fun k i => pDer (logR g i) k x) (fun i => isIm_logL f1 hf1 i x) (fun i => isIm_logR g1 hg1 i x)
      (fun k i => pDer_logL hf hf1 k i x) (fun k i => pDer_logR hg hg1 k i x)
    rw [volPull_mul (f1.differentiable one_ne_zero x) (g1.differentiable one_ne_zero x) (hf1 x) (hg1 x), volPull_eq_logR (f := g) x (hg1 x), volPull,
      Fin.sum_univ_three]
    simp only [W, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, dV]
    linarith
  have hint : ∀ {h : E3 → ℝ}, Continuous h → IntegrableOn h (Icc (0 : E3) 1) := fun h => h.continuousOn.integrableOn_compact isCompact_Icc
  have hWc : Continuous fun x => 2⁻¹ * ∑ i, pDer (W i) i x := by
    refine continuous_const.mul (continuous_finset_sum _ fun i _ => ?_)
    have : ContDiff ℝ 1 (W i) := by fin_cases i <;> exact cV _ _
    exact (this.continuous_fderiv one_ne_zero).clm_apply continuous_const
  simp only [sphDeg, pt]
  rw [integral_add (f := fun x => volPull f x + volPull g x) ((hint (continuous_volPull f1)).add (hint (continuous_volPull g1))) (hint hWc),
    integral_add (hint (continuous_volPull f1)) (hint (continuous_volPull g1)), integral_const_mul, hW]
  ring

end QOU.TripleLinking
