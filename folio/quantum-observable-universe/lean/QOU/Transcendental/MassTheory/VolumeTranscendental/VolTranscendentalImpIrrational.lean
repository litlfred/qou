import QOU.Transcendental.MassTheory.VolumeTranscendental
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import Mathlib.RingTheory.Algebraic.Defs
import Mathlib.RingTheory.Algebraic.Basic

/-!
# `VolumeTranscendental`, step 2 of 2: `volTranscendental_imp_irrational`

Split from `QOU.Transcendental.MassTheory.VolumeTranscendental` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 volTranscendental_imp_irrational
-/


namespace QOU.Archimedean

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint
open Polynomial


/-- **The transcendence rung sits strictly between the two the file already
    draws**: it implies irrationality of `vol_4_1`, and is not implied by it. -/
theorem volTranscendental_imp_irrational
    [HyperbolicVolumeIndependence] : Irrational vol_4_1 :=
  (implies_single_irrational).vol_4_1_irrational


end QOU.Archimedean
