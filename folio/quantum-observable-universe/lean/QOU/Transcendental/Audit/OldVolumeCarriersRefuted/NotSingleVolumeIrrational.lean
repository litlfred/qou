import QOU.Transcendental.Audit.OldVolumeCarriersRefuted.NotIrrationalVol41
import QOU.Transcendental.Audit.OldVolumeCarriersRefuted
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier

/-!
# `OldVolumeCarriersRefuted`, step 3 of 4: `not_singleVolumeIrrational`

Split from `QOU.Transcendental.Audit.OldVolumeCarriersRefuted` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `OldVolumeCarriersRefuted.lean`, which holds step 1.

Archimedean step: T3 not_singleVolumeIrrational
-/

namespace QOU.Audit.ChunkC
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- `SingleVolumeIrrational` has no instance. -/
theorem not_singleVolumeIrrational (h : SingleVolumeIrrational) : False :=
  not_irrational_vol_4_1 h.vol_4_1_irrational

end QOU.Audit.ChunkC
