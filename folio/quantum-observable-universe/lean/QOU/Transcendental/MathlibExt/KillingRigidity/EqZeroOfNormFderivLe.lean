import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.ODE.Gronwall

/-!
# Step 1 of 8: `eq_zero_of_norm_fderiv_le`

The overview is in `QOU.Transcendental.MathlibExt.KillingRigidity`.

Archimedean step: T3 `MathlibExt.LocalAction.eq_zero_of_norm_fderiv_le`
-/

namespace MathlibExt.LocalAction

open Filter Topology Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

/-- A map whose derivative is bounded by its value, and that vanishes at the centre of a ball,
vanishes on the ball. -/
theorem eq_zero_of_norm_fderiv_le {f : E → F} {f' : E → E →L[ℝ] F} {o : E} {r K : ℝ}
    (hf : ∀ u ∈ ball o r, HasFDerivAt f (f' u) u) (hK : ∀ u ∈ ball o r, ‖f' u‖ ≤ K * ‖f u‖)
    (h0 : f o = 0) {u : E} (hu : u ∈ ball o r) : f u = 0 := by
  have hr : 0 < r := pos_of_mem_ball hu
  have hmem : ∀ t ∈ Set.Icc (0 : ℝ) 1, o + t • (u - o) ∈ ball o r := fun t ht => by
    rw [mem_ball, dist_eq_norm] at hu ⊢
    rw [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg ht.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) ht.2).trans_lt hu
  have hd : ∀ t ∈ Set.Icc (0 : ℝ) 1, HasDerivAt (fun t : ℝ => f (o + t • (u - o)))
      (f' (o + t • (u - o)) (u - o)) t := fun t ht => by
    have h1 : HasDerivAt (fun t : ℝ => o + t • (u - o)) (u - o) t := by
      simpa using ((hasDerivAt_id t).smul_const (u - o)).const_add o
    exact (hf _ (hmem t ht)).comp_hasDerivAt t h1
  have h := norm_le_gronwallBound_of_norm_deriv_right_le (δ := 0) (K := K * ‖u - o‖) (ε := 0)
    (fun t ht => (hd t ht).continuousAt.continuousWithinAt)
    (fun t ht => (hd t ⟨ht.1, ht.2.le⟩).hasDerivWithinAt) (by simp [h0])
    (fun t ht => by
      rw [add_zero]
      calc _ ≤ ‖f' (o + t • (u - o))‖ * ‖u - o‖ := ContinuousLinearMap.le_opNorm _ _
        _ ≤ (K * ‖f (o + t • (u - o))‖) * ‖u - o‖ :=
          mul_le_mul_of_nonneg_right (hK _ (hmem t ⟨ht.1, ht.2.le⟩)) (norm_nonneg _)
        _ = _ := by ring) 1 (Set.right_mem_Icc.mpr zero_le_one)
  rw [gronwallBound_ε0_δ0, one_smul, add_sub_cancel] at h
  exact norm_le_zero_iff.mp h

end MathlibExt.LocalAction
