import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence

/-!
# `HyperbolicVolumeTranscendence`, step 1 of 6: `vol_4_1_ne_zero`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step.
The file's overview is in `HyperbolicVolumeTranscendence.lean`. Statement and proof unchanged.

Archimedean step: T3 vol_4_1_ne_zero
-/

open QOU.KnotTheory QOU.KnotRegistry
namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- Vol(4₁) ≠ 0. -/
theorem vol_4_1_ne_zero : vol_4_1 ≠ 0 := ne_of_gt vol_4_1_pos

end QOU.Archimedean
