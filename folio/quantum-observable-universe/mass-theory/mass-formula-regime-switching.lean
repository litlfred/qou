import Mathlib.Tactic

/-!
# Mass formula regime switching (symbolic dispatch)

`conj:mass-formula-regime-switching` conjectures a single `A`-uniform
evaluation of the binding energy `B(Z, N)` whose dominant term changes
character at the pair-graph regime boundaries `A = 2 | 3` and `4 | 5`
(`prop:pair-graph-regime-trichotomy`).  That conjecture is **not** stated
here.  This file states only the piecewise description: the dispatch on
`A = Z + N` among three evaluations, with the evaluations as free
functions `bSW`, `bBW`, `bShell` into an arbitrary type.  No measured
binding energy enters any statement (owner ruling 2026-12-11, "Symbolic +
remark (Recommended)").

The AME 2020 values that the previous file hard-coded as the three
evaluations (one per canonical isotope) and the per-isotope error table
are in `rem:mass-formula-regime-switching-measured-comparison`.  The old
file is kept byte-identical in the Recycle Bin at
`fsh-guts/retired-lean/measured-to-symbolic-2026-12-11/mass-theory/mass-formula-regime-switching.lean`
(fsh-guts commit 7726067ad).

Ref: [leitner2026] Chapter 6, §Nuclear Binding and Beta Stability
LaTeX label: `conj:mass-formula-regime-switching`
-/


namespace QOU.BraidKnot

variable {α : Type*}

/-- **Regime-switched binding** for three given evaluations:
    the Schur–Weyl + Frobenius evaluation `bSW` on regime I (`A ≤ 2`),
    the Bethe–Weizsäcker + chirality evaluation `bBW` on regime II
    (`3 ≤ A ≤ 4`) and the Bethe–Weizsäcker + shell evaluation `bShell` on
    regime III (`A ≥ 5`), where `A = Z + N`. -/
def regimeSwitchedBinding (bSW bBW bShell : ℕ → ℕ → α) (Z N : ℕ) : α :=
  if Z + N ≤ 2 then bSW Z N
  else if Z + N ≤ 4 then bBW Z N
  else bShell Z N

/-- Regime I: for `A ≤ 2` the dispatch returns the Schur–Weyl evaluation. -/
theorem regimeSwitchedBinding_regimeI (bSW bBW bShell : ℕ → ℕ → α)
    {Z N : ℕ} (h : Z + N ≤ 2) :
    regimeSwitchedBinding bSW bBW bShell Z N = bSW Z N := by
  simp [regimeSwitchedBinding, h]

/-- Regime II: for `3 ≤ A ≤ 4` the dispatch returns the
    Bethe–Weizsäcker + chirality evaluation. -/
theorem regimeSwitchedBinding_regimeII (bSW bBW bShell : ℕ → ℕ → α)
    {Z N : ℕ} (h3 : 3 ≤ Z + N) (h4 : Z + N ≤ 4) :
    regimeSwitchedBinding bSW bBW bShell Z N = bBW Z N := by
  have h2 : ¬ Z + N ≤ 2 := by omega
  simp [regimeSwitchedBinding, h2, h4]

/-- Regime III: for `A ≥ 5` the dispatch returns the
    Bethe–Weizsäcker + shell evaluation. -/
theorem regimeSwitchedBinding_regimeIII (bSW bBW bShell : ℕ → ℕ → α)
    {Z N : ℕ} (h5 : 5 ≤ Z + N) :
    regimeSwitchedBinding bSW bBW bShell Z N = bShell Z N := by
  have h2 : ¬ Z + N ≤ 2 := by omega
  have h4 : ¬ Z + N ≤ 4 := by omega
  simp [regimeSwitchedBinding, h2, h4]

/-- Deuteron (`A = 2`) uses the Schur–Weyl evaluation. -/
theorem deuteron_regime (bSW bBW bShell : ℕ → ℕ → α) :
    regimeSwitchedBinding bSW bBW bShell 1 1 = bSW 1 1 :=
  regimeSwitchedBinding_regimeI _ _ _ (by norm_num)

/-- Tritium (`A = 3`) uses the Bethe–Weizsäcker + chirality evaluation. -/
theorem tritium_regime (bSW bBW bShell : ℕ → ℕ → α) :
    regimeSwitchedBinding bSW bBW bShell 1 2 = bBW 1 2 :=
  regimeSwitchedBinding_regimeII _ _ _ (by norm_num) (by norm_num)

/-- Helium-4 (`A = 4`) uses the Bethe–Weizsäcker + chirality evaluation. -/
theorem helium4_regime (bSW bBW bShell : ℕ → ℕ → α) :
    regimeSwitchedBinding bSW bBW bShell 2 2 = bBW 2 2 :=
  regimeSwitchedBinding_regimeII _ _ _ (by norm_num) (by norm_num)

/-- Lithium-6 (`A = 6`) uses the Bethe–Weizsäcker + shell evaluation. -/
theorem lithium6_regime (bSW bBW bShell : ℕ → ℕ → α) :
    regimeSwitchedBinding bSW bBW bShell 3 3 = bShell 3 3 :=
  regimeSwitchedBinding_regimeIII _ _ _ (by norm_num)

/-- The dispatch boundaries are those of the pair-graph regimes: the
    integer `(A − 3)(A − 4)` (twice the pair-graph excess
    `binom A 2 − (3A − 6)` of `prop:pair-graph-regime-trichotomy`) is
    positive in regimes I and III and zero exactly in regime II. -/
theorem regime_boundaries_pair_graph (A : ℕ) :
    ((A : ℤ) - 3) * ((A : ℤ) - 4) = 0 ↔ (3 ≤ A ∧ A ≤ 4) := by
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h <;> omega
  · rintro ⟨h3, h4⟩
    interval_cases A <;> norm_num

end QOU.BraidKnot
