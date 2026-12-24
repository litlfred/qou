import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.FinsetSumGaussianLeTwo

/-!
# `WhiteheadOuterGaussianWindow`, step 5 of 17: `range_sum_gaussian_le_two`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T3 range_sum_gaussian_le_two
-/

namespace QOU.MathlibExt
open _root_.MathlibExt
open Real

theorem range_sum_gaussian_le_two {a c : ℝ} (ha : 0 < a)
    (hq : Real.exp (-(π ^ 2 / a)) ≤ 1 / 3) (M : ℕ) :
    ∑ n ∈ Finset.range M, Real.exp (-a * ((n : ℝ) - c) ^ 2) ≤ 2 * Real.sqrt (π / a) := by
  have h := finset_sum_gaussian_le_two (c := c) ha hq
    ((Finset.range M).map ⟨((↑) : ℕ → ℤ), Nat.cast_injective⟩)
  rw [Finset.sum_map] at h
  simpa using h

end QOU.MathlibExt
