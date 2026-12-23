import QOU.Transcendental.MathlibExt.StraightSimplex.SimplexIntegralD

/-!
# Integration of forms over straight simplices, step 7 of 8: `pull_coneOp`

The overview is in `QOU.Transcendental.MathlibExt.StraightSimplex`.

Archimedean step: T3 `SmoothForms.pull_coneOp`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory
open scoped Topology ContDiff

variable {E E' F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] {U : Opens E} {V : Opens E'} {n : ℕ}

/-- The cone operator is natural for linear maps. -/
theorem pull_coneOp (hU : Convex ℝ (U : Set E)) (hV : Convex ℝ (V : Set E')) (a : E →L[ℝ] E')
    (h : MapsTo a U V) (p : U) (η : smoothForms F V (n + 1)) :
    pull a a.contDiff.contDiffOn h (coneOp hV ⟨a p, h p.2⟩ η) =
      coneOp hU p (pull a a.contDiff.contDiffOn h η) := by
  ext1 x hx
  rw [pull_apply _ _ _ hx, coneOp_apply _ _ _ (h hx), coneOp_apply _ _ _ hx, a.fderiv]
  have h₁ := (ContinuousAlternatingMap.compContinuousLinearMapCLM (ι := Fin n) (G := F)
    a).intervalIntegral_comp_comm (intervalIntegrable_coneIntegrand hV ⟨a p, h p.2⟩ η (h hx))
  refine h₁.symm.trans (intervalIntegral.integral_congr fun t ht => ?_)
  rw [uIcc_of_le zero_le_one] at ht
  have hr : ray (a p) (a x, t) = a (ray (p : E) (x, t)) := by simp [ray]
  simp only [coneIntegrand]
  rw [pull_apply _ _ _ (ray_mem (hU.starConvex p.2) hx ht), a.fderiv, hr]
  ext v
  refine congrArg (t ^ n • ·) (congrArg (η.1 (a (ray (p : E) (x, t)))) (funext fun i => ?_))
  refine Fin.cases ?_ (fun j => rfl) i
  exact (map_sub a x (p : E)).symm

end MathlibExt.SmoothForms
