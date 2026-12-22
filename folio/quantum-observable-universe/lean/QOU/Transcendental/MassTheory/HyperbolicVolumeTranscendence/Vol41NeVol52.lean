import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.Vol41NeVolB3

/-!
# `HyperbolicVolumeTranscendence`, step 4 of 6: `vol_4_1_ne_vol_5_2`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step.
The file's overview is in `HyperbolicVolumeTranscendence.lean`. Statement and proof unchanged.

Archimedean step: T3 vol_4_1_ne_vol_5_2
-/

open QOU.KnotTheory QOU.KnotRegistry
namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- Vol(4₁) ≠ Vol(5₂). -/
theorem vol_4_1_ne_vol_5_2 : vol_4_1 ≠ vol_5_2 := by
  unfold vol_4_1 vol_5_2 figureEightEntry vol_figure_eight
  norm_num

end QOU.Archimedean
