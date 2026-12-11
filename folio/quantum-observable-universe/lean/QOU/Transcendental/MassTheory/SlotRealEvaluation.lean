import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.SlotCoeffBounds
import QOU.Core.CutLimit
import QOU.Core.SlotRatioBounds

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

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

Archimedean step: T2 summable_slot (the marker formerly named `QOU.Transcendental.SlotRealEvaluation.summable_slot`, now in the chain)

Archimedean (`ℝ`, `tsum`); lives under `QOU/Transcendental/`.

The other archimedean statements of this file are one per module in the `SlotRealEvaluation/` chain; import `QOU.Transcendental.MassTheory.SlotRealEvaluation.SlotEConvergesTo` for all of them.
-/

set_option autoImplicit false
namespace QOU.Transcendental.SlotRealEvaluation
open Finset Filter QOU.Core.QPochhammerHornSplit QOU.Core.CutLimit

/-- `E(x) = Σ_n e_n xⁿ`. -/
noncomputable def slotE (p x : ℝ) : ℝ := ∑' n, slotCoeff p n * x ^ n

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

end QOU.Transcendental.SlotRealEvaluation
