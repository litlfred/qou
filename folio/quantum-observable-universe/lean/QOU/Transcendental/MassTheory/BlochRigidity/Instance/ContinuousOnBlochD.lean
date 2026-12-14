import QOU.Transcendental.MassTheory.BlochRigidity.Rigidity
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import QOU.Transcendental.BraidKnotOctonion.BlochWignerPositive

/-!
# `Instance`, step 1 of 7: `continuousOn_blochD`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Instance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Instance.lean`.

Archimedean step: T1 continuousOn_blochD
-/

open Complex

namespace QOU.Archimedean.FiveTermProof
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

theorem continuousOn_blochD : ContinuousOn blochD {0, 1}ᶜ := fun z hz => by
  have h : z ≠ 0 ∧ z ≠ 1 := by simpa using hz
  exact (hasFDerivAt_blochD h.1 h.2).continuousAt.continuousWithinAt

end QOU.Archimedean.FiveTermProof
