import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# The energies of the paper on two nucleons

The rotational term of the `q`-energy is `[j][j+1]` times the quantum Planck constant. Write `d = [2]`,
and `x = [1/2][3/2]` for one nucleon of label one half. Two nucleons have total label 0, with value 0, or
total label 1, with value `[1][2] = d`.

* `one_nucleon`: `(d + 2) x = d + 1`.
* `label_zero_pays`, `label_one_costs`: two nucleons of total label 0 lie below two single ones, and of
  total label 1 above, for every `d ≥ 2`.
* `pair_cost`: the energy of a pair is `k - e`, with `e` the bond and `(d + 2) k = d² - 2`.
* `total_label_is_not_additive`: an energy that depends on the total label only is not the sum of the two
  energies for nucleons that are apart.
* `highest_label_costs`: with the highest label of `n` strands, joining always costs (at `q = 1`).
* `neutral_letters_cost`: for words with one sign at each place, where the crossing energy is a count, as
  many positive as negative letters never lower it. Words with both signs at one place are not covered.
* `clasps_have_no_floor`: clasps of negative letters lower it without limit.
-/

namespace QOU.Nuclear.EnergyPerBond

section Ring

variable {K : Type*} [CommRing K]

/-- `[1/2] = a` and `[3/2] = b`, with `s² = q` and `s r = 1`. -/
theorem one_nucleon {s r a b d x : K} (hsr : s * r = 1) (ha : a * (s + r) = 1)
    (hb : b * (s + r) = s ^ 2 + 1 + r ^ 2) (hd : d = s ^ 2 + r ^ 2) (hx : x = a * b) :
    (d + 2) * x = d + 1 := by
  have h : (s + r) ^ 2 = d + 2 := by rw [hd]; linear_combination 2 * hsr
  calc (d + 2) * x = (a * (s + r)) * (b * (s + r)) := by rw [← h, hx]; ring
    _ = d + 1 := by rw [ha, hb, hd]; ring

/-- The energy of a pair against two single nucleons is `k - e`: it is `-2x` where the bond `e` is `d`, and
`d - 2x` where the bond is zero. The constant is `k = d - 2x`, with `(d + 2) k = d² - 2`. -/
theorem pair_cost {d x k : K} (hx : (d + 2) * x = d + 1) (hk : k = d - 2 * x) :
    (d + 2) * k = d ^ 2 - 2 ∧ k - d = 0 - 2 * x ∧ k - 0 = d - 2 * x := by
  refine ⟨?_, ?_, ?_⟩
  · rw [hk]; linear_combination (-2 : K) * hx
  · rw [hk]; ring
  · rw [hk]; ring

/-- The label `n/2` of `n` strands: four times `j (j + 1)` is `n (n + 2)`. Joining adds `2 n m`. -/
theorem highest_label_costs (n m : K) :
    (n + m) * (n + m + 2) = n * (n + 2) + m * (m + 2) + 2 * (n * m) := by ring

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Two nucleons of total label 0 lie below two single ones. -/
theorem label_zero_pays {d x : K} (hd : 2 ≤ d) (hx : (d + 2) * x = d + 1) : 0 < 2 * x := by
  by_contra h
  have hx0 : x ≤ 0 := by linarith
  have : (d + 2) * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hx0
  linarith

/-- Two nucleons of total label 1 lie above two single ones. -/
theorem label_one_costs {d x : K} (hd : 2 ≤ d) (hx : (d + 2) * x = d + 1) : 2 * x < d := by
  by_contra h
  have h1 : (d + 2) * d ≤ (d + 2) * (2 * x) :=
    mul_le_mul_of_nonneg_left (not_lt.mp h) (by linarith)
  nlinarith

/-- If the energy of two nucleons that are apart is the sum of the two, it is not a function of the total
label with value 0 at label 0. -/
theorem total_label_is_not_additive {d x : K} (hd : 2 ≤ d) (hx : (d + 2) * x = d + 1) :
    (0 : K) ≠ x + x := by
  have := label_zero_pays hd hx
  intro h; linarith

/-- The crossing energy `p q - m r` of a word with all letters of one sign at each place: adding `a`
positive and `a` negative letters never lowers it when `r ≤ q`. -/
theorem neutral_letters_cost {q r p m a : K} (h : r ≤ q) (ha : 0 ≤ a) :
    p * q - m * r ≤ (p + a) * q - (m + a) * r := by
  have := mul_nonneg ha (sub_nonneg.mpr h)
  linarith

/-- One more clasp of two negative letters always lowers the crossing energy by `2 r`. -/
theorem clasps_have_no_floor {q r p m : K} (hr : 0 < r) :
    p * q - (m + 2) * r < p * q - m * r := by linarith

end Ordered

end QOU.Nuclear.EnergyPerBond
