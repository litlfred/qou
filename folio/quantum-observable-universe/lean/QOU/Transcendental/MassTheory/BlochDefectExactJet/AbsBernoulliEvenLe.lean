import QOU.Transcendental.MassTheory.BlochDefectExactJet.ZetaEvenLe

/-!
# `BlochDefectExactJet`, step 3 of 6: `abs_bernoulli_even_le`

Split from `QOU.Transcendental.MassTheory.BlochDefectExactJet` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochDefectExactJet.lean`.

Archimedean step: T3 abs_bernoulli_even_le
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace BlochDefectExactJet

open Real
open QOU.Core.BlochDefectJet
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)

/-- Euler: `|B_{2k}| = ζ(2k)·(2k)!/(2^{2k−1} π^{2k})`, bounded via `ζ(2k) ≤ π²/6`. -/
theorem abs_bernoulli_even_le (k : ℕ) (hk : k ≠ 0) :
    |(bernoulli (2 * k) : ℝ)| ≤
      π ^ 2 / 6 * (2 * k).factorial / (2 ^ (2 * k - 1) * π ^ (2 * k)) := by
  obtain ⟨hZ0, hZ⟩ := zeta_even_le k hk
  set Z := ∑' n : ℕ, 1 / (n : ℝ) ^ (2 * k) with hZdef
  have hE := (hasSum_zeta_nat hk).tsum_eq
  rw [← hZdef] at hE
  have hpi : 0 < π := pi_pos
  have hD : (0 : ℝ) < 2 ^ (2 * k - 1) * π ^ (2 * k) := by positivity
  have hF : (0 : ℝ) < (2 * k).factorial := by exact_mod_cast Nat.factorial_pos _
  have hA := congrArg abs hE
  rw [abs_of_nonneg hZ0, abs_div, abs_mul, abs_mul, abs_mul, abs_pow, abs_neg, abs_one,
    one_pow, one_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 ^ (2 * k - 1)),
    abs_of_pos (by positivity : (0 : ℝ) < π ^ (2 * k)), abs_of_pos hF] at hA
  have hEq : |(bernoulli (2 * k) : ℝ)| * (2 ^ (2 * k - 1) * π ^ (2 * k)) =
      Z * (2 * k).factorial := by
    rw [hA]; field_simp
  rw [le_div_iff₀ hD, hEq]
  have := mul_le_mul_of_nonneg_right hZ hF.le
  linarith

end BlochDefectExactJet
end QOU.Archimedean
