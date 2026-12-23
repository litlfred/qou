import Mathlib.Analysis.Calculus.ContDiff.Bounds
import QOU.Transcendental.MathlibExt.IteratedDerivIntegral
import QOU.Transcendental.MathlibExt.StraightSimplex

/-!
# The growth of the cone operator, step 1 of 8: `norm_iteratedFDeriv_sub_const_le`

The overview is in `QOU.Transcendental.MathlibExt.ConeGrowth`.

Archimedean step: T3 `Poincare.norm_iteratedFDeriv_sub_const_le`
-/

namespace MathlibExt.Poincare

open MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

theorem norm_iteratedFDeriv_sub_const_le (p x : E) {R : ℝ} (hR : 1 ≤ R) (hx : ‖x - p‖ ≤ R)
    (i : ℕ) : ‖iteratedFDeriv ℝ i (fun y => y - p) x‖ ≤ R := by
  match i with
  | 0 => rwa [norm_iteratedFDeriv_zero]
  | i + 1 =>
    have h : fderiv ℝ (fun y : E => y - p) = fun _ => ContinuousLinearMap.id ℝ E := by
      ext1 y
      rw [fderiv_sub_const, fderiv_id']
    rw [← norm_iteratedFDeriv_fderiv, h]
    match i with
    | 0 => exact norm_iteratedFDeriv_zero.trans_le (ContinuousLinearMap.norm_id_le.trans hR)
    | i + 1 =>
      rw [iteratedFDeriv_const_of_ne i.succ_ne_zero, Pi.zero_apply, norm_zero]
      exact zero_le_one.trans hR

end MathlibExt.Poincare
