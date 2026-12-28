import QOU.Transcendental.MathlibExt.StraightComparison.ListIntegralCons

/-!
# Integrals over straight simplices and invariant forms in group cohomology, step 2 of 12: `coneOp_coneOp`

The overview is in `QOU.Transcendental.MathlibExt.StraightComparison`.

Archimedean step: T3 `MathlibExt.SmoothForms.coneOp_coneOp`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open TopologicalSpace OrderedClique Set ManifoldForms

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}

/-- The cone operator has square zero. -/
theorem coneOp_coneOp (hU : Convex ℝ (U : Set E)) (p : U) {n : ℕ} (η : smoothForms ℝ U (n + 2)) :
    coneOp hU p (coneOp hU p η) = 0 := by
  refine ext fun x hx => ContinuousAlternatingMap.ext fun v => ?_
  rw [coneOp_apply_apply hU _ _ hx]
  refine (intervalIntegral.integral_congr (g := fun _ => (0 : ℝ)) fun t ht => ?_).trans intervalIntegral.integral_zero
  rw [uIcc_of_le zero_le_one] at ht
  have h₁ : (p : E) + t • (x - p) ∈ U := hU.add_smul_sub_mem p.2 hx ht
  change t ^ n * _ = 0
  rw [coneOp_apply_apply hU _ _ h₁]
  refine mul_eq_zero_of_right _ ?_
  refine (intervalIntegral.integral_congr (g := fun _ => (0 : ℝ)) fun s _ => ?_).trans intervalIntegral.integral_zero
  refine mul_eq_zero_of_right _ ?_
  rw [add_sub_cancel_left]
  have h := (η.1 ((p : E) + s • t • (x - p))).toAlternatingMap.map_update_smul
    (Fin.cons (x - p) (Fin.cons (x - p) v)) 0 t (x - p)
  rw [Fin.update_cons_zero, Fin.update_cons_zero] at h
  refine Eq.trans h (smul_eq_zero_of_right _ ?_)
  exact (η.1 ((p : E) + s • t • (x - p))).toAlternatingMap.map_eq_zero_of_eq _ (i := 0) (j := 1) rfl Fin.zero_ne_one

end MathlibExt.SmoothForms
