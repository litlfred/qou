import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.VolB3NeZero

/-!
# `HyperbolicVolumeTranscendence`, step 3 of 6: `vol_4_1_ne_vol_B3`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step.
The file's overview is in `HyperbolicVolumeTranscendence.lean`. Statement and proof unchanged.

Archimedean step: T3 vol_4_1_ne_vol_B3
-/

open QOU.KnotTheory QOU.KnotRegistry
namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- Vol(4₁) ≠ Vol(𝓑₃).  Proof: 4₁ ≈ 2.030 < 7.32 < 8·G = vol_B3. -/
theorem vol_4_1_ne_vol_B3 : vol_4_1 ≠ vol_B3 := by
  unfold vol_4_1 vol_B3 figureEightEntry vol_figure_eight
  have ⟨hlo, _⟩ := catalan_G_numerical_bounds
  intro h
  linarith

end QOU.Archimedean
