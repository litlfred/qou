import QOU.Transcendental.MathlibExt.PlaneCoordinates
import QOU.Transcendental.MathlibExt.IdealSimplexVolume

/-!
# The standard three-form on the plane is the hyperbolic volume form, step 1 of 5: `coneOp_apply_apply`

The overview is in `QOU.Transcendental.MathlibExt.StraightVolumeForm`.

Archimedean step: T3 `MathlibExt.SmoothForms.coneOp_apply_apply`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}

/-- The values of the cone operator are integrals. -/
theorem coneOp_apply_apply (hU : Convex ℝ (U : Set E)) (p : U) {n : ℕ} (η : smoothForms ℝ U (n + 1)) {x : E} (hx : x ∈ U)
    (v : Fin n → E) : (coneOp hU p η).1 x v =
      ∫ t in (0 : ℝ)..1, t ^ n * η.1 (p + t • (x - p)) (Fin.cons (x - p) v) := by
  rw [coneOp_apply hU p η hx]
  have h := (ContinuousAlternatingMap.apply ℝ E ℝ v).intervalIntegral_comp_comm (intervalIntegrable_coneIntegrand hU p η hx)
  exact h.symm

end MathlibExt.SmoothForms
