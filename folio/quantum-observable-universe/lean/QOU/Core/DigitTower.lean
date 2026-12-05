import QOU.Core.LawvereCut
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.BigOperators.Intervals

/-!
# QOU.Core.DigitTower — the Liouville digit tower over any commutative ring

Owner, 2026-12-04 (Carl): "some thing like if P=NP then some # is algebraic,
if != then transcendental"; "just formalize in lean over any comm ring R".

This file is the algebraic (finite-place) half of the open-problem
dichotomies. Everything here is over an arbitrary commutative ring `R` and an
arbitrary element `t : R`; the real place (`t = 1/10` realised in `ℝ`) is the
single archimedean step, in
`QOU/Transcendental/Bridges/Liouville/DigitTowerValue.lean`.

## Human-readable statements

* A *digit sequence* is `d : ℕ → Bool`. Its **digit tower** is
  `stage t d N = Σ_{n ≤ N, d n} t^{n!}` (`stage`). The stages agree modulo the
  ideals `(t^{(n+1)!})`, so they form an `AdicCut` (`tower`): the t-adic
  Liouville tower.
* `d` is *eventually zero* when `d n = false` for all large `n`
  (`EventuallyZero`). If `d` is eventually zero, the tower is eventually
  stationary (`stationary_of_eventuallyZero`); conversely, if no power of `t`
  is zero, a stationary tower has an eventually zero digit sequence
  (`eventuallyZero_of_stationary`).
* **Σ₂ statements.** For `R : ℕ → ℕ → Bool`, the *candidate search*
  `cand R` starts at `0` and moves from candidate `j` to `j + 1` at stage
  `n + 1` exactly when `R j m` fails for some `m ≤ n + 1`. Its change digits
  `sigmaTwoDigit R n = (cand R (n+1) ≠ cand R n)` are eventually zero **iff**
  `∃ j, ∀ m, R j m = true` (`sigmaTwo_iff_eventuallyZero`).
* **Π₁ statements.** For `P : ℕ → Bool`, the digit
  `piOneDigit P n = (P 0 ∧ … ∧ P n)` is eventually zero **iff** some `P m`
  fails, i.e. `∀ m, P m = true` iff the digits are *not* eventually zero
  (`piOne_iff_not_eventuallyZero`).

The construction is the folklore "Liouville encoding" of an arithmetical
statement (Σ₂ via a finite-injury candidate search). It moves the difficulty
of the statement into the digits; it does not remove it.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.DigitTower

open QOU.Core.LawvereCut

section Tower

variable {R : Type*} [CommRing R]

/-- Stage `N` of the digit tower: `Σ_{n ≤ N, d n} t^{n!}`. -/
def stage (t : R) (d : ℕ → Bool) (N : ℕ) : R :=
  ∑ n ∈ Finset.range (N + 1), if d n then t ^ n.factorial else 0

theorem stage_zero (t : R) (d : ℕ → Bool) :
    stage t d 0 = if d 0 then t ^ (0 : ℕ).factorial else 0 := by
  simp [stage]

theorem stage_succ (t : R) (d : ℕ → Bool) (N : ℕ) :
    stage t d (N + 1) = stage t d N + if d (N + 1) then t ^ (N + 1).factorial else 0 := by
  simp only [stage]
  rw [Finset.sum_range_succ]

/-- The `n`-th ideal of the tower, `(t^{(n+1)!})`. -/
def ideal (t : R) (n : ℕ) : Ideal R := Ideal.span {t ^ (n + 1).factorial}

theorem ideal_anti (t : R) : Antitone (ideal t) := by
  intro m n hmn
  simp only [ideal]
  rw [Ideal.span_singleton_le_span_singleton]
  exact pow_dvd_pow t (Nat.factorial_le (by omega))

/-- **The t-adic Liouville tower** of a digit sequence, as an adic cut over
any commutative ring. Locatedness at the finite places is free
(`AdicCut.stage_sub_mem`). -/
def tower (t : R) (d : ℕ → Bool) : AdicCut R where
  ideal := ideal t
  ideal_anti := ideal_anti t
  stage := stage t d
  compat n := by
    rw [stage_succ, add_sub_cancel_left]
    split_ifs
    · exact Ideal.subset_span (Set.mem_singleton _)
    · exact Ideal.zero_mem _

/-- The digit sequence is eventually zero. -/
def EventuallyZero (d : ℕ → Bool) : Prop := ∃ N, ∀ n, N ≤ n → d n = false

/-- A sequence is eventually stationary. -/
def Stationary {α : Type*} (s : ℕ → α) : Prop := ∃ N, ∀ n, N ≤ n → s n = s N

/-- Eventually zero digits give an eventually stationary tower, over any ring. -/
theorem stationary_of_eventuallyZero (t : R) {d : ℕ → Bool} (h : EventuallyZero d) :
    Stationary (stage t d) := by
  obtain ⟨N, hN⟩ := h
  refine ⟨N, fun n hn => ?_⟩
  induction n, hn using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    rw [stage_succ, hN (m + 1) (by omega), ih]
    simp

/-- If no power of `t` vanishes, a stationary tower has eventually zero
digits. -/
theorem eventuallyZero_of_stationary {t : R} (ht : ∀ k : ℕ, t ^ k ≠ 0) {d : ℕ → Bool}
    (h : Stationary (stage t d)) : EventuallyZero d := by
  obtain ⟨N, hN⟩ := h
  refine ⟨N + 1, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have h1 := hN (m + 1) (by omega)
  have h2 := hN m (by omega)
  rw [stage_succ, h2] at h1
  have h3 : (if d (m + 1) then t ^ (m + 1).factorial else 0) = 0 := by
    simpa using h1
  by_contra hd
  simp only [Bool.not_eq_false] at hd
  rw [if_pos hd] at h3
  exact ht _ h3

/-- **Over any ring with a non-nilpotent `t`**: the tower is stationary iff the
digits are eventually zero. -/
theorem stationary_iff_eventuallyZero {t : R} (ht : ∀ k : ℕ, t ^ k ≠ 0) (d : ℕ → Bool) :
    Stationary (stage t d) ↔ EventuallyZero d :=
  ⟨eventuallyZero_of_stationary ht, stationary_of_eventuallyZero t⟩

end Tower

section SigmaTwo

/-- The candidate search for a Σ₂ statement `∃ j, ∀ m, R j m`: keep the current
candidate while it passes every check `m ≤ n + 1`, otherwise move to the next
one. -/
def cand (R : ℕ → ℕ → Bool) : ℕ → ℕ
  | 0 => 0
  | n + 1 => if (List.range (n + 2)).all (R (cand R n)) then cand R n else cand R n + 1

/-- The change digit at stage `n`: the candidate moved between `n` and `n+1`. -/
def sigmaTwoDigit (R : ℕ → ℕ → Bool) (n : ℕ) : Bool := cand R (n + 1) != cand R n

theorem cand_succ_eq_or (R : ℕ → ℕ → Bool) (n : ℕ) :
    cand R (n + 1) = cand R n ∨ cand R (n + 1) = cand R n + 1 := by
  simp only [cand]
  split_ifs <;> simp

theorem cand_mono (R : ℕ → ℕ → Bool) : Monotone (cand R) := by
  refine monotone_nat_of_le_succ fun n => ?_
  rcases cand_succ_eq_or R n with h | h <;> omega

theorem sigmaTwoDigit_eq_true_iff (R : ℕ → ℕ → Bool) (n : ℕ) :
    sigmaTwoDigit R n = true ↔ cand R (n + 1) = cand R n + 1 := by
  simp only [sigmaTwoDigit, bne_iff_ne, ne_eq]
  rcases cand_succ_eq_or R n with h | h <;> omega

/-- A good candidate is never abandoned, so the search never passes it. -/
theorem cand_le_of_good {R : ℕ → ℕ → Bool} {j : ℕ} (hj : ∀ m, R j m = true) (n : ℕ) :
    cand R n ≤ j := by
  induction n with
  | zero => simp [cand]
  | succ n ih =>
    rcases Nat.lt_or_ge (cand R n) j with h | h
    · rcases cand_succ_eq_or R n with h' | h' <;> omega
    · have hc : cand R n = j := le_antisymm ih h
      have : cand R (n + 1) = cand R n := by
        simp only [cand]
        rw [if_pos]
        rw [List.all_eq_true]
        intro m _
        rw [hc]; exact hj m
      omega

/-- **Σ₂ ⇔ finitely many changes.** `∃ j, ∀ m, R j m` holds iff the change
digits of the candidate search are eventually zero. -/
theorem sigmaTwo_iff_eventuallyZero (R : ℕ → ℕ → Bool) :
    (∃ j, ∀ m, R j m = true) ↔ EventuallyZero (sigmaTwoDigit R) := by
  constructor
  · rintro ⟨j, hj⟩
    by_contra hne
    simp only [EventuallyZero, not_exists, not_forall, Bool.not_eq_false] at hne
    -- infinitely many changes push the candidate past every bound
    have grow : ∀ k, ∃ n, k ≤ cand R n := by
      intro k
      induction k with
      | zero => exact ⟨0, Nat.zero_le _⟩
      | succ k ih =>
        obtain ⟨n, hn⟩ := ih
        obtain ⟨n', hn', hd⟩ := hne n
        refine ⟨n' + 1, ?_⟩
        rw [(sigmaTwoDigit_eq_true_iff R n').1 hd]
        have := cand_mono R hn'
        omega
    obtain ⟨n, hn⟩ := grow (j + 1)
    have := cand_le_of_good hj n
    omega
  · rintro ⟨N, hN⟩
    have hconst : ∀ n, N ≤ n → cand R n = cand R N := by
      intro n hn
      induction n, hn using Nat.le_induction with
      | base => rfl
      | succ m hm ih =>
        have h := hN m hm
        have : cand R (m + 1) = cand R m := by
          rcases cand_succ_eq_or R m with h' | h'
          · exact h'
          · exact absurd ((sigmaTwoDigit_eq_true_iff R m).2 h') (by simp [h])
        omega
    refine ⟨cand R N, fun m => ?_⟩
    set n := max N m with hn
    have e1 := hconst (n + 1) (by omega)
    have e2 := hconst n (by omega)
    have hall : (List.range (n + 2)).all (R (cand R n)) = true := by
      by_contra hf
      have : cand R (n + 1) = cand R n + 1 := by
        simp only [cand]; rw [if_neg hf]
      omega
    rw [List.all_eq_true] at hall
    have := hall m (List.mem_range.2 (by omega))
    rwa [e2] at this

end SigmaTwo

section PiOne

/-- The Π₁ digit: all checks `P 0, …, P n` pass. -/
def piOneDigit (P : ℕ → Bool) (n : ℕ) : Bool := (List.range (n + 1)).all P

/-- **Π₁ ⇔ infinitely many digits.** `∀ m, P m` holds iff the Π₁ digits are
not eventually zero. -/
theorem piOne_iff_not_eventuallyZero (P : ℕ → Bool) :
    (∀ m, P m = true) ↔ ¬ EventuallyZero (piOneDigit P) := by
  constructor
  · rintro hP ⟨N, hN⟩
    have h := hN N le_rfl
    simp only [piOneDigit, List.all_eq_false] at h
    obtain ⟨m, -, hm⟩ := h
    exact hm (hP m)
  · intro h m
    by_contra hm
    apply h
    refine ⟨m, fun n hn => ?_⟩
    simp only [piOneDigit, List.all_eq_false]
    exact ⟨m, List.mem_range.2 (by omega), hm⟩

end PiOne

end QOU.Core.DigitTower
