/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# The electron-phase rule applied to every word

The rule under test: a particle is one state whose phase is an eigenvalue of its word under `B₃ → SL₂(ℤ)`, and its mass is `s · |r|`, where `r` is the
imaginary part of the phase. By `MuonUnitRule.phase_sq`, `r` and the trace `t` satisfy `4 r² = 4 − t²`.

* `trace_pos`, `trace_neg`: the words `σ₀ⁿ σ₁` and `σ₀ⁿ σ₁⁻¹` have traces `2 − n` and `2 + n`.
* `allowed_values`: over all words, `4 r²` is `0`, `3` or `4`. The rule knows three masses only.
* `no_phase`: a word whose trace exceeds `2` in absolute value has no such state.

No measured value enters.
-/

namespace QOU.MassTheory.ElectronPhaseTest

/-- The four entries `(a, b, c, d)` of a two by two integer array. -/
abbrev Entries := ℤ × ℤ × ℤ × ℤ

/-- Row by column product. -/
def mul (x y : Entries) : Entries :=
  (x.1 * y.1 + x.2.1 * y.2.2.1, x.1 * y.2.1 + x.2.1 * y.2.2.2,
    x.2.2.1 * y.1 + x.2.2.2 * y.2.2.1, x.2.2.1 * y.2.1 + x.2.2.2 * y.2.2.2)

/-- Trace. -/
def tr (x : Entries) : ℤ := x.1 + x.2.2.2

/-- Image of `σ₀`. -/
def s0 : Entries := (1, 1, 0, 1)

/-- Image of `σ₁`. -/
def s1 : Entries := (1, 0, -1, 1)

/-- Image of `σ₁⁻¹`. -/
def s1inv : Entries := (1, 0, 1, 1)

/-- Image of `σ₀ⁿ`. -/
def s0pow : ℕ → Entries
  | 0 => (1, 0, 0, 1)
  | n + 1 => mul (s0pow n) s0

theorem s1_mul_s1inv : mul s1 s1inv = (1, 0, 0, 1) := by decide

theorem s0pow_eq (n : ℕ) : s0pow n = (1, (n : ℤ), 0, 1) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [s0pow, ih, mul, s0, add_comm]

/-- The word `σ₀ⁿ σ₁` has trace `2 − n`. -/
theorem trace_pos (n : ℕ) : tr (mul (s0pow n) s1) = 2 - n := by
  simp only [s0pow_eq, mul, s1, tr]
  ring

/-- The word `σ₀ⁿ σ₁⁻¹` has trace `2 + n`. -/
theorem trace_neg (n : ℕ) : tr (mul (s0pow n) s1inv) = 2 + n := by
  simp only [s0pow_eq, mul, s1inv, tr]
  ring

/-- The electron `σ₀σ₁σ₀` has trace zero. -/
theorem trace_electron : tr (mul (mul s0 s1) s0) = 0 := by decide

/-- Image of `σ₀⁻¹`. -/
def s0inv : Entries := (1, -1, 0, 1)

theorem s0_mul_s0inv : mul s0 s0inv = (1, 0, 0, 1) := by decide

/-- The mirror word `σ₀⁻¹σ₁⁻¹σ₀⁻¹` of the positron has trace zero. -/
theorem trace_positron : tr (mul (mul s0inv s1inv) s0inv) = 0 := by decide

/-- The second form of the tau word, `σ₀⁵σ₁σ₀`, has trace `−4`. -/
theorem trace_tau' : tr (mul (mul (s0pow 5) s1) s0) = -4 := by decide

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A word with `|t| > 2` has no state with a phase: its eigenvalues are real. -/
theorem no_phase {t : ℤ} (ht : 4 < t ^ 2) (r : R) : 4 * r ^ 2 ≠ 4 - (t : R) ^ 2 := by
  intro h
  have h1 : (4 : R) < (t : R) ^ 2 := by exact_mod_cast ht
  nlinarith [sq_nonneg r]

/-- The rule allows three masses only: `4 r²` is `0`, `3` or `4`. -/
theorem allowed_values {t : ℤ} {r : R} (h : 4 * r ^ 2 = 4 - (t : R) ^ 2) :
    4 * r ^ 2 = 0 ∨ 4 * r ^ 2 = 3 ∨ 4 * r ^ 2 = 4 := by
  have ht : t ^ 2 ≤ 4 := by
    by_contra hc
    exact no_phase (not_le.mp hc) r h
  have h1 : t ≤ 2 := by nlinarith
  have h2 : -2 ≤ t := by nlinarith
  rw [h]
  interval_cases t <;> norm_num

end QOU.MassTheory.ElectronPhaseTest
