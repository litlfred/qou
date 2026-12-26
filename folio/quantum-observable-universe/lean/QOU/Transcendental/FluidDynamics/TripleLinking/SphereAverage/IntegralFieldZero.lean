import QOU.Core.TripleLinking.InvariantField
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift

/-!
# The average of a function on the 3-sphere along a map of the 3-torus: `integral_field_zero`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereAverage`.

Archimedean step: T2 `integral_field_zero`

-- Ref: [dgkmsv2009] §2; standard proof that the integral of a top form over a torus factors through its class.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The derivative along an invariant vector field integrates to zero. -/
lemma integral_field_zero {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 2 f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) {H : ℍ[ℝ] → ℝ} (hH : ContDiff ℝ 1 H)
    {a : ℍ[ℝ]} (ha : IsIm a) : ∫ x in Icc (0 : E3) 1, fderiv ℝ H (f x) (f x * a) * volPull f x = 0 := by
  have f1 : ContDiff ℝ 1 f := hf.of_le (by norm_num)
  have cA : ∀ i, ContDiff ℝ 1 (logL f i) := fun i => (contDiff_star (n := 1) f1).mul (contDiff_pDer hf i)
  have pA : ∀ i, IsPer (logL f i) := fun i x j => by simp only [logL, p x j, p.pDer i x j]
  let re : ℍ[ℝ] →L[ℝ] ℝ := ⟨⟨⟨fun q => q.re, fun _ _ => rfl⟩, fun _ _ => rfl⟩, Quaternion.continuous_re⟩
  let V : Fin 3 → Fin 3 → E3 → ℝ := fun i j x => vol3 a (logL f i x) (logL f j x)
  have cV : ∀ i j, ContDiff ℝ 1 (V i j) := fun i j => (re.contDiff.comp ((contDiff_const.mul (cA i)).mul (cA j))).neg
  have cHf : ContDiff ℝ 1 fun x => H (f x) := hH.comp f1
  let W : Fin 3 → E3 → ℝ := ![fun x => H (f x) * V 1 2 x, fun x => H (f x) * V 2 0 x, fun x => H (f x) * V 0 1 x]
  have dV : ∀ i j k x, pDer (V i j) k x = vol3 a (pDer (logL f i) k x) (logL f j x) + vol3 a (logL f i x) (pDer (logL f j) k x) := fun i j k x => by
    have hA := fun i => (cA i).differentiable one_ne_zero x
    have h0 : DifferentiableAt ℝ (fun x => a * logL f i x) x := (differentiableAt_const a).mul (hA i)
    have e1 : pDer (V i j) k x = -(re (pDer (fun x => a * logL f i x * logL f j x) k x)) := by
      have := ((re.hasFDerivAt.comp x (h0.mul (hA j)).hasFDerivAt).neg).fderiv
      exact (congrArg (fun L : E3 →L[ℝ] ℝ => L (Pi.single k 1)) this)
    rw [e1, pDer_mul h0 (hA j), pDer_mul (differentiableAt_const a) (hA i), pDer_const_eq (c := a) (fun _ => rfl)]
    show -(a * logL f i x * pDer (logL f j) k x + (a * pDer (logL f i) k x + 0 * logL f i x) * logL f j x).re = _
    rw [zero_mul, add_zero, Quaternion.re_add, vol3, vol3]; ring
  have dW : ∀ i j k x, pDer (fun x => H (f x) * V i j x) k x = H (f x) * pDer (V i j) k x + V i j x * fderiv ℝ H (f x) (f x * logL f k x) := fun i j k x => by
    have hc : HasFDerivAt (fun x => H (f x)) ((fderiv ℝ H (f x)).comp (fderiv ℝ f x)) x :=
      (hH.differentiable one_ne_zero (f x)).hasFDerivAt.comp x (f1.differentiable one_ne_zero x).hasFDerivAt
    have := (hc.mul ((cV i j).differentiable one_ne_zero x).hasFDerivAt).fderiv
    have e := congrArg (fun L : E3 →L[ℝ] ℝ => L (Pi.single k 1)) this
    refine e.trans ?_
    rw [logL, ← mul_assoc, mul_star_self_of_norm (h1 x), one_mul]; rfl
  have hW : ∫ x in Icc (0 : E3) 1, ∑ i, pDer (W i) i x = 0 :=
    integral_div_periodic (by intro i; fin_cases i <;> exact cHf.mul (cV _ _)) (by
      intro i; fin_cases i <;> intro x k <;> simp only [W, V, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, p x k, pA _ x k])
  refine Eq.trans ?_ hW
  congr 1; ext x
  have im := fun i => isIm_logL f1 h1 i x
  have imd : ∀ k i, IsIm (pDer (logL f i) k x) := fun k i => by
    have e := (re.hasFDerivAt.comp x ((cA i).differentiable one_ne_zero x).hasFDerivAt).fderiv
    have z := pDer_const_eq (f := re ∘ logL f i) (c := 0) (fun y => isIm_logL f1 h1 i y) k x
    rw [pDer, e] at z; exact z
  have c1 := vol3_closed (A := fun i => logL f i x) (dA := fun k i => pDer (logL f i) k x) ha im imd fun k i => pDer_logL hf h1 k i x
  have c2 := vol3_cramer (A := fun i => logL f i x) ha im
  have c3 := congrArg (fun q => fderiv ℝ H (f x) (f x * q)) c2
  simp only [mul_add, mul_smul_comm, map_add, map_smul, smul_eq_mul] at c3
  rw [Fin.sum_univ_three]
  simp only [W, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, dW, dV]
  simp only [V, volPull]
  linear_combination -c3 - H (f x) * c1

end QOU.TripleLinking
