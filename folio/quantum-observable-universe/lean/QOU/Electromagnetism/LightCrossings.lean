import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Fintype.Perm
import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Crossings of torus knots for a general datum, and what a line sees of a braid

Arithmetic and algebra only; no topology and no measured value. A torus knot on `p` strands with second
number `m` has `m (p - 1)` crossings and twice its genus is `(p - 1)(m - 1)`. With `p = k + 1`,
`m = r + 1` these are `(r + 1) k` and `k r`.

* `crossings_eq`: crossings are twice the genus plus `p - 1`.
* `degree_two_or_three`: if twice the genus is `2 + (N-2)! K` and a strand of degree `d ≤ N - 1` carries
  a torus knot of that genus as its braid index, then `d` is 2 or 3.
* `degrees_two_three_occur`: both occur, for every `N ≥ 5`.
* `only_two_three`: two strands of different degrees are 2 and 3.
* `line_sees_one_letter`: in a commutative group the two braid letters have one value.
* `four_signs`: the product of two differences is a signed sum over four pairs of mirror images.
* `no_charge_gives_q`, `no_electric_charge_gives_q`: no whole charge makes the line cross itself by `q`.
* `perm_five_orders`: no permutation of five letters has order 9, 15 or 18.
-/

namespace QOU.Electromagnetism.LightCrossings

theorem crossings_eq (k r : ℕ) : (r + 1) * k = k * r + k := by ring

theorem degree_two_or_three {N K d : ℕ} (h2 : 2 ≤ d) (hd : d ≤ N - 1)
    (h : d - 1 ∣ 2 + (N - 2).factorial * K) : d = 2 ∨ d = 3 := by
  have h1 : d - 1 ∣ (N - 2).factorial * K :=
    Dvd.dvd.mul_right (Nat.dvd_factorial (by omega) (by omega)) K
  have h3 : d - 1 ∣ 2 := (Nat.dvd_add_left h1).mp h
  have := Nat.le_of_dvd (by norm_num) h3
  omega

/-- On two strands the second number is `2 g + 1`, on three strands `g + 1`; both are allowed, and the
crossings are `2 g + 1` and `2 g + 2`. -/
theorem degrees_two_three_occur {N K g : ℕ} (hN : 5 ≤ N)
    (hg : 2 * g = 2 + (N - 2).factorial * K) :
    Nat.Coprime 2 (2 * g + 1) ∧ Nat.Coprime 3 (g + 1) ∧ 2 * (g + 1) = 2 * g + 2 := by
  have h3 : 3 ∣ (N - 2).factorial * K :=
    Dvd.dvd.mul_right (Nat.dvd_factorial (by norm_num) (by omega)) K
  refine ⟨?_, ?_, by ring⟩
  · exact (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (by omega)
  · exact (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr (by omega)

theorem only_two_three {N K d e : ℕ} (h2 : 2 ≤ d) (hde : d < e) (hN : d + e = N)
    (hd : d - 1 ∣ 2 + (N - 2).factorial * K) (he : e - 1 ∣ 2 + (N - 2).factorial * K) :
    d = 2 ∧ e = 3 := by
  have := degree_two_or_three h2 (by omega) hd
  have := degree_two_or_three (by omega) (by omega) he
  omega

section Line

theorem line_sees_one_letter {A : Type*} [CommGroup A] {x y : A} (h : x * y * x = y * x * y) :
    x = y := by
  have h' : x * y * x = x * y * y := by rw [h, mul_comm y x]
  exact mul_left_cancel h'

theorem four_signs {R : Type*} [CommRing R] (a a' b b' : R) :
    (a - a') * (b - b') = a * b + a' * b' - a * b' - a' * b := by ring

/-- With `q = μ^(30 m²)` a state of charge `n` crosses itself by `μ^(n²)`. This is never `q`. -/
theorem no_charge_gives_q {m n : ℕ} (hm : 0 < m) : n ^ 2 ≠ 30 * m ^ 2 := by
  induction m using Nat.strong_induction_on generalizing n with
  | _ m ih =>
    intro h
    have hn : 2 ∣ n := Nat.prime_two.dvd_of_dvd_pow (n := 2) (by rw [h]; exact ⟨15 * m ^ 2, by ring⟩)
    obtain ⟨a, rfl⟩ := hn
    have h1 : 2 * a ^ 2 = 15 * m ^ 2 := by nlinarith
    have hm2 : 2 ∣ m := by
      refine Nat.prime_two.dvd_of_dvd_pow (n := 2) ?_
      omega
    obtain ⟨b, rfl⟩ := hm2
    have h2 : a ^ 2 = 30 * b ^ 2 := by nlinarith
    exact ih b (by omega) (by omega) h2

/-- In thirds of the unit charge the exponent is `3/4 · (k/3)²`. This is never 1. -/
theorem no_electric_charge_gives_q (k : ℕ) : 3 * k ^ 2 ≠ 4 * 3 ^ 2 := by
  intro h
  have : k ^ 2 = 12 := by omega
  have : k ≤ 3 := by nlinarith
  interval_cases k <;> omega

end Line

theorem perm_five_orders : ∀ s : Equiv.Perm (Fin 5),
    (s ^ 18 = 1 → s ^ 6 = 1) ∧ (s ^ 15 = 1 → s ^ 3 = 1 ∨ s ^ 5 = 1) := by decide +kernel

end QOU.Electromagnetism.LightCrossings
