import QOU.Transcendental.MassTheory.DilogLimitError.PartialProduct
import QOU.Transcendental.MathlibExt.DilogReflection
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import QOU.Transcendental.MathlibExt.DilogReflection.TendstoLiTwoNhdsZero

/-!
# The infinite quantum dilogarithm, with a two-sided error

Part of the error bound for the `q → 1` limit of the quantum dilogarithm. The overview is in
`QOU/Transcendental/MassTheory/DilogLimitError.lean`.

Archimedean step: T3 `log_qPochhammer_infinite_bounds`
-/

set_option autoImplicit false

namespace QOU.Archimedean
open _root_.QPochhammer Filter Topology

/-- **The limit with its error, for the infinite product.** Let `0 ≤ x < 1`, `0 < q < 1`,
    `ℓ = -log q`. Then `ℓ log (1 / (x; q)_∞)` exceeds `Li₂(x) + (ℓ / 2) log (1 / (1 - x))` by at
    least `0` and at most `(ℓ² / 12) x / (1 - x)`. -/
theorem log_qPochhammer_infinite_bounds {q x : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (hx0 : 0 ≤ x)
    (hx1 : x < 1) :
    0 ≤ Real.log q * Real.log (∏' k : ℕ, (1 - x * q ^ k)) - LiTwo x
        - Real.log q / 2 * Real.log (1 - x) ∧
      Real.log q * Real.log (∏' k : ℕ, (1 - x * q ^ k)) - LiTwo x
        - Real.log q / 2 * Real.log (1 - x) ≤
        Real.log q ^ 2 / 12 * (x / (1 - x)) := by
  have hpos : ∀ k : ℕ, 0 < 1 - x * q ^ k := fun k =>
    sub_pos.2 ((mul_le_of_le_one_right hx0 (pow_le_one₀ hq0.le hq1.le)).trans_lt hx1)
  have hsum : Summable fun k : ℕ => Real.log (1 - x * q ^ k) := by
    have h := Real.summable_log_one_add_of_summable
      (((summable_geometric_of_lt_one hq0.le hq1).mul_left x).neg)
    simpa [sub_eq_add_neg] using h
  have hT : Tendsto (fun n => Real.log (partialProductLocal q x n)) atTop
      (𝓝 (-Real.log (∏' k : ℕ, (1 - x * q ^ k)))) := by
    rw [← Real.rexp_tsum_eq_tprod hpos hsum, Real.log_exp]
    refine (hsum.hasSum.tendsto_sum_nat.neg).congr fun n => ?_
    rw [partialProduct_log_eq q x n fun k _ => hpos k, Finset.sum_neg_distrib]
  have hy : Tendsto (fun n : ℕ => x * q ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hq0.le hq1).const_mul x
  have hLi := DilogReflection.tendsto_LiTwo_nhds_zero.comp hy
  have hone : Tendsto (fun n : ℕ => 1 - x * q ^ n) atTop (𝓝 1) := by simpa using hy.const_sub 1
  have hlog : Tendsto (fun n : ℕ => Real.log (1 - x * q ^ n)) atTop (𝓝 0) := by
    simpa using hone.log one_ne_zero
  have hdiv : Tendsto (fun n : ℕ => x * q ^ n / (1 - x * q ^ n)) atTop (𝓝 0) := by
    have h := hy.div hone one_ne_zero
    simp only [Pi.div_def] at h
    simpa using h
  have hM := ((hT.const_mul (-Real.log q)).sub (hLi.const_sub (LiTwo x))).sub
    ((hlog.neg.const_sub (-Real.log (1 - x))).const_mul (-Real.log q / 2))
  have hR := (hdiv.const_sub (x / (1 - x))).const_mul (Real.log q ^ 2 / 12)
  have hb := log_partialProduct_bounds hq0 hq1 hx0 hx1
  have h0 := ge_of_tendsto' hM fun n => (hb n).1
  have h1 := le_of_tendsto_of_tendsto' hM hR fun n => (hb n).2
  constructor <;> linarith

end QOU.Archimedean
