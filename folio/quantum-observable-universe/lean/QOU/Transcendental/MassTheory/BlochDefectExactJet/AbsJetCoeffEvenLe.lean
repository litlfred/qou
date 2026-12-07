import QOU.Transcendental.MassTheory.BlochDefectExactJet.AbsBernoulliEvenLe

/-!
# `BlochDefectExactJet`, step 4 of 6: `abs_jetCoeff_even_le`

Split from `QOU.Transcendental.MassTheory.BlochDefectExactJet` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochDefectExactJet.lean`.

Archimedean step: T3 abs_jetCoeff_even_le
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace BlochDefectExactJet

open Real
open QOU.Core.BlochDefectJet
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)

/-- **Coefficient bound.** `|e_{2m+4}| ≤ (π²/3)/((2m+2)(2m+3)(2m+4)·(2π)^{2m+2})`. -/
theorem abs_jetCoeff_even_le (m : ℕ) :
    |(jetCoeff (2 * m + 4) : ℝ)| ≤
      π ^ 2 / 3 / ((2 * m + 2) * (2 * m + 3) * (2 * m + 4) * (2 * π) ^ (2 * m + 2)) := by
  have hB := abs_bernoulli_even_le (m + 1) (by omega)
  rw [jetCoeff_even]
  have e : 2 * (m + 1) = 2 * m + 2 := by ring
  rw [e] at hB
  have e2 : 2 * m + 2 - 1 = 2 * m + 1 := by omega
  rw [e2] at hB
  push_cast
  have hpi : 0 < π := pi_pos
  have hf4 : ((2 * m + 4).factorial : ℝ) =
      (2 * m + 4) * (2 * m + 3) * (2 * m + 2).factorial := by
    rw [show 2 * m + 4 = (2 * m + 2) + 1 + 1 by ring, Nat.factorial_succ, Nat.factorial_succ]
    push_cast; ring
  have hF : (0 : ℝ) < (2 * m + 2).factorial := by exact_mod_cast Nat.factorial_pos _
  have hden : (0 : ℝ) < (2 * (m : ℝ) + 2) * ((2 * m + 4).factorial : ℝ) := by positivity
  rw [abs_div, abs_of_pos hden, hf4, div_le_iff₀ (by positivity)]
  calc |(bernoulli (2 * m + 2) : ℝ)|
      ≤ π ^ 2 / 6 * (2 * m + 2).factorial / (2 ^ (2 * m + 1) * π ^ (2 * m + 2)) := by
        exact_mod_cast hB
    _ = π ^ 2 / 3 / ((2 * m + 2) * (2 * m + 3) * (2 * m + 4) * (2 * π) ^ (2 * m + 2)) *
          ((2 * m + 2) * ((2 * m + 4) * (2 * m + 3) * (2 * m + 2).factorial)) := by
        rw [mul_pow]
        field_simp
        ring

end BlochDefectExactJet
end QOU.Archimedean
