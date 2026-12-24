import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Reflection`, step 1 of 2: `cD_one_sub`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Reflection` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Reflection.lean`.

Archimedean step: T1 cD_one_sub
-/

open Complex

namespace QOU.Archimedean.FiveTermProof
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

/-- The derivative kernel is symmetric under `z ↦ 1 − z`. -/
theorem cD_one_sub (z : ℂ) : cD (1 - z) = cD z := by
  unfold cD
  rw [show (1 : ℂ) - (1 - z) = z by ring]
  ring

end QOU.Archimedean.FiveTermProof
