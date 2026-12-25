import QOU.Transcendental.MassTheory.VolumeIndependenceAudit.NotSingleVolumeIrrational
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.RingTheory.AlgebraicIndependent.Defs

/-!
# `VolumeIndependenceAudit`, step 3 of 4: `not_hyperbolicVolumeIndependence`

Split from `QOU.Transcendental.MassTheory.VolumeIndependenceAudit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 not_hyperbolicVolumeIndependence
-/


open QOU.KnotTheory QOU.KnotRegistry

namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky


/-- `HyperbolicVolumeIndependence` is false, since it implies `SingleVolumeIrrational`. -/
theorem not_hyperbolicVolumeIndependence : ¬ HyperbolicVolumeIndependence := fun h =>
  not_singleVolumeIrrational (@implies_single_irrational h)


end QOU.Archimedean
