import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDConj

/-!
# `Instance`, step 6 of 7: `blochSymmetric_blochD`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Instance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Instance.lean`.

Archimedean step: T1 blochSymmetric_blochD
-/

open Complex
namespace QOU.Archimedean.FiveTermProof
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

theorem blochSymmetric_blochD : BlochSymmetric blochD :=
  ⟨fun _ _ _ => blochD_inv, blochD_conj⟩

end QOU.Archimedean.FiveTermProof
