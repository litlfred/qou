import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.Vol52NeVolB3

/-!
# `HyperbolicVolumeTranscendence`, step 6 of 6: `pairwise_distinct`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step.
The file's overview is in `HyperbolicVolumeTranscendence.lean`. Statement and proof unchanged.

Archimedean step: T3 pairwise_distinct
-/

open QOU.KnotTheory QOU.KnotRegistry
namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- All three QOU hyperbolic volumes are pairwise distinct. -/
theorem pairwise_distinct :
    vol_4_1 ≠ vol_5_2 ∧ vol_4_1 ≠ vol_B3 ∧ vol_5_2 ≠ vol_B3 :=
  ⟨vol_4_1_ne_vol_5_2, vol_4_1_ne_vol_B3, vol_5_2_ne_vol_B3⟩

end QOU.Archimedean
