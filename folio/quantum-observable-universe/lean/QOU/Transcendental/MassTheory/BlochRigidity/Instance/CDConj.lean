import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDInv

/-!
# `Instance`, step 4 of 7: `cD_conj`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Instance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Instance.lean`.

Archimedean step: T1 cD_conj
-/

open Complex
namespace QOU.Archimedean.FiveTermProof
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

theorem cD_conj (z : ℂ) : cD ((starRingEnd ℂ) z) = (starRingEnd ℂ) (cD z) := by
  have h1 : ‖(1 : ℂ) - (starRingEnd ℂ) z‖ = ‖1 - z‖ := by
    rw [show (1 : ℂ) - (starRingEnd ℂ) z = (starRingEnd ℂ) (1 - z) by simp, Complex.norm_conj]
  unfold cD
  rw [Complex.norm_conj, h1]
  simp [map_div₀, map_sub, map_neg, conj_ofReal]

end QOU.Archimedean.FiveTermProof
