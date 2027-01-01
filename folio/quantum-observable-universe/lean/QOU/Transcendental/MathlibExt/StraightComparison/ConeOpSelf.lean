import QOU.Transcendental.MathlibExt.StraightComparison.ConeOpConeOp

/-!
# Integrals over straight simplices and invariant forms in group cohomology, step 3 of 12: `coneOp_self`

The overview is in `QOU.Transcendental.MathlibExt.StraightComparison`.

Archimedean step: T3 `MathlibExt.SmoothForms.coneOp_self`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open TopologicalSpace OrderedClique Set ManifoldForms

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}

/-- The cone operator vanishes at its base point, in degree zero. -/
theorem coneOp_self (hU : Convex ℝ (U : Set E)) (p : U) (η : smoothForms ℝ U 1) : (coneOp hU p η).1 p = 0 := by
  refine ContinuousAlternatingMap.ext fun v => ?_
  rw [coneOp_apply_apply hU _ _ p.2]
  refine (intervalIntegral.integral_congr (g := fun _ => (0 : ℝ)) fun t _ => ?_).trans intervalIntegral.integral_zero
  refine mul_eq_zero_of_right _ ?_
  exact (η.1 _).toAlternatingMap.map_coord_zero 0 (by simp)

end MathlibExt.SmoothForms
