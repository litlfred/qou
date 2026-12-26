import Mathlib.Tactic.Common

/-!
# Mass formula regime switching

The unified knot mass formula (thm:knot-mass-formula-unified) sums
six structural terms, but naïve summation double-counts because
the paper's BW coefficients and Schur-Weyl descended trace compute
overlapping partition-sum content.  The correct formula is regime-
switched:

  B(Z, N) =
    SW+Frob if A ≤ 2,
    BW+χ    if 3 ≤ A ≤ 4,
    BW+shell if A ≥ 5.

Ref: [leitner2026] Chapter 6, §Nuclear Binding and Beta Stability
LaTeX label: `conj:mass-formula-regime-switching`
-/

namespace QOU.BraidKnot

/-- **Regime-switching mass formula.**

    The binding prescription depends on the mass number `A = Z + N`:

      B(Z, N) = SW Z N   if A ≤ 2      (Schur–Weyl + Frobenius pipeline)
              = BW Z N   if 3 ≤ A ≤ 4  (BW + chirality)
              = Sh Z N   if A ≥ 5      (BW + shell correction).

    The three prescriptions are arguments: this file fixes the switch, not
    their values. Regime switching is required because SW and BW compute
    overlapping content (the same Wedderburn partition sum at the Hecke
    algebra level), so adding them double-counts.

    Ref: [leitner2026] `rem:deuteron-first-principles`,
    `rem:np-discrepancy-resolution`. -/
def regimeSwitchedBinding {R : Type*} (SW BW Sh : ℕ → ℕ → R) (Z N : ℕ) : R :=
  if Z + N ≤ 2 then SW Z N
  else if Z + N ≤ 4 then BW Z N
  else Sh Z N

variable {R : Type*} (SW BW Sh : ℕ → ℕ → R) {Z N : ℕ}

/-- For `A ≤ 2` (the deuteron) the switch selects SW+Frob. -/
theorem regimeSwitchedBinding_of_le_two (h : Z + N ≤ 2) :
    regimeSwitchedBinding SW BW Sh Z N = SW Z N :=
  if_pos h

/-- For `3 ≤ A ≤ 4` (tritium, helium) the switch selects BW+χ. -/
theorem regimeSwitchedBinding_of_three_four (h₃ : 3 ≤ Z + N) (h₄ : Z + N ≤ 4) :
    regimeSwitchedBinding SW BW Sh Z N = BW Z N := by
  unfold regimeSwitchedBinding
  rw [if_neg (by omega), if_pos h₄]

/-- For `A ≥ 5` (lithium and beyond) the switch selects BW+shell. -/
theorem regimeSwitchedBinding_of_five_le (h : 5 ≤ Z + N) :
    regimeSwitchedBinding SW BW Sh Z N = Sh Z N := by
  unfold regimeSwitchedBinding
  rw [if_neg (by omega), if_neg (by omega)]

end QOU.BraidKnot
