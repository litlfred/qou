import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# What sees the sign of `q` (row F35)

* `hecke_neg`, `braid_neg`, `word_neg`: `g ↦ -g` carries the Hecke relations at `q` to those at
  `-q`, and a word changes by the sign of its length.
* `qint_neg`, `coupling_neg`: the cleared equation `[9] [10] α = q⁻¹` is unchanged.
* `pos_of_sq_lt_one`: `(1 - q⁻¹)^2 < 1` forces `q > 0`.
* `two_roots`: `(1 - q⁻¹)^2 = s^2` has at most two solutions.
* `sign_of_q`: all of these together.

`p` is the inverse of `q`. No division and no measured value.
-/

namespace QOU.PreTranscription.T2SignOfQ

open Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- If `g` satisfies the Hecke relation at `(q, p)`, then `-g` satisfies it at `(-q, -p)`. -/
theorem hecke_neg {q p : R} {g : A} (h : g * g = (q - p) • g + 1) :
    -g * -g = (-q - -p) • -g + 1 := by
  rw [neg_mul_neg, h, smul_neg, ← neg_smul]
  congr 2
  ring

/-- The braid relation is unchanged. -/
theorem braid_neg {a b : A} (h : a * b * a = b * a * b) : -a * -b * -a = -b * -a * -b := by
  simp only [neg_mul, mul_neg, neg_neg, h]

/-- A word in the generators changes by the sign of its length. -/
theorem word_neg {ι : Type*} (g : ι → A) (β : List ι) :
    (β.map fun i => -g i).prod = (-1 : R) ^ β.length • (β.map g).prod := by
  induction β with
  | nil => simp
  | cons i β ih =>
    rw [List.map_cons, List.prod_cons, ih, List.map_cons, List.prod_cons, List.length_cons,
      pow_succ', mul_smul_comm, neg_one_mul, neg_smul, neg_mul, smul_neg]

/-- The `q`-integer `[n]`, with `p` the inverse of `q`. -/
def qint (q p : R) (n : ℕ) : R := ∑ i ∈ range n, q ^ (n - 1 - i) * p ^ i

theorem qint_neg (q p : R) (n : ℕ) : -qint (-q) (-p) n = (-1) ^ n * qint q p n := by
  simp only [qint, mul_sum, ← sum_neg_distrib]
  refine sum_congr rfl fun i hi => ?_
  have hi' : i < n := mem_range.1 hi
  obtain ⟨k, rfl⟩ : ∃ k, n = i + k + 1 := ⟨n - i - 1, by omega⟩
  rw [show i + k + 1 - 1 - i = k by omega, neg_pow q, neg_pow p]
  ring

/-- The cleared equation of the coupling is unchanged. -/
theorem coupling_neg (q p α : R) :
    qint (-q) (-p) 9 * qint (-q) (-p) 10 * α = -p ↔ qint q p 9 * qint q p 10 * α = p := by
  have h9 := qint_neg q p 9
  have h10 := qint_neg q p 10
  have e9 : qint (-q) (-p) 9 = qint q p 9 := by linear_combination -h9
  have e10 : qint (-q) (-p) 10 = -qint q p 10 := by linear_combination -h10
  rw [e9, e10]
  constructor <;> intro h <;> linear_combination -h

/-- The lepton relation sees the sign: `(1 - p)^2 < 1` forces `p > 0`, hence `q > 0`. -/
theorem pos_of_sq_lt_one {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    {q p : F} (hqp : q * p = 1) (h : (1 - p) ^ 2 < 1) : 0 < q := by
  have hp : 0 < p := by
    by_contra hn
    have hn := not_lt.1 hn
    nlinarith [mul_nonneg (neg_nonneg.2 hn) (neg_nonneg.2 hn)]
  exact pos_of_mul_pos_left (by rw [hqp]; exact one_pos) hp.le

/-- The lepton relation has at most two solutions, `q (1 - s) = 1` and `q (1 + s) = 1`. -/
theorem two_roots [NoZeroDivisors R] {q p s : R} (hqp : q * p = 1) (h : (1 - p) ^ 2 = s ^ 2) :
    q * (1 - s) = 1 ∨ q * (1 + s) = 1 := by
  have : (1 - p - s) * (1 - p + s) = 0 := by linear_combination h
  rcases mul_eq_zero.1 this with e | e
  · exact Or.inl (by linear_combination hqp + q * e)
  · exact Or.inr (by linear_combination hqp + q * e)

/-- Row F35: words, the normaliser of the Borromean observable and the coupling do not see the sign
of `q`, up to the sign of the length of a word; the lepton relation does. -/
theorem sign_of_q :
    (∀ (q p : R) (g : A), g * g = (q - p) • g + 1 → -g * -g = (-q - -p) • -g + 1) ∧
    (∀ a b : A, a * b * a = b * a * b → -a * -b * -a = -b * -a * -b) ∧
    (∀ (ι : Type*) (g : ι → A) (β : List ι),
      (β.map fun i => -g i).prod = (-1 : R) ^ β.length • (β.map g).prod) ∧
    (∀ p : R, (1 + (-p) ^ 2) * (1 + (-p) ^ 2 + (-p) ^ 4) = (1 + p ^ 2) * (1 + p ^ 2 + p ^ 4)) ∧
    (∀ q p α : R,
      qint (-q) (-p) 9 * qint (-q) (-p) 10 * α = -p ↔ qint q p 9 * qint q p 10 * α = p) ∧
    (∀ (F : Type*) [CommRing F] [LinearOrder F] [IsStrictOrderedRing F] (q p : F),
      q * p = 1 → (1 - p) ^ 2 < 1 → 0 < q) ∧
    ∀ (F : Type*) [CommRing F] [NoZeroDivisors F] (q p s : F), q * p = 1 →
      (1 - p) ^ 2 = s ^ 2 → q * (1 - s) = 1 ∨ q * (1 + s) = 1 :=
  ⟨fun _ _ _ => hecke_neg, fun _ _ => braid_neg, fun _ => word_neg, fun p => by ring,
    coupling_neg, fun _ _ _ _ _ _ => pos_of_sq_lt_one, fun _ _ _ _ _ _ => two_roots⟩

end QOU.PreTranscription.T2SignOfQ
