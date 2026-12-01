import QOU.Observations.DiophantineBirthday
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Equivalence of Discrete `Nat.log 2` and Archimedean `Real.log` Birthday-Trajectory Classes

Proves that `QOU.AppendixSurreals.DiophantineBirthday` (formulated with discrete `Nat.log 2 n`)
is logically equivalent (`↔`) to the `Real.log n` formulation `DiophantineBirthdayReal`, because
`Nat.log 2 n * Real.log 2 ≤ Real.log n ≤ (Nat.log 2 n + 1) * Real.log 2` for every `n ≥ 1`.
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals

/-- Archimedean `Real.log` formulation of `DiophantineBirthday`. -/
class DiophantineBirthdayReal (trajectory : ℝ → ℕ → ℕ) : Prop where
  algebraic_logarithmic :
    ∀ α : ℝ, IsAlgebraic ℚ α →
      ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 1 ≤ n →
        (trajectory α n : ℝ) ≤ C * Real.log n + C

/-- Two-sided comparison between `Nat.log 2 n` and `Real.log n` for `1 ≤ n`. -/
theorem natLog2_mul_log2_le_and_le (n : ℕ) (hn : 1 ≤ n) :
    (Nat.log 2 n : ℝ) * Real.log 2 ≤ Real.log n ∧
      Real.log n ≤ ((Nat.log 2 n : ℝ) + 1) * Real.log 2 := by
  have hn_ne : n ≠ 0 := Nat.one_le_iff_ne_zero.mp hn
  have hlow_nat : 2 ^ Nat.log 2 n ≤ n := Nat.pow_log_le_self 2 hn_ne
  have hhigh_nat : n ≤ 2 ^ (Nat.log 2 n + 1) :=
    le_of_lt (Nat.lt_pow_succ_log_self (by decide : 1 < 2) n)
  have hpow_pos : (0 : ℝ) < ((2 ^ Nat.log 2 n : ℕ) : ℝ) := by positivity
  have hn_pos : (0 : ℝ) < (n : ℝ) := by positivity
  have hlow_r : ((2 ^ Nat.log 2 n : ℕ) : ℝ) ≤ (n : ℝ) := Nat.cast_le.mpr hlow_nat
  have hhigh_r : (n : ℝ) ≤ ((2 ^ (Nat.log 2 n + 1) : ℕ) : ℝ) := Nat.cast_le.mpr hhigh_nat
  have h1 := Real.log_le_log hpow_pos hlow_r
  have h2 := Real.log_le_log hn_pos hhigh_r
  simp only [Nat.cast_pow, Nat.cast_ofNat, Real.log_pow, Nat.cast_add, Nat.cast_one] at h1 h2
  exact ⟨h1, h2⟩

/-- **Exact Logical Equivalence:** `DiophantineBirthday trajectory ↔ DiophantineBirthdayReal trajectory`. -/
theorem diophantineBirthday_iff_real (trajectory : ℝ → ℕ → ℕ) :
    DiophantineBirthday trajectory ↔ DiophantineBirthdayReal trajectory := by
  have hlog2_pos : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  have hlog2_ne : Real.log 2 ≠ 0 := ne_of_gt hlog2_pos
  constructor
  · intro h
    refine ⟨fun α halg => ?_⟩
    obtain ⟨C, hCpos, hbound⟩ := h.algebraic_logarithmic α halg
    refine ⟨C / Real.log 2 + C, by positivity, fun n hn => ?_⟩
    have hb := hbound n hn
    have hlow := (natLog2_mul_log2_le_and_le n hn).1
    have hdiv : (Nat.log 2 n : ℝ) ≤ Real.log n / Real.log 2 :=
      (le_div_iff₀ hlog2_pos).mpr hlow
    have hlog_nonneg : (0 : ℝ) ≤ Real.log n :=
      Real.log_nonneg (by exact_mod_cast hn)
    have h1 : C * (Nat.log 2 n : ℝ) ≤ (C / Real.log 2) * Real.log n :=
      calc C * (Nat.log 2 n : ℝ)
          ≤ C * (Real.log n / Real.log 2) := mul_le_mul_of_nonneg_left hdiv hCpos.le
        _ = (C / Real.log 2) * Real.log n := by ring
    have h2 : 0 ≤ C * Real.log n := mul_nonneg hCpos.le hlog_nonneg
    have h3 : 0 ≤ C / Real.log 2 := div_nonneg hCpos.le hlog2_pos.le
    linarith
  · intro h
    refine ⟨fun α halg => ?_⟩
    obtain ⟨C, hCpos, hbound⟩ := h.algebraic_logarithmic α halg
    refine ⟨C * Real.log 2 + C, by positivity, fun n hn => ?_⟩
    have hb := hbound n hn
    have hhigh := (natLog2_mul_log2_le_and_le n hn).2
    have h1 : C * Real.log n ≤ C * (((Nat.log 2 n : ℝ) + 1) * Real.log 2) :=
      mul_le_mul_of_nonneg_left hhigh hCpos.le
    have hnat_nonneg : (0 : ℝ) ≤ (Nat.log 2 n : ℝ) := Nat.cast_nonneg _
    have h2 : 0 ≤ C * (Nat.log 2 n : ℝ) := mul_nonneg hCpos.le hnat_nonneg
    linarith

end QOU.AppendixSurreals
