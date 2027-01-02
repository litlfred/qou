import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exclusion alone concentrates the neutron-proton pair energy at `N = Z`

Bean `qou-f3mi`. `WignerRangeFromPairStrength` shows that a fixed strength for each orbital, counted once
for each shared orbital, never gives a Wigner term of bounded range. Here the pair is allowed to **move**.
A neutron-proton pair in orbital `i` goes to orbital `j` and back. To second order in the strength this
releases `w i j`, with `(ε j - ε i) w i j = g²`. Exclusion asks that orbital `i` is full of both kinds and
orbital `j` is empty of both. With protons in the orbitals below `z` and neutrons below `n`, `z ≤ n`, the
energy released is

  `gain w M z n = ∑ i < z, ∑ n ≤ j < M, w i j`.

* `gain_step`: the step of an isobar towards `N = Z`, term by term.
* `step_pos`, `step_mono`, `step_strict`: every step releases energy, and the steps grow towards `N = Z`,
  for **every** list of levels and one strength for all orbitals. So the energy has a cusp at `N = Z`.
* `weight_mono`: the weights that come from levels satisfy the hypothesis of `step_mono`.
* `uniform_element`: for a contact force and orbitals `φ`, `φ'` with `φ φ' = 1` at every place, such as
  waves on a finite group, the strength between any two pairs is the same.
* `isospin_step_ne`: the isospin energy of one braid word cannot be written as an energy for each shared
  orbital, unless `q = 1` or `q = -1`.

What is not derived: the strength `g`, the levels `ε`, and that second order is enough.
-/

set_option autoImplicit false

namespace QOU.Nuclear.PairBlockingWigner

open Finset

section Ring

variable {R : Type*} [CommRing R]

/-- Released when a pair moves from a shared full orbital `i < z` to an empty orbital `n ≤ j < M`. -/
def gain (w : ℕ → ℕ → R) (M z n : ℕ) : R := ∑ i ∈ range z, ∑ j ∈ Ico n M, w i j

/-- The step from `(z, n + 1)` to `(z + 1, n)`. -/
def stepGain (w : ℕ → ℕ → R) (M z n : ℕ) : R := ∑ j ∈ Ico n M, w z j + ∑ i ∈ range z, w i n

theorem gain_step (w : ℕ → ℕ → R) {M z n : ℕ} (h : n < M) :
    gain w M (z + 1) n = gain w M z (n + 1) + stepGain w M z n := by
  have e : ∑ i ∈ range z, ∑ j ∈ Ico n M, w i j
      = ∑ i ∈ range z, w i n + ∑ i ∈ range z, ∑ j ∈ Ico (n + 1) M, w i j := by
    rw [← sum_add_distrib]
    exact sum_congr rfl fun i _ => sum_eq_sum_Ico_succ_bot h _
  unfold gain stepGain
  rw [sum_range_succ, e]
  ring

/-- **A contact force has one strength for all pairs of waves.** -/
theorem uniform_element {ι G : Type*} [Fintype G] (φ φ' : ι → G → R) (h : ∀ i x, φ i x * φ' i x = 1)
    (g : R) (i j : ι) : ∑ x, g * (φ j x * φ' j x) * (φ i x * φ' i x) = Fintype.card G * g := by
  simp [h, Finset.sum_const, Finset.card_univ]

/-- The value `f(n)` of a word of isospin `n/2`: `q^(n+1) + q^(-n-1) - q - q⁻¹`, with `r = q⁻¹`. -/
def wordValue (q r : R) (n : ℕ) : R := q ^ (n + 1) + r ^ (n + 1) - (q + r)

/-- Two steps of the word's energy differ. With `|N - Z| = 2 k`, the step to `N = Z` from `k = 2` is
`f 4 - f 0`, and the step before it, from `k = 3` to `k = 1`, is `f 6 - f 2`. -/
theorem isospin_step_diff {q r : R} (h : q * r = 1) :
    (wordValue q r 6 - wordValue q r 2) - (wordValue q r 4 - wordValue q r 0)
      = (q - r) ^ 2 * (q + r) * (q ^ 4 + r ^ 4) := by
  unfold wordValue
  linear_combination (q^5 + q^4*r - q^3*r^2 + q^3 - q^2*r^3 - q^2*r + q*r^4 - q*r^2 - q + r^5 + r^3 - r) * h

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem step_pos {w : ℕ → ℕ → K} {M z n : ℕ} (hw : ∀ i j, i < j → 0 < w i j) (hz : z < n) (h : n < M) :
    0 < stepGain w M z n := by
  have h1 : 0 < ∑ j ∈ Ico n M, w z j :=
    sum_pos (fun j hj => hw _ _ (hz.trans_le (mem_Ico.mp hj).1)) ⟨n, mem_Ico.mpr ⟨le_rfl, h⟩⟩
  have h2 : 0 ≤ ∑ i ∈ range z, w i n :=
    sum_nonneg fun i hi => (hw _ _ ((mem_range.mp hi).trans hz)).le
  exact add_pos_of_pos_of_nonneg h1 h2

/-- **The steps grow towards `N = Z`,** by at least twice the weight of the closest new move. -/
theorem step_mono {w : ℕ → ℕ → K} {M z n : ℕ} (h1 : ∀ i j, i + 1 < j → w i j ≤ w (i + 1) j)
    (h2 : ∀ i j, i < j → w i (j + 1) ≤ w i j) (hz : z + 1 < n) (h : n < M) :
    stepGain w M z (n + 1) + (w (z + 1) n + w z n) ≤ stepGain w M (z + 1) n := by
  have a : ∑ j ∈ Ico (n + 1) M, w z j ≤ ∑ j ∈ Ico (n + 1) M, w (z + 1) j :=
    sum_le_sum fun j hj => h1 _ _ (hz.trans ((mem_Ico.mp hj).1))
  have b : ∑ i ∈ range z, w i (n + 1) ≤ ∑ i ∈ range z, w i n :=
    sum_le_sum fun i hi => h2 _ _ (by have := mem_range.mp hi; omega)
  unfold stepGain
  rw [sum_eq_sum_Ico_succ_bot h, sum_range_succ]
  linarith

theorem step_strict {w : ℕ → ℕ → K} {M z n : ℕ} (hw : ∀ i j, i < j → 0 < w i j)
    (h1 : ∀ i j, i + 1 < j → w i j ≤ w (i + 1) j) (h2 : ∀ i j, i < j → w i (j + 1) ≤ w i j)
    (hz : z + 1 < n) (h : n < M) : stepGain w M z (n + 1) < stepGain w M (z + 1) n := by
  have := step_mono h1 h2 hz h
  have p1 := hw _ _ hz
  have p2 := hw z n (by omega)
  linarith

/-- A smaller energy gap gives a larger weight. -/
theorem weight_mono {a a' x x' c : K} (hc : 0 ≤ c) (h0 : 0 < a') (h : a' ≤ a) (e : a * x = c)
    (e' : a' * x' = c) : x ≤ x' := by
  have hx : 0 ≤ x := nonneg_of_mul_nonneg_right (e ▸ hc) (h0.trans_le h)
  refine le_of_mul_le_mul_left ?_ h0
  rw [e', ← e]
  exact mul_le_mul_of_nonneg_right h hx

/-- **The word's isospin energy is not an energy for each shared orbital.** Such an energy gives the step
`4 v z`, which depends on the orbital `z` only. Take one orbital `z` and two neutron numbers. -/
theorem isospin_step_ne {q r c : K} (hq : 0 < q) (h : q * r = 1) (h1 : q ≠ 1) :
    ¬ (wordValue q r 4 - wordValue q r 0 = c ∧ wordValue q r 6 - wordValue q r 2 = c) := by
  rintro ⟨e1, e2⟩
  have hr : 0 < r := pos_of_mul_pos_right (by rw [h]; exact one_pos) hq.le
  have hd : q - r ≠ 0 := by
    intro e
    have : (q - 1) * (q + 1) = 0 := by linear_combination q * e + h
    rcases mul_eq_zero.mp this with h' | h'
    · exact h1 (by linarith)
    · linarith
  have hp : 0 < (q - r) ^ 2 * (q + r) * (q ^ 4 + r ^ 4) := by positivity
  rw [← isospin_step_diff h, e1, e2, sub_self] at hp
  exact lt_irrefl _ hp

end Order

#print axioms gain_step
#print axioms step_strict
#print axioms weight_mono
#print axioms isospin_step_ne
end QOU.Nuclear.PairBlockingWigner
