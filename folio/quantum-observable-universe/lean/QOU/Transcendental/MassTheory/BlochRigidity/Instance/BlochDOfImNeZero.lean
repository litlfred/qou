import QOU.Transcendental.MassTheory.BlochRigidity.Instance.ContinuousOnBlochD

/-!
# `Instance`, step 2 of 7: `blochD_of_im_ne_zero`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Instance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Instance.lean`.

Archimedean step: T1 blochD_of_im_ne_zero
-/

open Complex
namespace QOU.Archimedean.FiveTermProof
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

theorem blochD_of_im_ne_zero {z : ℂ} (h : z.im ≠ 0) : blochD z = DNZ z := by
  have : ¬ (z.im = 0 ∧ 1 < z.re) := fun h' => h h'.1
  simp [blochD, this]

end QOU.Archimedean.FiveTermProof
