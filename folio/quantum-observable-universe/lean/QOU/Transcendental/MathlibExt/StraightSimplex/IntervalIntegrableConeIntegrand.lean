import QOU.Transcendental.MathlibExt.SmoothForms

/-!
# Integration of forms over straight simplices, step 1 of 8: `intervalIntegrable_coneIntegrand`

The overview is in `QOU.Transcendental.MathlibExt.StraightSimplex`.

Archimedean step: T3 `SmoothForms.intervalIntegrable_coneIntegrand`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory
open scoped Topology ContDiff

variable {E E' F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] {U : Opens E} {V : Opens E'} {n : ℕ}

omit [CompleteSpace F] in
theorem intervalIntegrable_coneIntegrand (hU : Convex ℝ (U : Set E)) (p : U)
    (η : smoothForms F U (n + 1)) {x : E} (hx : x ∈ U) :
    IntervalIntegrable (fun t => coneIntegrand (p : E) η.1 (x, t)) volume 0 1 :=
  intervalIntegrable_slice (contDiffOn_coneIntegrand η.2.1).continuousOn
    fun _ ht => ray_mem (hU.starConvex p.2) hx ht

end MathlibExt.SmoothForms
