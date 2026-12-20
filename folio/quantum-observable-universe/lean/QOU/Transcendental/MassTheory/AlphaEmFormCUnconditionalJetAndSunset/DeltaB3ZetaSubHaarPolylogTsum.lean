import Mathlib.Analysis.PSeries
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# `AlphaEmFormCUnconditionalJetAndSunset`, step 2 of 3: `deltaB3_eq_zeta3_tsum_sub_haar_polylog3_tsum`

Decomposes `deltaB3 q` for every `1 ≤ q` into the exact difference of two convergent infinite
mode sums: Zagier's classical (`q = 1`) flat-torus sunset series `∑' n, 1 / (n + 1)³` (`= ζ(3)`)
minus Proposition 3.9.3's two-sided Haar modular-weighted (`σ_q`) mode series
`∑' n, ((q²)⁻¹)^(n + 1) / (n + 1)³` (`= Li₃(q⁻²)`), vanishing at `q = 1` and strictly positive
for `1 < q`.

Archimedean step: T2 deltaB3_eq_zeta3_tsum_sub_haar_polylog3_tsum
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace AlphaEmFormCUnconditionalJetAndSunset

open Real
open QOU.Archimedean.AlphaEmFormCConditionalContent

/-- **Exact `(1 - σ_q)` KMS-Subtracted Infinite Sunset Decomposition (`FSC-4`, Step 2):**
For every `q : ℝ` with `1 ≤ q`:
1. The classical (`q = 1`) flat-torus sunset mode series `∑' n : ℕ, 1 / (n + 1)³` (`= ζ(3)`) is
   summable;
2. The `Prop. 3.9.3` two-sided Haar modular-weighted mode series
   `∑' n : ℕ, ((q²)⁻¹)^(n + 1) / (n + 1)³` (`= Li₃(q⁻²)`) is summable;
3. `deltaB3 q` equals the exact difference of those two `tsum`s;
4. `deltaB3 1 = 0` and `1 < q → 0 < deltaB3 q`. -/
theorem deltaB3_eq_zeta3_tsum_sub_haar_polylog3_tsum {q : ℝ} (hq : 1 ≤ q) :
    Summable (fun n : ℕ => (1 : ℝ) / ((n + 1 : ℕ) : ℝ) ^ 3) ∧
      Summable (fun n : ℕ => ((q ^ 2)⁻¹) ^ (n + 1) / ((n + 1 : ℕ) : ℝ) ^ 3) ∧
      deltaB3 q =
        (∑' n : ℕ, (1 : ℝ) / ((n + 1 : ℕ) : ℝ) ^ 3) -
          (∑' n : ℕ, ((q ^ 2)⁻¹) ^ (n + 1) / ((n + 1 : ℕ) : ℝ) ^ 3) ∧
      deltaB3 1 = 0 ∧
      (1 < q → 0 < deltaB3 q) := by
  have hzeta : Summable (fun n : ℕ => (1 : ℝ) / ((n + 1 : ℕ) : ℝ) ^ 3) :=
    (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num))
  have hhaar : Summable (fun n : ℕ => ((q ^ 2)⁻¹) ^ (n + 1) / ((n + 1 : ℕ) : ℝ) ^ 3) := by
    refine hzeta.of_nonneg_of_le (fun _ => by positivity) (fun n => ?_)
    have h1 : (q ^ 2)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (one_le_pow₀ hq)
    have h0 : 0 ≤ (q ^ 2)⁻¹ := by positivity
    have hpow : ((q ^ 2)⁻¹) ^ (n + 1) ≤ 1 := pow_le_one₀ h0 h1
    exact div_le_div_of_nonneg_right hpow (by positivity)
  have hsplit :
      deltaB3 q =
        (∑' n : ℕ, (1 : ℝ) / ((n + 1 : ℕ) : ℝ) ^ 3) -
          (∑' n : ℕ, ((q ^ 2)⁻¹) ^ (n + 1) / ((n + 1 : ℕ) : ℝ) ^ 3) := by
    unfold deltaB3
    rw [← hzeta.tsum_sub hhaar]
    congr 1
    funext n
    ring
  have hpos : 1 < q → 0 < deltaB3 q := by
    intro hq1
    have h0 : 0 < (1 - (q ^ 2)⁻¹ ^ (0 + 1)) / ((0 + 1 : ℕ) : ℝ) ^ 3 := by
      have hq2 : 1 < q ^ 2 := one_lt_pow₀ hq1 (by norm_num)
      have hinv : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq2
      norm_num
      linarith
    exact (deltaB3_summable hq1.le).tsum_pos (deltaB3_term_nonneg hq1.le) 0 h0
  exact ⟨hzeta, hhaar, hsplit, deltaB3_one, hpos⟩

end AlphaEmFormCUnconditionalJetAndSunset
end QOU.Archimedean
