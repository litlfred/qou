import QOU.Transcendental.BraidKnotOctonion.PLLipschitz
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.EMetricSpace.Lipschitz

/-!
# `PLLipschitz`, step 2 of 3: `exists_lipschitz_H`

Split from `QOU.Transcendental.BraidKnotOctonion.PLLipschitz` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_lipschitz_H
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]
variable {L L' : PolygonalLink ℝ E}

namespace AmbientIsotopy


/-- **The homeomorphisms of a PL ambient isotopy are uniformly Lipschitz** (finite dimension). -/
theorem exists_lipschitz_H [FiniteDimensional ℝ E] (I : AmbientIsotopy L L')
    (h : IsPL ℝ I.track) : ∃ K, ∀ t, LipschitzWith K (I.H t) := by
  obtain ⟨K, hK⟩ := h.lipschitz
  refine ⟨K, fun t => LipschitzWith.of_dist_le_mul fun x y => ?_⟩
  have := hK.dist_le_mul ((t : ℝ), x) ((t : ℝ), y)
  simpa [track, Prod.dist_eq, clamp01, Set.projIcc_val] using this


end AmbientIsotopy
end QOU.MathlibExt.PL
