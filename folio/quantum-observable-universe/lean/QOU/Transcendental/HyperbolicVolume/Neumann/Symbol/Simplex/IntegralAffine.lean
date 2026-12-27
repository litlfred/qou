import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralPartial
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Affine changes of variables on the standard triangle

A permutation of the three vertices of the triangle `{r₀, r₁ ≥ 0, r₀ + r₁ ≤ 1}` preserves the integral over it.

Archimedean step: T3 integral_corner_two_comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set

/-- **An affine map that permutes the triangle preserves the integral.** -/
theorem integral_corner_two_comp {a b c d e f : ℝ} (hdet : a * d - b * c = 1 ∨ a * d - b * c = -1)
    (himg : (fun r : Fin 2 → ℝ => ![e + a * r 0 + b * r 1, f + c * r 0 + d * r 1]) '' corner ℝ 2 = corner ℝ 2) (g : (Fin 2 → ℝ) → ℂ) :
    ∫ r in corner ℝ 2, g ![e + a * r 0 + b * r 1, f + c * r 0 + d * r 1] = ∫ r in corner ℝ 2, g r := by
  let T : (Fin 2 → ℝ) → Fin 2 → ℝ := fun r => ![e + a * r 0 + b * r 1, f + c * r 0 + d * r 1]
  let A : (Fin 2 → ℝ) →L[ℝ] Fin 2 → ℝ := LinearMap.toContinuousLinearMap (Matrix.toLin' !![a, b; c, d])
  have hA : ∀ r, A r = ![a * r 0 + b * r 1, c * r 0 + d * r 1] := fun r => by
    simp only [A, LinearMap.coe_toContinuousLinearMap', Matrix.toLin'_apply]
    funext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  have hT : ∀ r, T r = ![e, f] + A r := fun r => by
    rw [hA]; funext i; fin_cases i <;> simp [T] <;> ring
  have hd : ∀ r ∈ corner ℝ 2, HasFDerivWithinAt T A (corner ℝ 2) r := fun r _ =>
    ((A.hasFDerivAt.const_add ![e, f]).congr_of_eventuallyEq (Filter.Eventually.of_forall hT)).hasFDerivWithinAt
  have hD : A.det = a * d - b * c := by
    rw [ContinuousLinearMap.det, LinearMap.coe_toContinuousLinearMap, LinearMap.det_toLin', Matrix.det_fin_two_of]
  have hinj : InjOn T (corner ℝ 2) := fun r _ r' _ h => by
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp only [T, Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
    have hne : a * d - b * c ≠ 0 := by rcases hdet with h | h <;> rw [h] <;> norm_num
    funext i
    fin_cases i
    · exact mul_left_cancel₀ hne (by simp only [Fin.zero_eta]; linear_combination d * h0 - b * h1)
    · exact mul_left_cancel₀ hne (by simp only [Fin.mk_one]; linear_combination a * h1 - c * h0)
  have h := integral_image_eq_integral_abs_det_fderiv_smul volume (isCompact_corner 2).isClosed.measurableSet hd hinj g
  have habs : |A.det| = 1 := by rw [hD]; rcases hdet with h | h <;> rw [h] <;> norm_num
  rw [show T '' corner ℝ 2 = corner ℝ 2 from himg] at h
  rw [h]
  simp only [habs, one_smul]
  rfl

end QOU.HyperbolicVolume.Neumann
