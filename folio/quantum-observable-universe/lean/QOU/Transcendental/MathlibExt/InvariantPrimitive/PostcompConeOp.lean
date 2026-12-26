import QOU.Transcendental.MathlibExt.PrimitiveDescent

/-!
# The invariant primitive of an invariant form with zero class, step 1 of 8: `postcomp_coneOp`

The overview is in `QOU.Transcendental.MathlibExt.InvariantPrimitive`.

Archimedean step: T3 `SmoothForms.postcomp_coneOp`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory
open scoped ContDiff

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

/-- The cone operator commutes with a linear map on the values. -/
theorem postcomp_coneOp {n : ℕ} (hU : Convex ℝ (U : Set E)) (p : U) (T : F →L[ℝ] F)
    (η : smoothForms F U (n + 1)) : postcomp T (coneOp hU p η) = coneOp hU p (postcomp T η) := by
  ext1 x hx
  rw [postcomp_apply _ _ hx, coneOp_apply _ _ _ hx, coneOp_apply _ _ _ hx]
  have h₁ := (ContinuousLinearMap.compContinuousAlternatingMapCLM ℝ E F F (ι := Fin n)
    T).intervalIntegral_comp_comm (intervalIntegrable_coneIntegrand hU p η hx)
  refine h₁.symm.trans (intervalIntegral.integral_congr fun t ht => ?_)
  rw [uIcc_of_le zero_le_one] at ht
  simp only [coneIntegrand]
  rw [postcomp_apply _ _ (ray_mem (hU.starConvex p.2) hx ht)]
  ext v
  exact map_smul T _ _

end MathlibExt.SmoothForms
