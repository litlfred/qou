/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Transcendental.MassTheory.SlotCoeffBounds
import QOU.Core.CutLimit

/-!
# Real evaluation of the slot series: convergence, positivity, certified remainder

PR 11444 (`docs/audits/2026-12-04-mtower-slot-divided-powers.md`) left one gap: "Real evaluation
(convergence at real `0 < p < 1`, `E(x) > 0` for `x > −q`) is not formalised". This file closes
the convergence part for every real `x` and positivity for `x ≥ 0`, from the ordered-field
certified tail `QOU.Core.QPochhammerHornSplit.slot_tail_le`:

* `slotRatio_le`: `r_n ≤ p^{2n+1}/(1 − p²)`, so `|x| r_n` eventually drops below one;
* `summable_slot`: `Σ e_n xⁿ` converges absolutely for every real `x`;
* `one_le_slotE`: `E(x) ≥ 1` for `x ≥ 0` (so `log E` is defined there);
* `slotE_sub_partial_le`: the remainder after `N` is at most `e_{N+1} x^{N+1}/(1 − ρ)`,
  `ρ = x r_{N+1} < 1`, for `x ≥ 0` — the production stopping rule, now about `E` itself.

Open: `E(x) > 0` on `−q < x < 0` (needs Euler's product at real `p`, a limit statement).

Archimedean step: T2 QOU.Transcendental.SlotRealEvaluation.summable_slot

Archimedean (`ℝ`, `tsum`); lives under `QOU/Transcendental/`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.SlotRealEvaluation

open Finset Filter QOU.Core.QPochhammerHornSplit QOU.Core.CutLimit

/-- `E(x) = Σ_n e_n xⁿ`. -/
noncomputable def slotE (p x : ℝ) : ℝ := ∑' n, slotCoeff p n * x ^ n

/-- `r_n ≤ p^{2n+1}/(1 − p²)`. -/
theorem slotRatio_le {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    slotRatio p n ≤ p ^ (2 * n + 1) / (1 - p ^ 2) := by
  unfold slotRatio
  have hpp : 0 < 1 - p ^ 2 := by nlinarith
  have hle : (p ^ 2) ^ (n + 1) ≤ p ^ 2 :=
    pow_le_of_le_one (sq_nonneg p) (by nlinarith) (Nat.succ_ne_zero n)
  apply div_le_div_of_nonneg_left (pow_nonneg hp0 _) hpp
  linarith

/-- For every `y ≥ 0` there is a level `N` with `y · r_{N+1} < 1`. -/
theorem exists_ratio_lt_one {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (y : ℝ) (hy : 0 ≤ y) :
    ∃ N : ℕ, y * slotRatio p (N + 1) < 1 := by
  have hpp : 0 < 1 - p ^ 2 := by nlinarith
  obtain ⟨n0, hn0⟩ := exists_pow_lt_of_lt_one (div_pos hpp (by linarith : (0 : ℝ) < y + 1)) hp1
  refine ⟨n0, ?_⟩
  have h1 := slotRatio_le hp0 hp1 (n0 + 1)
  have h2 : p ^ (2 * (n0 + 1) + 1) ≤ p ^ n0 :=
    pow_le_pow_of_le_one hp0 hp1.le (by omega)
  have h3 : slotRatio p (n0 + 1) < 1 / (y + 1) := by
    calc slotRatio p (n0 + 1) ≤ p ^ (2 * (n0 + 1) + 1) / (1 - p ^ 2) := h1
      _ ≤ p ^ n0 / (1 - p ^ 2) := div_le_div_of_nonneg_right h2 hpp.le
      _ < (1 - p ^ 2) / (y + 1) / (1 - p ^ 2) := div_lt_div_of_pos_right hn0 hpp
      _ = 1 / (y + 1) := by field_simp
  have hr0 := slotRatio_nonneg hp0 hp1 (n0 + 1)
  calc y * slotRatio p (n0 + 1) ≤ y * (1 / (y + 1)) := mul_le_mul_of_nonneg_left h3.le hy
    _ < 1 := by rw [mul_one_div, div_lt_one (by linarith)]; linarith

/-- Partial sums of `e_n yⁿ` (`y ≥ 0`) are bounded. -/
theorem sum_range_le {p y : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (hy : 0 ≤ y) (N : ℕ)
    (hρ : y * slotRatio p (N + 1) < 1) (n : ℕ) :
    ∑ i ∈ range n, slotCoeff p i * y ^ i ≤
      ∑ i ∈ range (N + 1), slotCoeff p i * y ^ i +
        slotCoeff p (N + 1) * y ^ (N + 1) / (1 - y * slotRatio p (N + 1)) := by
  have hnn : ∀ i, 0 ≤ slotCoeff p i * y ^ i := fun i =>
    mul_nonneg (slotCoeff_nonneg hp0 hp1 i) (pow_nonneg hy i)
  have htail := slot_tail_le hp0 hp1 hy N n hρ
  calc ∑ i ∈ range n, slotCoeff p i * y ^ i
      ≤ ∑ i ∈ range (N + 1 + n), slotCoeff p i * y ^ i :=
        sum_le_sum_of_subset_of_nonneg (range_mono (by omega : n ≤ N + 1 + n)) (fun i _ _ => hnn i)
    _ = ∑ i ∈ range (N + 1), slotCoeff p i * y ^ i +
          ∑ m ∈ range n, slotCoeff p (N + 1 + m) * y ^ (N + 1 + m) := by
        rw [sum_range_add]
    _ ≤ _ := by linarith

/-- **Convergence.** For `0 ≤ p < 1` the slot series `Σ e_n xⁿ` converges absolutely for every
real `x`. -/
theorem summable_slot {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (x : ℝ) :
    Summable (fun n => slotCoeff p n * x ^ n) := by
  obtain ⟨N, hN⟩ := exists_ratio_lt_one hp0 hp1 |x| (abs_nonneg x)
  have habs : Summable (fun n => slotCoeff p n * |x| ^ n) :=
    summable_of_sum_range_le
      (fun n => mul_nonneg (slotCoeff_nonneg hp0 hp1 n) (pow_nonneg (abs_nonneg x) n))
      (sum_range_le hp0 hp1 (abs_nonneg x) N hN)
  refine Summable.of_norm_bounded habs fun n => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_pow, abs_of_nonneg (slotCoeff_nonneg hp0 hp1 n)]

/-- **Positivity.** `E(x) ≥ 1` for `x ≥ 0`, so the slot logarithm `h log E(x)` is defined. -/
theorem one_le_slotE {p x : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (hx : 0 ≤ x) :
    1 ≤ slotE p x := by
  have hs := summable_slot hp0 hp1 x
  have h0 : slotCoeff p 0 * x ^ 0 = 1 := by
    unfold slotCoeff qPochSelf
    rw [prod_range_zero]
    norm_num
  rw [← h0]
  exact hs.le_tsum 0 fun n _ => mul_nonneg (slotCoeff_nonneg hp0 hp1 n) (pow_nonneg hx n)

/-- **Certified remainder.** For `x ≥ 0` and `ρ = x r_{N+1} < 1`,
`0 ≤ E(x) − Σ_{n≤N} e_n xⁿ ≤ e_{N+1} x^{N+1} / (1 − ρ)`. -/
theorem slotE_sub_partial_le {p x : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (hx : 0 ≤ x) (N : ℕ)
    (hρ : x * slotRatio p (N + 1) < 1) :
    0 ≤ slotE p x - ∑ n ∈ range (N + 1), slotCoeff p n * x ^ n ∧
      slotE p x - ∑ n ∈ range (N + 1), slotCoeff p n * x ^ n ≤
        slotCoeff p (N + 1) * x ^ (N + 1) / (1 - x * slotRatio p (N + 1)) := by
  have hs := summable_slot hp0 hp1 x
  have hsplit := hs.sum_add_tsum_nat_add (N + 1)
  have hnn : ∀ i, 0 ≤ slotCoeff p i * x ^ i := fun i =>
    mul_nonneg (slotCoeff_nonneg hp0 hp1 i) (pow_nonneg hx i)
  have hE : slotE p x = ∑' n, slotCoeff p n * x ^ n := rfl
  have heq : slotE p x - ∑ n ∈ range (N + 1), slotCoeff p n * x ^ n =
      ∑' m, slotCoeff p (m + (N + 1)) * x ^ (m + (N + 1)) := by
    rw [hE, ← hsplit]
    ring
  rw [heq]
  refine ⟨tsum_nonneg fun m => hnn _, ?_⟩
  refine Real.tsum_le_of_sum_range_le (fun m => hnn _) fun M => ?_
  have h := slot_tail_le hp0 hp1 hx N M hρ
  have e : ∑ m ∈ range M, slotCoeff p (m + (N + 1)) * x ^ (m + (N + 1)) =
      ∑ m ∈ range M, slotCoeff p (N + 1 + m) * x ^ (N + 1 + m) :=
    sum_congr rfl fun m _ => by rw [add_comm m (N + 1)]
  rw [e]
  exact h

/-- **`E(x)` as a located cut** (route (a) of the owner ruling 2026-11-30). The partial sums
converge to `slotE p x` in the sense of `QOU.Core.CutLimit.ConvergesTo`; the explicit rate is
`slotE_sub_partial_le`. -/
theorem slotE_convergesTo {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (x : ℝ) :
    ConvergesTo (fun N => ∑ n ∈ range N, slotCoeff p n * x ^ n) (slotE p x) := by
  have h : Tendsto (fun N => ∑ n ∈ range N, slotCoeff p n * x ^ n) atTop (nhds (slotE p x)) :=
    (summable_slot hp0 hp1 x).hasSum.tendsto_sum_nat
  apply convergesTo_of_tendstoEps
  intro ε hε
  have h1 := (tendsto_order.1 h).1 (slotE p x - ε) (by linarith)
  have h2 := (tendsto_order.1 h).2 (slotE p x + ε) (by linarith)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h1.and h2)
  exact ⟨N, fun n hn => abs_lt.mpr
    ⟨by linarith [(hN n hn).1], by linarith [(hN n hn).2]⟩⟩

end QOU.Transcendental.SlotRealEvaluation
