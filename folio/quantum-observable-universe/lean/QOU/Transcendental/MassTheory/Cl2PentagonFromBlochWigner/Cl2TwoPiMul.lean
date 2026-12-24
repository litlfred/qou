import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner.CLiTwoExpIm

/-!
# `Cl2PentagonFromBlochWigner`, step 2 of 3: `Cl_2_two_pi_mul`

Split from `QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Cl2PentagonFromBlochWigner.lean`.

Archimedean step: T1 Cl_2_two_pi_mul
-/

namespace QOU.Archimedean.Cl2PentagonFromBlochWigner

open Complex QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof

/-- `Cl₂` vanishes at every multiple of `2π`. -/
theorem Cl_2_two_pi_mul (n : ℤ) : Cl_2 (2 * Real.pi * n) = 0 := by
  unfold Cl_2
  have h : ∀ k : ℕ, Real.sin (((k : ℝ) + 1) * (2 * Real.pi * n)) / ((k : ℝ) + 1) ^ 2 = 0 := by
    intro k
    have hc : ((k : ℝ) + 1) * (2 * Real.pi * n) = (((2 * (k + 1) * n : ℤ)) : ℝ) * Real.pi := by
      push_cast; ring
    rw [hc, Real.sin_int_mul_pi, zero_div]
  simp only [h, tsum_zero]

end QOU.Archimedean.Cl2PentagonFromBlochWigner
