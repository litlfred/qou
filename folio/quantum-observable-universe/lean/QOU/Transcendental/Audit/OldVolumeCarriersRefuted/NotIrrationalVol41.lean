import QOU.Transcendental.Audit.OldVolumeCarriersRefuted
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier

/-!
# `OldVolumeCarriersRefuted`, step 2 of 4: `not_irrational_vol_4_1`

Split from `QOU.Transcendental.Audit.OldVolumeCarriersRefuted` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `OldVolumeCarriersRefuted.lean`, which holds step 1.

Archimedean step: T3 not_irrational_vol_4_1
-/

namespace QOU.Audit.ChunkC
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- `vol_4_1` is a rational number. -/
theorem not_irrational_vol_4_1 : ¬ Irrational vol_4_1 := by
  rw [vol_4_1_eq_rat]; exact fun h => h.ne_rat _ rfl

end QOU.Audit.ChunkC
