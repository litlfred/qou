import Mathlib.Algebra.Squarefree.Basic
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Chern–Simons coefficients of torus knots

The irreducible `SL(2, ℂ)`-characters of the group of `T(p, q)` form `(p - 1)(q - 1)/2` components.
Each meets the abelian characters at points indexed by integers `k` divisible by neither `p` nor
`q`, and the Chern–Simons value there is `-k²/(pq) · π²` modulo `π²ℤ` (Dubois–Kashaev,
arXiv:math/0510607, Corollary 9). This file proves the arithmetic of the coefficient. The row
theorem is `b1_torus_knot_rows` in `QOU/Transcendental/Observations/B1TorusKnotRows.lean`.
-/

namespace QOU.AppendixSurreals.B1TorusKnotRowsTheorem

/-- The coefficient of `π²` in the Chern–Simons value of `T(p, q)` on the component of `k`, before
reduction modulo `ℤ`. -/
def csCoeff (p q k : ℕ) : ℚ := -((k : ℚ) ^ 2 / (p * q))

/-- The coefficient does not depend on the order: `T(p, q) = T(q, p)`. -/
theorem csCoeff_comm (p q k : ℕ) : csCoeff p q k = csCoeff q p k := by
  unfold csCoeff; rw [mul_comm (p : ℚ)]

/-- `k` and `pq - k`, the two lifts of one `PSL(2, ℂ)`-character, give the same value modulo `ℤ`. -/
theorem csCoeff_reflect {p q k : ℕ} (hp : p ≠ 0) (hq : q ≠ 0) (hk : k ≤ p * q) :
    csCoeff p q (p * q - k) = csCoeff p q k + ((2 * k - p * q : ℤ) : ℚ) := by
  have hp' : (p : ℚ) ≠ 0 := by exact_mod_cast hp
  have hq' : (q : ℚ) ≠ 0 := by exact_mod_cast hq
  unfold csCoeff
  push_cast [Nat.cast_sub hk]
  field_simp
  ring

/-- An integral coefficient forces `pq ∣ k²`. -/
theorem dvd_sq_of_csCoeff_eq_int {p q k : ℕ} (hp : p ≠ 0) (hq : q ≠ 0) {l : ℤ}
    (h : csCoeff p q k = l) : p * q ∣ k ^ 2 := by
  have hpq : ((p : ℚ) * q) ≠ 0 := by exact_mod_cast mul_ne_zero hp hq
  have h' : ((k : ℚ) ^ 2) = p * q * (-l : ℤ) := by
    unfold csCoeff at h
    field_simp at h
    push_cast
    linear_combination -h
  have : ((p * q : ℕ) : ℤ) ∣ ((k ^ 2 : ℕ) : ℤ) := ⟨-l, by exact_mod_cast h'⟩
  exact_mod_cast this

/-- Every torus knot has a non-zero Chern–Simons value: the component of `k = 1`. -/
theorem csCoeff_one_ne_int {p q : ℕ} (hp : 2 ≤ p) (hq : 2 ≤ q) (l : ℤ) : csCoeff p q 1 ≠ l := by
  intro h
  have := Nat.le_of_dvd (by norm_num) (dvd_sq_of_csCoeff_eq_int (by omega) (by omega) h)
  nlinarith

/-- If `p` is squarefree then every component has a non-zero value. This covers the six knots of the
table, where `p` is `2` or `3`. -/
theorem csCoeff_ne_int_of_squarefree {p q k : ℕ} (hp : Squarefree p) (hq : q ≠ 0) (hk : ¬ p ∣ k)
    (l : ℤ) : csCoeff p q k ≠ l := fun h =>
  hk ((hp.dvd_pow_iff_dvd two_ne_zero).mp
    ((dvd_mul_right p q).trans (dvd_sq_of_csCoeff_eq_int hp.ne_zero hq h)))

/-- Some hypothesis is needed: on the component `k = 6` of `T(4, 9)` the coefficient is `-1`. -/
theorem csCoeff_4_9_6 : csCoeff 4 9 6 = -1 := by norm_num [csCoeff]

end QOU.AppendixSurreals.B1TorusKnotRowsTheorem
