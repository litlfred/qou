import QOU.Transcendental.MassTheory.BlochDefectExactJet.HasSumEven

/-!
# `BlochDefectExactJet`, step 2 of 6: `zeta_even_le`

Split from `QOU.Transcendental.MassTheory.BlochDefectExactJet` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochDefectExactJet.lean`.

Archimedean step: T2 zeta_even_le
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace BlochDefectExactJet

open Real
open QOU.Core.BlochDefectJet
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)

/-- `ζ(2k) ≤ ζ(2)` termwise: `Σ 1/n^{2k}` is bounded by `π²/6` and nonnegative. -/
theorem zeta_even_le (k : ℕ) (hk : k ≠ 0) :
    0 ≤ ∑' n : ℕ, 1 / (n : ℝ) ^ (2 * k) ∧ ∑' n : ℕ, 1 / (n : ℝ) ^ (2 * k) ≤ π ^ 2 / 6 := by
  have hs := (hasSum_zeta_nat hk).summable
  refine ⟨tsum_nonneg fun n => by positivity, ?_⟩
  rw [← hasSum_zeta_two.tsum_eq]
  refine Summable.tsum_le_tsum (fun n => ?_) hs hasSum_zeta_two.summable
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [hk]
  · have h1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have : (n : ℝ) ^ 2 ≤ (n : ℝ) ^ (2 * k) := pow_le_pow_right₀ h1 (by omega)
    exact one_div_le_one_div_of_le (by positivity) this

end BlochDefectExactJet
end QOU.Archimedean
