/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Nat.Cast.Order.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Positivity

/-!
# One action with a price per crossing, and the order of the q-ILP

A state has a crossing number `n` and a positive reading `v`. The priced action is `t ^ n * v`:
each braiding Dirac operator in the word is rescaled by `t`.

LaTeX label: `prop:priced-least-action`.
-/

set_option autoImplicit false

namespace QOU.LeastAction.PricedOrder

section Order
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Priced action. -/
def priced (t : R) (n : ℕ) (v : R) : R := t ^ n * v

/-- If `m` crossings cost more than the readings can differ by, fewer crossings win. -/
theorem priced_lt_of_lt {t v v' : R} (ht : 1 ≤ t) (hv' : 0 < v') {n n' m : ℕ}
    (hm : n + m ≤ n') (h : v < t ^ m * v') : priced t n v < priced t n' v' := by
  have t0 : 0 < t := lt_of_lt_of_le one_pos ht
  calc t ^ n * v < t ^ n * (t ^ m * v') := mul_lt_mul_of_pos_left h (pow_pos t0 n)
    _ = t ^ (n + m) * v' := by rw [pow_add, mul_assoc]
    _ ≤ t ^ n' * v' := mul_le_mul_of_nonneg_right (pow_le_pow_right₀ ht hm) hv'.le

/-- **Least action is the q-ILP order.** On states whose crossing numbers differ by at least `m`
when they differ, and whose readings differ by a factor less than `t ^ m`, the priced action
compares crossings first and the reading second. -/
theorem priced_lt_iff {t : R} (ht : 1 ≤ t) {ι : Type*} (n : ι → ℕ) (v : ι → R) {m : ℕ}
    (hv : ∀ i, 0 < v i) (gap : ∀ i j, n i < n j → n i + m ≤ n j)
    (price : ∀ i j, v i < t ^ m * v j) (i j : ι) :
    priced t (n i) (v i) < priced t (n j) (v j) ↔ n i < n j ∨ n i = n j ∧ v i < v j := by
  have t0 : 0 < t := lt_of_lt_of_le one_pos ht
  rcases lt_trichotomy (n i) (n j) with h | h | h
  · exact ⟨fun _ => .inl h, fun _ => priced_lt_of_lt ht (hv j) (gap i j h) (price i j)⟩
  · unfold priced
    rw [h, mul_lt_mul_iff_right₀ (pow_pos t0 _)]
    simp
  · have := priced_lt_of_lt ht (hv i) (gap j i h) (price j i)
    exact ⟨fun k => absurd k this.asymm, fun k => by omega⟩

/-- The price is needed: if a state with `m` more crossings reads less than `t ^ (-m)` times, it
has the smaller action. -/
theorem priced_fails {t v v' : R} (t0 : 0 < t) {n m : ℕ} (h : t ^ m * v' < v) :
    priced t (n + m) v' < priced t n v := by
  unfold priced
  rw [pow_add, mul_assoc]; exact mul_lt_mul_of_pos_left h (pow_pos t0 n)

/-- **One more meeting.** `a`, `b` are the readings of a word on the two eigenspaces of a crossing
with eigenvalues `q`, `-q⁻¹`. At price `q` a further meeting `σ²` never lowers the action, and
`b` alone, with `a = 0`, leaves it equal: no smaller price has this property. -/
theorem one_more_meeting {q p a b : R} (hp : q * p = 1) (hq : 1 ≤ q) (ha : 0 ≤ a) :
    a + b ≤ q ^ 2 * (q ^ 2 * a + p ^ 2 * b) := by
  have e : q ^ 2 * (q ^ 2 * a + p ^ 2 * b) = q ^ 4 * a + b := by
    linear_combination (q * p + 1) * b * hp
  rw [e]
  have : 1 * a ≤ q ^ 4 * a := mul_le_mul_of_nonneg_right (one_le_pow₀ hq) ha
  linarith

theorem one_more_meeting_sharp {q p t b : R} (hp : q * p = 1) (hb : 0 < b) (h : t ^ 2 < q ^ 2) :
    t ^ 2 * (q ^ 2 * 0 + p ^ 2 * b) < 0 + b := by
  have p0 : p ≠ 0 := fun h0 => by simp [h0] at hp
  have p2 : 0 < p ^ 2 := by positivity
  have := mul_lt_mul_of_pos_right h (mul_pos p2 hb)
  have e : q ^ 2 * (p ^ 2 * b) = b := by linear_combination (q * p + 1) * b * hp
  rw [e] at this; linarith

end Order

section FirstOrder
variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

/-- A product of meetings `1 + h xᵢ` is `1 + h Σ xᵢ` up to `h²`. -/
theorem meetings_first_order (h : S) (L : List A) :
    ∃ r : A, (L.map fun x => 1 + h • x).prod = 1 + h • L.sum + h ^ 2 • r := by
  induction L with
  | nil => exact ⟨0, by simp⟩
  | cons x L ih =>
    obtain ⟨r, hr⟩ := ih
    refine ⟨r + x * L.sum + h • (x * r), ?_⟩
    simp only [List.map_cons, List.prod_cons, List.sum_cons, hr, add_mul, mul_add, one_mul,
      mul_one, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul]
    module

/-- Neutral words: if the exchanges cancel to first order, the word is `1` up to `h²`. -/
theorem neutral_second_order (h : S) (L : List A) (y : A) (hL : L.sum = h • y) :
    ∃ r : A, (L.map fun x => 1 + h • x).prod = 1 + h ^ 2 • r := by
  obtain ⟨r, hr⟩ := meetings_first_order h L
  refine ⟨y + r, ?_⟩
  rw [hr, hL]; module

end FirstOrder

/-- **Neutral states near `q = 1`.** `l` stands for the logarithm of `q`; the price of a crossing
is `c l`, the logarithm `a` of the reading is at most `M l²` in size. Once `2 M l < c`,
least action is the q-ILP order. -/
theorem neutral_order {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ι : Type*} (n : ι → ℕ) (a : ι → R) {c l M : R} (hl : 0 < l)
    (ha : ∀ i, |a i| ≤ M * l ^ 2) (hc : 2 * M * l < c) (i j : ι) :
    c * l * n i + a i < c * l * n j + a j ↔ n i < n j ∨ n i = n j ∧ a i < a j := by
  have key : ∀ i j, n i < n j → c * l * n i + a i < c * l * n j + a j := by
    intro i j h
    have h1 : (n i : R) + 1 ≤ n j := by exact_mod_cast h
    have hM : 0 ≤ M := by
      by_contra k
      have := (abs_nonneg (a i)).trans (ha i)
      nlinarith [pow_pos hl 2]
    have c0 : 0 < c := lt_of_le_of_lt (by positivity) hc
    have h2 := (abs_le.mp (ha i)).2
    have h3 := (abs_le.mp (ha j)).1
    have h4 : c * l * (n i + 1) ≤ c * l * n j := mul_le_mul_of_nonneg_left h1 (by positivity)
    have h5 : 2 * M * l * l < c * l := mul_lt_mul_of_pos_right hc hl
    nlinarith
  rcases lt_trichotomy (n i) (n j) with h | h | h
  · exact ⟨fun _ => .inl h, fun _ => key i j h⟩
  · rw [h]; simp
  · exact ⟨fun k => absurd k (key j i h).asymm, fun k => by omega⟩

/-- **Assembled**: the order at a price `t`, its failure below the price, the least price at
which a further meeting never lowers the action, and the order near `q = 1`. -/
theorem priced_least_action {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ι : Type*} (n : ι → ℕ) (v : ι → R) (hv : ∀ i, 0 < v i) :
    (∀ (t : R) (m : ℕ), 1 ≤ t → (∀ i j, n i < n j → n i + m ≤ n j) →
      (∀ i j, v i < t ^ m * v j) → ∀ i j,
        priced t (n i) (v i) < priced t (n j) (v j) ↔ n i < n j ∨ n i = n j ∧ v i < v j) ∧
    (∀ (t : R) (m : ℕ) (i j : ι), 0 < t → n j = n i + m → t ^ m * v j < v i →
      priced t (n j) (v j) < priced t (n i) (v i)) ∧
    (∀ q p : R, q * p = 1 → 1 ≤ q →
      (∀ a b : R, 0 ≤ a → a + b ≤ q ^ 2 * (q ^ 2 * a + p ^ 2 * b)) ∧
      ∀ t b : R, 0 < b → t ^ 2 < q ^ 2 → t ^ 2 * (q ^ 2 * 0 + p ^ 2 * b) < 0 + b) ∧
    (∀ (a : ι → R) (c l M : R), 0 < l → (∀ i, |a i| ≤ M * l ^ 2) → 2 * M * l < c → ∀ i j,
      c * l * n i + a i < c * l * n j + a j ↔ n i < n j ∨ n i = n j ∧ a i < a j) :=
  ⟨fun _ _ ht gap price i j => priced_lt_iff ht n v hv gap price i j,
    fun _ _ _ _ t0 e h => by rw [e]; exact priced_fails t0 h,
    fun _ _ hp hq => ⟨fun _ _ ha => one_more_meeting hp hq ha,
      fun _ _ hb h => one_more_meeting_sharp hp hb h⟩,
    fun a _ _ _ hl ha hc i j => neutral_order n a hl ha hc i j⟩

end QOU.LeastAction.PricedOrder
