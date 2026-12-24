/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.FDeriv.Pi
import Mathlib.Analysis.Calculus.Deriv.Inv

/-!
# Shifts of a simplex: the derivative of the normalized exponential

The overview is in `QOU.Transcendental.SimplexShift`.

Archimedean step: T3 `hasFDerivAt_softmax`
-/

set_option autoImplicit false

namespace QOU.Archimedean.SimplexShift

open Finset

variable {ι : Type*} [Fintype ι]

/-- The normalized exponential: the point of the open simplex with logarithmic coordinates `y`. -/
noncomputable def softmax (y : ι → ℝ) (v : ι) : ℝ := Real.exp (y v) / ∑ u, Real.exp (y u)

/-- **The derivative of the normalized exponential** is `h ↦ p (h - ∑ p h)`. -/
theorem hasFDerivAt_softmax [Nonempty ι] (y : ι → ℝ) (v : ι) :
    HasFDerivAt (fun y => softmax y v) (softmax y v • ((ContinuousLinearMap.proj v : (ι → ℝ) →L[ℝ] ℝ) -
      ∑ u, softmax y u • (ContinuousLinearMap.proj u : (ι → ℝ) →L[ℝ] ℝ))) y := by
  have he : ∀ u, HasFDerivAt (fun y : ι → ℝ => Real.exp (y u))
      (Real.exp (y u) • (ContinuousLinearMap.proj u : (ι → ℝ) →L[ℝ] ℝ)) y := fun u =>
    (hasFDerivAt_apply u y).exp
  have hZ : (∑ u, Real.exp (y u)) ≠ 0 := (sum_pos (fun u _ => Real.exp_pos (y u)) univ_nonempty).ne'
  have h := (he v).mul ((hasDerivAt_inv hZ).comp_hasFDerivAt y (HasFDerivAt.fun_sum fun u _ => he u))
  refine h.congr_fderiv (ContinuousLinearMap.ext fun x => ?_)
  simp only [softmax, ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.sum_apply, ContinuousLinearMap.proj_apply, smul_eq_mul, Function.comp_apply]
  have h2 : ∑ u, Real.exp (y u) / (∑ w, Real.exp (y w)) * x u =
      (∑ w, Real.exp (y w))⁻¹ * ∑ u, Real.exp (y u) * x u := by
    rw [mul_sum]; exact sum_congr rfl fun u _ => by ring
  rw [h2]
  field_simp
  ring

end QOU.Archimedean.SimplexShift
