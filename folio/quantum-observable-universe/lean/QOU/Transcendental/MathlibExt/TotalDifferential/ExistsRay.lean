import Mathlib.Analysis.ODE.PicardLindelof
import QOU.Transcendental.MathlibExt.TotalDifferential.RayEstimate

set_option backward.isDefEq.respectTransparency false

/-!
# The solution of a total differential equation along a ray

The overview is in `QOU.Transcendental.MathlibExt.TotalDifferential`. The solution stays in the
closed ball of radius `M ‖τ‖`, on which the bounds hold.

Archimedean step: T3 `MathlibExt.TotalDifferential.exists_ray`
-/

namespace MathlibExt.TotalDifferential

open Set Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- **The solution of a total differential equation along a ray.** -/
theorem exists_ray [CompleteSpace F] {A : E × F → E →L[ℝ] F}
    {A' : E × F → E × F →L[ℝ] E →L[ℝ] F} {a τ : E} {b : F} {ρ M K : ℝ}
    (H : Bounds A A' (ball (a, b) ρ) M K) (h1 : ‖τ‖ ≤ 1) (h2 : M * ‖τ‖ < ρ) :
    ∃ v : ℝ → F, v 0 = b ∧
      (∀ s ∈ Icc (0 : ℝ) 1, HasDerivWithinAt v (A (a + s • τ, v s) τ) (Icc 0 1) s) ∧
      ∀ s, ‖v s - b‖ ≤ M * ‖τ‖ := by
  have hM : 0 ≤ M := zero_le_one.trans H.one_le
  have h3 : ‖τ‖ < ρ := (le_mul_of_one_le_left (norm_nonneg _) H.one_le).trans_lt h2
  have hN : 0 ≤ M * ‖τ‖ := by positivity
  have mem : ∀ s ∈ Icc (0 : ℝ) 1, ∀ x ∈ closedBall b (M * ‖τ‖),
      ((a + s • τ, x) : E × F) ∈ ball (a, b) ρ := fun s hs x hx => by
    rw [mem_ball, Prod.dist_eq]
    refine max_lt ?_ ((mem_closedBall.mp hx).trans_lt h2)
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hs.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) hs.2).trans_lt h3
  have P : IsPicardLindelof (fun s x => A (a + s • τ, x) τ) (tmin := 0) (tmax := 1)
      ⟨0, left_mem_Icc.mpr zero_le_one⟩ b ⟨M * ‖τ‖, hN⟩ 0 ⟨M * ‖τ‖, hN⟩ ⟨M, hM⟩ := by
    refine ⟨fun s hs => LipschitzOnWith.of_dist_le_mul fun x hx y hy => ?_, fun x hx s hs => ?_,
      fun s hs x hx => (A _).le_of_opNorm_le (H.norm_le _ (mem s hs x hx)) τ, ?_⟩
    · have := H.convex.norm_image_sub_le_of_norm_hasFDerivWithin_le
        (fun x hx => (H.deriv x hx).hasFDerivWithinAt) H.norm_deriv_le
        (mem s hs y hy) (mem s hs x hx)
      rw [Prod.mk_sub_mk, sub_self, Prod.norm_mk, norm_zero, max_eq_right (norm_nonneg _)] at this
      rw [dist_eq_norm, dist_eq_norm, ← ContinuousLinearMap.sub_apply]
      exact (ContinuousLinearMap.le_of_opNorm_le _ this τ).trans
        (mul_le_of_le_one_right (by positivity) h1)
    · have k : ContinuousAt (fun s : ℝ => ((a + s • τ, x) : E × F)) s :=
        (continuous_const.add (continuous_id.smul continuous_const)).prodMk continuous_const
          |>.continuousAt
      exact ((ContinuousAt.comp (f := fun s : ℝ => ((a + s • τ, x) : E × F))
        (H.deriv _ (mem s hs x hx)).continuousAt k).clm_apply continuousAt_const).continuousWithinAt
    · simp
  obtain ⟨α, hα⟩ := ODE.FunSpace.exists_isFixedPt_next P (mem_closedBall_self le_rfl)
  refine ⟨α.compProj, ?_, fun s hs => ?_, fun s => ?_⟩
  · have h4 : α.compProj 0 = α ⟨0, left_mem_Icc.mpr zero_le_one⟩ :=
      ODE.FunSpace.compProj_of_mem (left_mem_Icc.mpr zero_le_one)
    rw [h4, ← hα, ODE.FunSpace.next_apply₀]
  · refine (ODE.hasDerivWithinAt_picard_Icc (left_mem_Icc.mpr zero_le_one)
      P.continuousOn_uncurry α.continuous_compProj.continuousOn
      (fun _ _ => α.compProj_mem_closedBall P.mul_max_le) b hs).congr_of_mem (fun t ht => ?_) hs
    nth_rw 1 [← hα]
    rw [ODE.FunSpace.compProj_of_mem ht, ODE.FunSpace.next_apply]
  · exact mem_closedBall_iff_norm.mp (α.compProj_mem_closedBall P.mul_max_le)

end MathlibExt.TotalDifferential
