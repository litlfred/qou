import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.TsumGaussianLeTwo

/-!
# `WhiteheadOuterGaussianWindow`, step 4 of 17: `finset_sum_gaussian_le_two`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T3 finset_sum_gaussian_le_two
-/

namespace QOU.MathlibExt
open _root_.MathlibExt
open Real

theorem finset_sum_gaussian_le_two {a c : ℝ} (ha : 0 < a)
    (hq : Real.exp (-(π ^ 2 / a)) ≤ 1 / 3) (s : Finset ℤ) :
    ∑ n ∈ s, Real.exp (-a * ((n : ℝ) - c) ^ 2) ≤ 2 * Real.sqrt (π / a) :=
  le_trans ((summable_gaussian_shift a c ha).sum_le_tsum s
    (fun _ _ => (Real.exp_pos _).le)) (tsum_gaussian_le_two ha hq)

end QOU.MathlibExt
