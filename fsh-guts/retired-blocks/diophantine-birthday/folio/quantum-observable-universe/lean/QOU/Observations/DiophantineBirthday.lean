import Mathlib.Algebra.Algebra.Rat
import Mathlib.Data.Nat.Log
import Mathlib.Data.Real.Archimedean
import Mathlib.RingTheory.Algebraic.Basic
import Mathlib.Tactic.Linarith

/-!
# QOU.AppendixSurreals.DiophantineBirthday — conjecture carrier

**§3b-cond class axiomatisation** for content block
[`conj:diophantine-birthday`](../../../appendix-surreals-archimedean/diophantine-birthday.md):
*Algebraic vs transcendental numbers are separated by birthday trajectory*.

Primary conjecture carrier with **no instance** — the honest open state per
AGENTS.md §3b-tax.

## Discrete Binary Logarithm Scale & Exact Archimedean Equivalence

The logarithmic growth bound `O(log n)` for `1 ≤ n` is formulated here against the
discrete binary logarithm `Nat.log 2 n = ⌊log₂ n⌋` (`0` transcendental functions).
Because `2^{⌊log₂ n⌋} ≤ n < 2^{⌊log₂ n⌋ + 1}` for every `n ≥ 1`, bounding `trajectory α n`
by `C · ⌊log₂ n⌋ + C` (for some `C > 0`) is **logically equivalent** to bounding it by
`C' · Real.log n + C'` (for some `C' > 0`); that two-way equivalence
(`diophantineBirthday_iff_real`) is proved in
`QOU.Transcendental.Observations.DiophantineBirthdayReal`.
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals

/-- **Birthday-trajectory discrimination**: algebraic numbers have logarithmic
birthday trajectories (`O(⌊log₂ n⌋ + 1)`).

The unhedged half of
[`conj:diophantine-birthday`](../../../appendix-surreals-archimedean/diophantine-birthday.md).
An instance **is** the conjecture, for that trajectory. None is provided. -/
class DiophantineBirthday (trajectory : ℝ → ℕ → ℕ) : Prop where
  /-- **Part 1 — algebraic rigidity.** For algebraic `α` over `ℚ`, the trajectory is
      `O(log₂ n)`: `∃ C > 0, ∀ n ≥ 1, trajectory α n ≤ C · ⌊log₂ n⌋ + C`. -/
  algebraic_logarithmic :
    ∀ α : ℝ, IsAlgebraic ℚ α →
      ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 1 ≤ n →
        (trajectory α n : ℝ) ≤ C * (Nat.log 2 n : ℝ) + C

namespace DiophantineBirthday

variable {trajectory : ℝ → ℕ → ℕ}

/-- **A super-logarithmic trajectory forces transcendence** — derived from part 1 alone. -/
theorem transcendental_of_not_logarithmic [h : DiophantineBirthday trajectory]
    (α : ℝ)
    (hα : ∀ C : ℝ, 0 < C → ∃ n : ℕ, 1 ≤ n ∧
      C * (Nat.log 2 n : ℝ) + C < (trajectory α n : ℝ)) :
    Transcendental ℚ α := by
  intro halg
  obtain ⟨C, hCpos, hbound⟩ := h.algebraic_logarithmic α halg
  obtain ⟨n, hn, hlt⟩ := hα C hCpos
  exact absurd (hbound n hn) (not_le.mpr hlt)

/-- **Satisfiability witness** (not an instance): the identically-zero trajectory satisfies the class. -/
theorem nonempty_of_const_zero :
    DiophantineBirthday (fun _ _ => 0) :=
  ⟨fun _ _ => ⟨1, one_pos, fun n _ => by
    have hlog : (0 : ℝ) ≤ (Nat.log 2 n : ℝ) := Nat.cast_nonneg _
    simpa using by linarith⟩⟩

/-- **Quadratic trajectory refutation**: `0` is algebraic over `ℚ`, and `n²` outruns every
`C · ⌊log₂ n⌋ + C` because `⌊log₂ n⌋ < n` for every `n ≥ 1`. -/
theorem not_of_quadratic :
    ¬ DiophantineBirthday (fun _ n => n ^ 2) := by
  intro h
  obtain ⟨C, hCpos, hbound⟩ := h.algebraic_logarithmic 0 (isAlgebraic_zero (R := ℚ) (A := ℝ))
  obtain ⟨n, hn⟩ := exists_nat_gt (C + 2)
  have hn_pos_real : (0 : ℝ) < (n : ℝ) := by linarith
  have hn_ne : n ≠ 0 := by
    intro h0
    simp [h0] at hn_pos_real
  have hn1 : 1 ≤ n := Nat.one_le_iff_ne_zero.mpr hn_ne
  have hlog_nat : Nat.log 2 n < n := Nat.log_lt_self 2 hn_ne
  have hlog : (Nat.log 2 n : ℝ) < (n : ℝ) := Nat.cast_lt.mpr hlog_nat
  have hkey : C * (Nat.log 2 n : ℝ) + C < (n : ℝ) ^ 2 := by
    have h1 : C * (Nat.log 2 n : ℝ) ≤ C * (n : ℝ) :=
      mul_le_mul_of_nonneg_left hlog.le hCpos.le
    nlinarith [hCpos, hn]
  have hb := hbound n hn1
  simp only [Nat.cast_pow] at hb
  linarith

end DiophantineBirthday

end QOU.AppendixSurreals
