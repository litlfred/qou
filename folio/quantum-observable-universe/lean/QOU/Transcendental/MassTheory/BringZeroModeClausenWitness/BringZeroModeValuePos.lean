import QOU.Transcendental.MassTheory.BringZeroModeClausenWitness.BringZeroModeValueLt

/-!
# `BringZeroModeClausenWitness`, step 2 of 3: `bringZeroModeValue_pos`

Split from `QOU.Transcendental.MassTheory.BringZeroModeClausenWitness` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BringZeroModeClausenWitness.lean`.

Archimedean step: T3 bringZeroModeValue_pos
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

theorem bringZeroModeValue_pos : 0 < bringZeroModeValue := by
  unfold bringZeroModeValue; positivity

end QOU.Archimedean
