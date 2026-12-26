import QOU.Transcendental.MathlibExt.PoincareLemma.ContDiffOnConeIntegrand

/-!
# The Poincaré lemma on an open star-shaped set, step 7 of 18: `contDiffOn_cone`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.contDiffOn_cone`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

/-- The cone operator preserves smoothness. -/
theorem contDiffOn_cone (hU : IsOpen U) (hp : StarConvex ℝ p U) {m : ℕ∞}
    {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F} (hη : ContDiffOn ℝ m η U) :
    ContDiffOn ℝ m (cone p η) U :=
  contDiffOn_integral_unitInterval (hU.preimage (continuous_ray p)) hU
    (fun _ hx _ ht => ray_mem hp hx ht) (contDiffOn_coneIntegrand hη)

end MathlibExt.Poincare
