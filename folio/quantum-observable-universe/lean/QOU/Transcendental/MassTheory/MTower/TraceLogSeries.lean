/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The trace-log of a geometric spectrum as a power series

For an operator with eigenvalues `t rᵐ` (`m ≥ 0`, `0 < t`, `0 < r < 1`), the logarithmic
trace `Σₘ ln(1 + x t rᵐ)` equals, for `|x| t < 1`, the power series whose `n`-th coefficient is
`(−1)ⁿ⁺¹/n` times the power sum `Σₘ (t rᵐ)ⁿ = tⁿ / (1 − rⁿ)`. The logarithm series and the sum
over eigenvalues are exchanged by absolute convergence. For the `K`-weights `q^{λ−2m}` of the
Verma module `M(λ)` take `t = q^λ`, `r = q⁻²`; the radius is `q^{−λ}`.

No `sorry`, no axiom, no empirical input.

Archimedean step: T2 `hasSum_traceLog`

-- Ref: [manuscript] prop:mtower-radial-trace-log, item 4 (bean qou-mu73)
-/

set_option autoImplicit false

namespace QOU.MTowerF10

open Filter Topology

/-- **Log-series exchange.** The trace-log of the spectrum `t rᵐ` is the sum of its power series
on `|x| t < 1`, and that series is its Taylor series at `0`. -/
theorem hasSum_traceLog {t r : ℝ} (ht : 0 < t) (hr0 : 0 < r) (hr1 : r < 1) :
    (∀ x : ℝ, |x| * t < 1 →
      Summable (fun m : ℕ => Real.log (1 + x * (t * r ^ m))) ∧
      HasSum (fun k : ℕ => (-1) ^ k / (k + 1) * (t ^ (k + 1) * (1 - r ^ (k + 1))⁻¹) * x ^ (k + 1))
        (∑' m : ℕ, Real.log (1 + x * (t * r ^ m)))) ∧
    HasFPowerSeriesAt (fun x : ℝ => ∑' m : ℕ, Real.log (1 + x * (t * r ^ m)))
      (FormalMultilinearSeries.ofScalars ℝ fun n : ℕ =>
        (-1) ^ (n + 1) / n * (t ^ n * (1 - r ^ n)⁻¹)) 0 := by
  have main : ∀ x : ℝ, |x| * t < 1 →
      Summable (fun m : ℕ => Real.log (1 + x * (t * r ^ m))) ∧
      HasSum (fun k : ℕ => (-1) ^ k / (k + 1) * (t ^ (k + 1) * (1 - r ^ (k + 1))⁻¹) * x ^ (k + 1))
        (∑' m : ℕ, Real.log (1 + x * (t * r ^ m))) := by
    intro x hx
    have ha0 : 0 ≤ |x| * t := by positivity
    have hrm : ∀ m : ℕ, r ^ m ≤ 1 := fun m => pow_le_one₀ hr0.le hr1.le
    let f : ℕ × ℕ → ℝ := fun p => (-1) ^ p.2 / (p.2 + 1) * (x * (t * r ^ p.1)) ^ (p.2 + 1)
    have hf : Summable f := by
      have hg : Summable fun p : ℕ × ℕ => r ^ p.1 * (|x| * t) ^ p.2 :=
        (summable_geometric_of_lt_one hr0.le hr1).mul_of_nonneg
          (summable_geometric_of_lt_one ha0 hx) (fun _ => by positivity) fun _ => by positivity
      refine Summable.of_norm_bounded hg fun p => ?_
      obtain ⟨m, k⟩ := p
      have e : ‖f (m, k)‖ = (1 / ((k : ℝ) + 1)) * ((|x| * t) ^ (k + 1) * (r ^ m) ^ (k + 1)) := by
        simp only [f, norm_mul, norm_div, norm_pow, norm_neg, norm_one, one_pow, Real.norm_eq_abs]
        rw [abs_of_pos ht, abs_of_pos hr0, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (k : ℝ) + 1),
          ← mul_pow, mul_assoc]
      rw [e]
      have h1 : 1 / ((k : ℝ) + 1) ≤ 1 := by
        rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
      have h2 : (r ^ m) ^ (k + 1) ≤ r ^ m :=
        pow_le_of_le_one (by positivity) (hrm m) (Nat.succ_ne_zero k)
      have h3 : (|x| * t) ^ (k + 1) ≤ (|x| * t) ^ k := pow_le_pow_of_le_one ha0 hx.le (Nat.le_succ k)
      calc _ ≤ 1 * ((|x| * t) ^ k * r ^ m) := by gcongr
        _ = _ := by ring
    have hrow : ∀ m : ℕ, HasSum (fun k => f (m, k)) (Real.log (1 + x * (t * r ^ m))) := by
      intro m
      have hy : |-(x * (t * r ^ m))| < 1 := by
        rw [abs_neg, abs_mul, abs_of_pos (by positivity : 0 < t * r ^ m), ← mul_assoc]
        exact (mul_le_of_le_one_right ha0 (hrm m)).trans_lt hx
      have h := (Real.hasSum_pow_div_log_of_abs_lt_one hy).neg
      rw [neg_neg, sub_neg_eq_add] at h
      refine h.congr_fun fun k => ?_
      simp only [f]
      rw [neg_pow (x * (t * r ^ m)), pow_succ (-1 : ℝ) k]
      ring
    have hcol : ∀ k : ℕ, HasSum (fun m => f (m, k))
        ((-1) ^ k / (k + 1) * (t ^ (k + 1) * (1 - r ^ (k + 1))⁻¹) * x ^ (k + 1)) := by
      intro k
      have h := (hasSum_geometric_of_lt_one (pow_nonneg hr0.le (k + 1))
        (pow_lt_one₀ hr0.le hr1 (Nat.succ_ne_zero k))).mul_left
          ((-1) ^ k / ((k : ℝ) + 1) * (x * t) ^ (k + 1))
      convert h using 1
      · funext m
        simp only [f]
        rw [← mul_assoc x, mul_pow (x * t), ← pow_mul, ← pow_mul, mul_comm m]
        ring
      · rw [mul_pow]; ring
    have hsum := hf.hasSum.prod_fiberwise hrow
    refine ⟨hsum.summable, ?_⟩
    rw [hsum.tsum_eq]
    exact ((Equiv.prodComm ℕ ℕ).hasSum_iff.2 hf.hasSum).prod_fiberwise hcol
  refine ⟨main, hasFPowerSeriesAt_iff.2 ?_⟩
  have hnhds : ∀ᶠ x : ℝ in 𝓝 0, |x| * t < 1 :=
    (continuous_abs.mul continuous_const).continuousAt.eventually_lt continuousAt_const (by simp)
  filter_upwards [hnhds] with x hx
  rw [zero_add]
  refine (hasSum_nat_add_iff' 1).1 ?_
  simp only [FormalMultilinearSeries.coeff_ofScalars, Finset.sum_range_one, Nat.cast_zero, div_zero,
    zero_mul, smul_zero, sub_zero]
  refine (main x hx).2.congr_fun fun k => ?_
  rw [smul_eq_mul, pow_succ (-1 : ℝ) (k + 1), pow_succ (-1 : ℝ) k]
  push_cast
  ring

end QOU.MTowerF10
