import QOU.Transcendental.MathlibExt.ConeGrowth.NormIteratedFDerivSubConstLe

/-!
# The growth of the cone operator, step 2 of 8: `norm_iteratedFDeriv_ray_le`

The overview is in `QOU.Transcendental.MathlibExt.ConeGrowth`.

Archimedean step: T3 `Poincare.norm_iteratedFDeriv_ray_le`
-/

namespace MathlibExt.Poincare

open MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

theorem norm_iteratedFDeriv_ray_le (p x : E) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {i : ℕ}
    (hi : 1 ≤ i) : ‖iteratedFDeriv ℝ i (fun y => ray p (y, t)) x‖ ≤ 1 ^ i := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hi
  have h : fderiv ℝ (fun y : E => ray p (y, t)) = fun _ => t • ContinuousLinearMap.id ℝ E := by
    ext1 y
    have := (((hasFDerivAt_id (𝕜 := ℝ) y).sub_const p).const_smul t).const_add p
    exact this.fderiv
  rw [← norm_iteratedFDeriv_fderiv, h, one_pow]
  match i with
  | 0 =>
    refine norm_iteratedFDeriv_zero.trans_le ((norm_smul_le _ _).trans ?_)
    rw [Real.norm_of_nonneg ht.1]
    exact mul_le_one₀ ht.2 (norm_nonneg _) ContinuousLinearMap.norm_id_le
  | i + 1 =>
    rw [iteratedFDeriv_const_of_ne i.succ_ne_zero, Pi.zero_apply, norm_zero]
    exact zero_le_one

end MathlibExt.Poincare
