import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges.HasDerivAtBentRight

/-!
# Edges in general position: `reg_bent`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 reg_bent
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma reg_bent (p m q : R3) (a : ℝ) : Reg a (bent p m q) := by
  refine ⟨(continuous_bent p m q).continuousOn, {1 / 2}, countable_singleton _,
    max ‖(2 : ℝ) • (m - p)‖ ‖(-2 : ℝ) • (m - q)‖, fun t ht => ?_⟩
  rcases lt_or_gt_of_ne ht.2 with h | h
  · have h1 := hasDerivAt_bent_left p m q h
    exact ⟨h1.differentiableAt, by rw [h1.deriv]; exact le_max_left _ _⟩
  · have h1 := hasDerivAt_bent_right p m q h
    exact ⟨h1.differentiableAt, by rw [h1.deriv]; exact le_max_right _ _⟩

end MathlibExt.KhesinClosed
