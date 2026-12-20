import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.RealStageEq
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.StageLeValue
import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `DigitTowerValue`, step 5 of 14: `liouville_of_not_eventuallyZero`

Split from `QOU.Transcendental.Bridges.Liouville.DigitTowerValue` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 liouville_of_not_eventuallyZero
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue
open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

/-- **Infinitely many digits: a Liouville number.** -/
theorem liouville_of_not_eventuallyZero {d : ℕ → Bool} (h : ¬ EventuallyZero d) :
    Liouville (liouvilleValue d) := by
  intro n
  set N := n + 1 with hNdef
  obtain ⟨a, ha⟩ := stage_mul_pow_int (B := (10 : ℤ)) (t := r) (by norm_num) d N
  -- a later nonzero digit
  have : ∃ M, N + 1 ≤ M ∧ d M = true := by
    by_contra hc
    push_neg at hc
    exact h ⟨N + 1, fun m hm => by simpa using hc m hm⟩
  obtain ⟨M, hM, hdM⟩ := this
  have hb : (1 : ℤ) < 10 ^ N.factorial := one_lt_pow₀ (by norm_num) (Nat.factorial_ne_zero _)
  refine ⟨a, 10 ^ N.factorial, hb, ?_⟩
  have hpos : (0 : ℚ) < 10 ^ N.factorial := by positivity
  have hq : (stage r d N : ℚ) = a / 10 ^ N.factorial := by
    have ha' : stage r d N * (10 : ℚ) ^ N.factorial = a := by simpa using ha
    rw [← ha']; field_simp
  have hqR : ((a : ℤ) : ℝ) / ((10 ^ N.factorial : ℤ) : ℝ) = ((stage r d N : ℚ) : ℝ) := by
    rw [hq]; push_cast; ring
  rw [hqR]
  have hrp : (0 : ℚ) < r := r_pos (b := (10 : ℚ)) (by norm_num) (by norm_num)
  have hr1 : r ≤ 1 := r_le_one (b := (10 : ℚ)) (by norm_num) (by norm_num)
  -- strict lower bound: the digit at M lifts the value above stage N
  have hgt : ((stage r d N : ℚ) : ℝ) < liouvilleValue d := by
    have h1 : stage r d N < stage r d M := by
      have hM' : stage r d (M - 1) + r ^ M.factorial = stage r d M := by
        obtain ⟨k, rfl⟩ : ∃ k, M = k + 1 := ⟨M - 1, by omega⟩
        rw [stage_succ, if_pos hdM]; simp
      have hmono := stage_mono hrp.le d (show N ≤ M - 1 by omega)
      have : 0 < r ^ M.factorial := pow_pos hrp _
      linarith
    exact lt_of_lt_of_le (by exact_mod_cast h1) (stage_le_value d M)
  refine ⟨ne_of_gt hgt, ?_⟩
  -- upper bound from the tail rate
  have htail := abs_sub_le_rate (liouvilleStep d) N
  rw [show (liouvilleStep d).rate N = 2 * r ^ (N + 1).factorial from rfl,
    realStage_eq] at htail
  have hkey : 2 * r ^ (N + 1).factorial < 1 / ((10 : ℚ) ^ N.factorial) ^ n := by
    have hexp : n * N.factorial + 1 ≤ (N + 1).factorial := exponent_gap (by omega)
    have h1 : r ^ (N + 1).factorial ≤ r ^ (n * N.factorial + 1) :=
      pow_le_pow_of_le_one hrp.le hr1 hexp
    have h2 : r ^ (n * N.factorial + 1) = 1 / ((10 : ℚ) ^ N.factorial) ^ n / 10 := by
      rw [pow_succ, pow_mul, ← pow_mul, mul_comm n N.factorial, pow_mul]
      simp only [r, one_div, inv_pow]
      ring
    have h3 : 0 < 1 / ((10 : ℚ) ^ N.factorial) ^ n := by positivity
    rw [h2] at h1
    linarith
  have hkeyR : ((2 * r ^ (N + 1).factorial : ℚ) : ℝ) <
      1 / (((10 ^ N.factorial : ℤ) : ℝ)) ^ n := by
    have := (Rat.cast_lt (K := ℝ)).2 hkey
    push_cast at this ⊢
    exact this
  calc |liouvilleValue d - ((stage r d N : ℚ) : ℝ)| ≤ ((2 * r ^ (N + 1).factorial : ℚ) : ℝ) :=
        htail
    _ < _ := hkeyR
end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
