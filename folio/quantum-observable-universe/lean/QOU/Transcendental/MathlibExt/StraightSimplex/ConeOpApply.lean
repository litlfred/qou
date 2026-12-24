import QOU.Transcendental.MathlibExt.StraightSimplex.IntervalIntegrableConeIntegrand

/-!
# Integration of forms over straight simplices, step 2 of 8: `coneOp_apply`

The overview is in `QOU.Transcendental.MathlibExt.StraightSimplex`.

Archimedean step: T3 `SmoothForms.coneOp_apply`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory
open scoped Topology ContDiff

variable {E E' F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] {U : Opens E} {V : Opens E'} {n : ℕ}

/-- The cone operator with vertex `p` on smooth forms. -/
noncomputable def coneOp (hU : Convex ℝ (U : Set E)) (p : U) :
    smoothForms F U (n + 1) →ₗ[ℝ] smoothForms F U n where
  toFun η := ofFun (cone (p : E) η.1) (contDiffOn_cone U.isOpen (hU.starConvex p.2) η.2.1)
  map_add' η ζ := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_add, Submodule.coe_add, Pi.add_apply, ofFun_apply _ hx,
      ofFun_apply _ hx]
    refine (intervalIntegral.integral_congr fun t _ => ?_).trans (intervalIntegral.integral_add
      (intervalIntegrable_coneIntegrand hU p η hx) (intervalIntegrable_coneIntegrand hU p ζ hx))
    simp only [coneIntegrand, Pi.add_apply, ContinuousAlternatingMap.curryLeft_add, smul_add,
      ContinuousLinearMap.add_apply]
  map_smul' c η := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_smul, Submodule.coe_smul, Pi.smul_apply, ofFun_apply _ hx]
    refine (intervalIntegral.integral_congr fun t _ => ?_).trans (intervalIntegral.integral_smul c _)
    simp only [coneIntegrand, Pi.smul_apply, ContinuousAlternatingMap.curryLeft_smul,
      ContinuousLinearMap.smul_apply]
    exact smul_comm _ _ _

omit [CompleteSpace F] in
theorem coneOp_apply (hU : Convex ℝ (U : Set E)) (p : U) (η : smoothForms F U (n + 1)) {x : E}
    (hx : x ∈ U) : (coneOp hU p η).1 x = cone (p : E) η.1 x :=
  ofFun_apply (contDiffOn_cone U.isOpen (hU.starConvex p.2) η.2.1) hx

end MathlibExt.SmoothForms
