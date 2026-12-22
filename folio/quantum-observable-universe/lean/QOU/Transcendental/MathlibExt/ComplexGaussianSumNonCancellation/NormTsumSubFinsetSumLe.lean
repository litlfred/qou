import QOU.Transcendental.MathlibExt.GaussianTailBound
import Mathlib.Analysis.SpecialFunctions.Gaussian.PoissonSummation

/-!
# `ComplexGaussianSumNonCancellation`, step 1 of 3: `norm_tsum_sub_finset_sum_le`

Split from `QOU.Transcendental.MathlibExt.ComplexGaussianSumNonCancellation` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_tsum_sub_finset_sum_le
-/

namespace MathlibExt
open Complex

/-- **Finite windows.**  If outside a finite set `s` the terms of a summable
`f` are dominated by a summable `g` with sum `B`, then the window sum is within `B`
of the full sum. -/
theorem norm_tsum_sub_finset_sum_le {f : ℤ → ℂ} (hf : Summable f) (s : Finset ℤ)
    {g : ℤ → ℝ} {B : ℝ} (hg : HasSum g B) (hg0 : ∀ n, 0 ≤ g n)
    (h : ∀ n, n ∉ s → ‖f n‖ ≤ g n) :
    ‖(∑' n, f n) - ∑ n ∈ s, f n‖ ≤ B := by
  have hF : HasSum (fun n => if n ∈ s then f n else 0) (∑ n ∈ s, f n) := by
    have hsum : (∑ n ∈ s, if n ∈ s then f n else 0) = ∑ n ∈ s, f n :=
      Finset.sum_congr rfl fun b hb => by simp [hb]
    rw [← hsum]
    exact hasSum_sum_of_ne_finset_zero fun b hb => by simp [hb]
  have hdiff := hf.hasSum.sub hF
  rw [hdiff.tsum_eq.symm]
  refine tsum_of_norm_bounded hg (fun n => ?_)
  by_cases hn : n ∈ s
  · simp [hn, hg0 n]
  · simp [hn, h n hn]
end MathlibExt
