import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.LogNormInv

/-!
# `BlochWignerFiveTermInstance`, step 11 of 24: `cD_inv`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T1 cD_inv
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

theorem cD_inv {z : ℂ} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    cD z⁻¹ * (-(z ^ 2)⁻¹) = -cD z := by
  have h1z : (1 : ℂ) - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
  have e : (1 : ℂ) - z⁻¹ = -(1 - z) / z := by field_simp; ring
  have hn : Real.log ‖(1 : ℂ) - z⁻¹‖ = Real.log ‖1 - z‖ - Real.log ‖z‖ := by
    rw [e, norm_div, norm_neg, Real.log_div (norm_ne_zero_iff.2 h1z) (norm_ne_zero_iff.2 hz0)]
  have h1z' : (1 : ℂ) - z⁻¹ ≠ 0 := by rw [e]; exact div_ne_zero (neg_ne_zero.2 h1z) hz0
  unfold cD
  rw [log_norm_inv, hn]
  have hz1' : z - 1 ≠ 0 := sub_ne_zero.2 hz1
  have hz1'' : -1 + z ≠ 0 := by rw [add_comm, ← sub_eq_add_neg]; exact hz1'
  push_cast
  field_simp
  ring

end QOU.Archimedean.FiveTermProof
