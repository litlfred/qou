import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal.BringSurfaceAreaEqGaussBonnet

/-!
# `EmCouplingBringZeroModeReal`, step 4 of 6: `bringZeroMode_genus_determined`

Split from `QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EmCouplingBringZeroModeReal.lean`.

Archimedean step: T1 bringZeroMode_genus_determined
-/

set_option autoImplicit false
namespace QOU.Archimedean

theorem bringZeroMode_genus_determined :
    bringZeroModeValue = firstBetti (4 : ℝ) / gaussBonnetArea 4 := by
  have h := bringZeroModeP_genus_determined (K := ℝ) Real.pi (isUnit_iff_ne_zero.mpr two_ne_zero)
  unfold bringZeroModeValueP gaussBonnetAreaP firstBettiP at h
  unfold bringZeroModeValue gaussBonnetArea firstBetti
  simp only [Ring.inverse_eq_inv', div_eq_mul_inv] at h ⊢
  exact h

end QOU.Archimedean
