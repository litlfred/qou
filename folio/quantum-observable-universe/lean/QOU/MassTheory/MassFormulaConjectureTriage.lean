import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Sub.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# What two mass-formula tables do and do not say

* `regime_selector`: `rem:mass-formula-regime-switching` uses three evaluations of `B(Z, N)`, one for each
  regime. One may ask for a single evaluation that does not branch on `A`, whose dominant term changes at `A = 2 | 3` and `A = 4 | 5`. Any three
  evaluations have one: with the branch-free selectors `s₃ = min 1 (A - 2)` and
  `s₅ = min 1 (A - 4)` (truncated subtraction on ℕ), `(1 - s₃) B_I + (s₃ - s₅) B_II + s₅ B_III` is the
  piecewise formula for every `A ≥ 2`. So the existence claim is true for every choice of the three
  evaluations and says nothing about them.
* `bw_coefficient_ratios`: in `rem:q-integer-mass-formula` the volume `2[2][7]`, asymmetry `3[2][7]` and
  pairing `[3][7]` coefficients share the factor `[7]`, so `2·a_A = 3·a_V` and `2[2]·a_P = [3]·a_V` at
  every `q`. These are the only relations the table imposes; the numbers themselves were fitted
  (conjecture audit M2, 2026-11-28).
Commutative ring, no fractions, no measured value.
-/

namespace QOU.MassTheory.MassFormulaConjectureTriage

/-- The branch-free selector of `A ≥ k + 1`: `min 1 (A - k)`. -/
def sel (k A : ℕ) : ℕ := min 1 (A - k)

theorem sel_of_le {k A : ℕ} (h : A ≤ k) : sel k A = 0 := by
  simp [sel, Nat.sub_eq_zero_of_le h]

theorem sel_of_lt {k A : ℕ} (h : k < A) : sel k A = 1 := by
  unfold sel; omega

variable {R : Type*} [CommRing R]

/-- One formula, no branch on `A`, equal to the three evaluations in their regimes. -/
def uniform (BI BII BIII : R) (A : ℕ) : R :=
  (1 - (sel 2 A : R)) * BI + ((sel 2 A : R) - (sel 4 A : R)) * BII + (sel 4 A : R) * BIII

theorem regime_selector (BI BII BIII : R) (A : ℕ) (hA : 2 ≤ A) :
    (A = 2 → uniform BI BII BIII A = BI) ∧
    (3 ≤ A → A ≤ 4 → uniform BI BII BIII A = BII) ∧
    (5 ≤ A → uniform BI BII BIII A = BIII) := by
  refine ⟨fun h => ?_, fun h3 h4 => ?_, fun h5 => ?_⟩
  · subst h; simp [uniform, sel]
  · rw [uniform, sel_of_lt (by omega : 2 < A), sel_of_le h4]; push_cast; ring
  · rw [uniform, sel_of_lt (by omega : 2 < A), sel_of_lt (by omega : 4 < A)]; push_cast; ring

/-- The shared factor `[7]` in the fitted table: `2·a_A = 3·a_V` and `2[2]·a_P = [3]·a_V`. -/
theorem bw_coefficient_ratios (me n2 n3 n7 : R) :
    2 * (3 * n2 * n7 * me) = 3 * (2 * n2 * n7 * me) ∧
      2 * n2 * (n3 * n7 * me) = n3 * (2 * n2 * n7 * me) := by
  constructor <;> ring

end QOU.MassTheory.MassFormulaConjectureTriage
