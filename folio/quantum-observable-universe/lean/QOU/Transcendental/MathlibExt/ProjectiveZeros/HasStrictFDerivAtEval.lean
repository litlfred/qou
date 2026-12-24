/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.ProjectiveZeros.IsOpenCoord
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.Analytic.Polynomial
import Mathlib.Analysis.Calculus.FDeriv.Mul

set_option autoImplicit false

/-!
# Holomorphic parameters: `hasStrictFDerivAt_eval`

Archimedean step: T3 `hasStrictFDerivAt_eval`
-/

open MvPolynomial Topology ContDiff

namespace ProjectiveZeros

/-- The derivative of a polynomial function, with the partial derivatives of the polynomial. -/
theorem hasStrictFDerivAt_eval {n : ℕ} (p : MvPolynomial (Fin n) ℂ) (v : Fin n → ℂ) :
    HasStrictFDerivAt (fun y => eval y p) (∑ a, eval v (pderiv a p) • ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin n => ℂ) a) v := by
  induction p using MvPolynomial.induction_on with
  | C c =>
    simp only [eval_C]
    exact (hasStrictFDerivAt_const (𝕜 := ℂ) c v).congr_fderiv (by ext w; simp)
  | add p q hp hq =>
    simp only [map_add]
    refine (hp.add hq).congr_fderiv ?_
    ext w
    simp [add_mul, Finset.sum_add_distrib]
  | mul_X p i hp =>
    have h := hp.mul (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin n => ℂ) i).hasStrictFDerivAt (x := v)
    simp only [map_mul, eval_X]
    refine h.congr_fderiv ?_
    ext w
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, ContinuousLinearMap.proj_apply, ContinuousLinearMap.sum_apply,
      smul_eq_mul, Derivation.leibniz, pderiv_X, map_add, map_mul, eval_X, add_mul, Finset.sum_add_distrib, Finset.mul_sum, Pi.single_apply,
      apply_ite (eval v), map_zero, mul_ite, mul_one, mul_zero, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true,
      mul_assoc]

end ProjectiveZeros
