import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.Vol41NeVol52

/-!
# `HyperbolicVolumeTranscendence`, step 5 of 6: `vol_5_2_ne_vol_B3`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step.
The file's overview is in `HyperbolicVolumeTranscendence.lean`. Statement and proof unchanged.

Archimedean step: T3 vol_5_2_ne_vol_B3
-/

open QOU.KnotTheory QOU.KnotRegistry
namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- Vol(5₂) ≠ Vol(𝓑₃).  Proof: 5₂ ≈ 2.828 < 7.32 < 8·G = vol_B3. -/
theorem vol_5_2_ne_vol_B3 : vol_5_2 ≠ vol_B3 := by
  unfold vol_5_2 vol_B3
  have ⟨hlo, _⟩ := catalan_G_numerical_bounds
  intro h
  linarith

end QOU.Archimedean
