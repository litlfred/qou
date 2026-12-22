import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.Vol41NeZero

/-!
# `HyperbolicVolumeTranscendence`, step 2 of 6: `vol_B3_ne_zero`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step.
The file's overview is in `HyperbolicVolumeTranscendence.lean`. Statement and proof unchanged.

Archimedean step: T3 vol_B3_ne_zero
-/

open QOU.KnotTheory QOU.KnotRegistry
namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- Vol(𝓑₃) ≠ 0. -/
theorem vol_B3_ne_zero : vol_B3 ≠ 0 := ne_of_gt vol_B3_pos

end QOU.Archimedean
