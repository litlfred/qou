import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDOfImNeZero

/-!
# `Instance`, step 3 of 7: `blochD_inv`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Instance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Instance.lean`.

Archimedean step: T1 blochD_inv
-/

open Complex
namespace QOU.Archimedean.FiveTermProof
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

/-- **Inversion.** `D(1/z) = −D(z)`. -/
theorem blochD_inv {z : ℂ} : blochD z⁻¹ = -blochD z := by
  by_cases h : z.im = 0
  · have hz : z = (z.re : ℂ) := Complex.ext (by simp) (by simp [h])
    rw [hz, ← ofReal_inv, blochD_ofReal, blochD_ofReal, neg_zero]
  · have hi : z⁻¹.im ≠ 0 := by
      rw [inv_im]
      have : normSq z ≠ 0 := normSq_eq_zero.not.2 (fun h0 => h (by rw [h0]; simp))
      exact div_ne_zero (neg_ne_zero.2 h) this
    rw [blochD_of_im_ne_zero hi, blochD_of_im_ne_zero h, DNZ_inv h]

end QOU.Archimedean.FiveTermProof
