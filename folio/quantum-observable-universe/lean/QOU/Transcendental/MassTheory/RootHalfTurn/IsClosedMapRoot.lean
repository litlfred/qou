import QOU.Transcendental.MassTheory.RootHalfTurn.ContinuousP

/-!
# `isClosedMap_root`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.RootCover`,
where the overview is.

Archimedean step: T3 isClosedMap_root
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set

/-- The projection is closed: the roots stay bounded while the parameter does. -/
lemma isClosedMap_root : IsClosedMap rootProj := by
  refine (isProperMap_iff_isCompact_preimage.mpr
    ⟨continuous_snd.comp continuous_subtype_val, fun K hK => ?_⟩).isClosedMap
  let f : ℂ → ℝ := fun z => 1 + ‖z + 1‖ + ‖z ^ 2 + z + 1‖ + ‖z ^ 3 + z ^ 2 + z + 1‖
  have hf : Continuous f := by fun_prop
  obtain ⟨M, hM⟩ := (hK.image hf).bddAbove
  have hc : IsClosedEmbedding (Subtype.val : Curve → ℂ × ℂ) :=
    (isClosed_singleton.preimage continuous_P).isClosedEmbedding_subtypeVal
  refine (hc.isCompact_preimage ((isCompact_closedBall (0 : ℂ) M).prod hK)).of_isClosed_subset
    (hK.isClosed.preimage (continuous_snd.comp continuous_subtype_val)) fun e he => ?_
  exact ⟨by simpa using (norm_root_le e.2).trans (hM ⟨_, he, rfl⟩), he⟩

end QOU.Mass.RootHalfTurn
