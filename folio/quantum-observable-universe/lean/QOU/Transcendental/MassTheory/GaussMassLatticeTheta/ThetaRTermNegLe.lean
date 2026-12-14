import QOU.Transcendental.MassTheory.GaussMassLatticeTheta.ThetaRTermNatLe

/-!
# `GaussMassLatticeTheta`, step 8 of 9: `thetaRTerm_neg_le`

Split from `QOU.Transcendental.MassTheory.GaussMassLatticeTheta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassLatticeTheta.lean`.

Archimedean step: T3 thetaRTerm_neg_le
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassLatticeTheta
open Real Complex

theorem thetaRTerm_neg_le (s : ℝ) (hs : 0 < s) (n : ℕ) :
    thetaRTerm s (-((n : ℤ) + 1)) ≤ Real.exp (-π * s) ^ n := by
  have hpi : 0 < π := pi_pos
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have h : (n : ℝ) ≤ (-((n : ℝ) + 1)) ^ 2 := by nlinarith
  rw [thetaRTerm, ← Real.exp_nat_mul]
  refine Real.exp_le_exp.mpr ?_
  push_cast
  nlinarith [mul_le_mul_of_nonneg_left h (mul_pos hpi hs).le]

end GaussMassLatticeTheta
end QOU.Archimedean
