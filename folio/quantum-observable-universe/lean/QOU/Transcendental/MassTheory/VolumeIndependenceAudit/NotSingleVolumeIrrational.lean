import QOU.Transcendental.MassTheory.VolumeIndependenceAudit
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.RingTheory.AlgebraicIndependent.Defs

/-!
# `VolumeIndependenceAudit`, step 2 of 4: `not_singleVolumeIrrational`

Split from `QOU.Transcendental.MassTheory.VolumeIndependenceAudit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 not_singleVolumeIrrational
-/


open QOU.KnotTheory QOU.KnotRegistry

namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky


/-- `SingleVolumeIrrational` is false: its first field asks that a decimal literal be
irrational. -/
theorem not_singleVolumeIrrational : ¬ SingleVolumeIrrational := fun h =>
  h.vol_4_1_irrational ⟨_, vol_4_1_eq_ratCast.symm⟩


end QOU.Archimedean
