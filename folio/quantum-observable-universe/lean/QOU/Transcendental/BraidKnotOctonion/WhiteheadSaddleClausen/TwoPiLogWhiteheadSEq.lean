import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.WhiteheadSSinPos

/-!
# `WhiteheadSaddleClausen`, step 13 of 28: `two_pi_log_whiteheadS_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 two_pi_log_whiteheadS_eq
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- **Regroup brick (BRICK 1).** `(2π/N)·log S_{n,k} = 4·S'(k+n) − 4·S'(k) − 2·S'(n)`
    (the log2-fold of `whiteheadS_log`, then `gridPrim_shift`). -/
theorem two_pi_log_whiteheadS_eq {N n k : ℕ} (hN : 2 ≤ N) (hkn : k + n ≤ N - 1) :
    (2 * π / N) * Real.log (QOU.Knot.WhiteheadVC.whiteheadS N n k)
      = 4 * gridPrim N (k + n) - 4 * gridPrim N k - 2 * gridPrim N n := by
  have hterm : ∀ a b : ℝ, 0 < Real.sin a → 0 < Real.sin b →
      Real.log 2 + 2 * Real.log (Real.sin a) - Real.log (Real.sin b)
        = 2 * Real.log (2 * Real.sin a) - Real.log (2 * Real.sin b) := by
    intro a b ha hb
    rw [Real.log_mul (by norm_num) (ne_of_gt ha),
        Real.log_mul (by norm_num) (ne_of_gt hb)]; ring
  rw [QOU.Knot.WhiteheadVC.whiteheadS_log hN hkn]
  have hrw : ∑ j ∈ Finset.Icc 1 n,
        (Real.log 2 + 2 * Real.log (Real.sin (((k : ℝ) + j) * π / N))
          - Real.log (Real.sin ((j : ℝ) * π / N)))
      = ∑ j ∈ Finset.Icc 1 n,
          (2 * Real.log (2 * Real.sin (((k : ℝ) + (j : ℝ)) * (π / N)))
            - Real.log (2 * Real.sin ((j : ℝ) * (π / N)))) := by
    refine Finset.sum_congr rfl (fun j hj => ?_)
    obtain ⟨hj1, hjn⟩ := Finset.mem_Icc.mp hj
    obtain ⟨hsa, hsb⟩ := whiteheadS_sin_pos hN hj1 hjn hkn
    rw [show ((k : ℝ) + (j : ℝ)) * π / N = ((k : ℝ) + (j : ℝ)) * (π / N) by rw [mul_div_assoc],
        show (j : ℝ) * π / N = (j : ℝ) * (π / N) by rw [mul_div_assoc]]
    exact hterm _ _ hsa hsb
  rw [hrw, Finset.sum_sub_distrib, ← Finset.mul_sum]
  have hA : (π / N) * ∑ j ∈ Finset.Icc 1 n,
        Real.log (2 * Real.sin (((k : ℝ) + (j : ℝ)) * (π / N)))
      = gridPrim N (k + n) - gridPrim N k := gridPrim_shift
  have hB : (π / N) * ∑ j ∈ Finset.Icc 1 n,
        Real.log (2 * Real.sin ((j : ℝ) * (π / N))) = gridPrim N n := rfl
  have key : (2 * π / N) * (2 * (∑ j ∈ Finset.Icc 1 n,
          Real.log (2 * Real.sin (((k : ℝ) + (j : ℝ)) * (π / N))))
        - ∑ j ∈ Finset.Icc 1 n, Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
      = 4 * ((π / N) * ∑ j ∈ Finset.Icc 1 n,
            Real.log (2 * Real.sin (((k : ℝ) + (j : ℝ)) * (π / N))))
        - 2 * ((π / N) * ∑ j ∈ Finset.Icc 1 n,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N)))) := by ring
  rw [key, hA, hB]; ring

end QOU.Knot.WhiteheadSaddle
