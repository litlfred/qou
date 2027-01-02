/-
Copyright (c) 2027 Carl Leitner. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.List.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The exchange of two nucleons past those in between, by least action

Two nucleons at the ends of a row of `m + 2` are exchanged by the shortest positive word
`s_m ⋯ s_1 s_0 s_1 ⋯ s_m`, of `2m + 1` crossings.

* `outer_words`: for three nucleons the words of at most three positive letters that exchange the
  outer two are `s₀s₁s₀` and `s₁s₀s₁`, which are the two sides of the braid relation.
* Take all spins up and one proton among neutrons. The isospin part acts on the position of the
  proton. `outer_value` is the value of the isospin part, with the factor `q^(2m+1)` of the spins put in by hand,
  on the difference of "proton first" and "proton last".
* `outer_gain_unbounded`: for `q > 1` the gain of this single bond passes every bound as the row
  gets longer.
-/

namespace QOU.Nuclear.LeastActionPassing

/-- The permutation of a word in the two neighbour exchanges of three nucleons. -/
def perm (w : List Bool) : Equiv.Perm (Fin 3) :=
  (w.map fun b => if b then Equiv.swap 1 2 else Equiv.swap 0 1).prod

/-- **Shortest words.** Among positive words of at most three letters, exactly two exchange the
outer nucleons. -/
theorem outer_words :
    (∀ a b c, perm [a, b, c] = Equiv.swap 0 2 ↔ (a = c ∧ a ≠ b)) ∧
    (∀ a b, perm [a, b] ≠ Equiv.swap 0 2) ∧ (∀ a, perm [a] ≠ Equiv.swap 0 2) ∧
    perm [] ≠ Equiv.swap 0 2 := by
  decide +kernel

variable {R : Type*} [CommRing R]

/-- The inverse crossing of nucleons `i` and `i + 1`, on functions of the place of the proton. -/
def letter (q : Rˣ) (i : ℕ) (f : ℕ → R) : ℕ → R := fun p =>
  if p = i then f (i + 1)
  else if p = i + 1 then f i - ((q : R) - ↑q⁻¹) * f (i + 1)
  else ↑q⁻¹ * f p

/-- The exchange of nucleon `0` with nucleon `m + 1`, in inverse crossings. -/
def outer (q : Rˣ) : ℕ → (ℕ → R) → (ℕ → R)
  | 0 => letter q 0
  | m + 1 => fun f => letter q (m + 1) (outer q m (letter q (m + 1) f))

/-- The proton at place `a`. -/
def pr (a : ℕ) : ℕ → R := fun p => if p = a then 1 else 0

theorem letter_add (q : Rˣ) (i : ℕ) (f g : ℕ → R) :
    letter q i (f + g) = letter q i f + letter q i g := by
  funext p; simp only [letter, Pi.add_apply]; split_ifs <;> ring

theorem letter_smul (q : Rˣ) (i : ℕ) (c : R) (f : ℕ → R) :
    letter q i (c • f) = c • letter q i f := by
  funext p; simp only [letter, Pi.smul_apply, smul_eq_mul]; split_ifs <;> ring

theorem outer_add (q : Rˣ) (m : ℕ) (f g : ℕ → R) :
    outer q m (f + g) = outer q m f + outer q m g := by
  induction m generalizing f g with
  | zero => exact letter_add q 0 f g
  | succ m ih => simp only [outer, letter_add, ih]

theorem outer_smul (q : Rˣ) (m : ℕ) (c : R) (f : ℕ → R) :
    outer q m (c • f) = c • outer q m f := by
  induction m generalizing f with
  | zero => exact letter_smul q 0 c f
  | succ m ih => simp only [outer, letter_smul, ih]

theorem letter_far (q : Rˣ) (i a : ℕ) (h1 : a ≠ i) (h2 : a ≠ i + 1) :
    letter q i (pr a) = (↑q⁻¹ : R) • pr a := by
  funext p; simp only [letter, pr, Pi.smul_apply, smul_eq_mul]; split_ifs <;> first | omega | simp

theorem letter_left (q : Rˣ) (i : ℕ) : letter q i (pr i) = (pr (i + 1) : ℕ → R) := by
  funext p; simp only [letter, pr]; split_ifs <;> first | omega | simp

theorem letter_right (q : Rˣ) (i : ℕ) :
    letter q i (pr (i + 1)) = (pr i : ℕ → R) + (-((q : R) - ↑q⁻¹)) • pr (i + 1) := by
  funext p; simp only [letter, pr, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  split_ifs <;> first | omega | simp

/-- The proton first goes to the proton last, with one factor `q⁻¹` for each nucleon between. -/
theorem outer_first (q : Rˣ) (m : ℕ) :
    outer q m (pr 0) = ((↑q⁻¹ : R) ^ m) • pr (m + 1) := by
  induction m with
  | zero => rw [pow_zero, one_smul]; exact letter_left q 0
  | succ m ih =>
    simp only [outer]
    rw [letter_far q (m + 1) 0 (by omega) (by omega), outer_smul, ih, letter_smul, letter_smul,
      letter_left, smul_smul, pow_succ']

/-- A proton beyond the exchanged nucleons. -/
theorem outer_far (q : Rˣ) (m a : ℕ) (h : m + 1 < a) :
    outer q m (pr a) = ((↑q⁻¹ : R) ^ (2 * m + 1)) • pr a := by
  induction m with
  | zero => simpa [outer] using letter_far (R := R) q 0 a (by omega) (by omega)
  | succ m ih =>
    simp only [outer]
    rw [letter_far q (m + 1) a (by omega) (by omega), outer_smul, ih (by omega), letter_smul,
      letter_smul, letter_far q (m + 1) a (by omega) (by omega), smul_smul, smul_smul]
    congr 1; ring

/-- The proton last: its amplitudes to go first and to stay last. -/
theorem outer_last (q : Rˣ) (m : ℕ) :
    outer q m (pr (m + 1)) 0 = (↑q⁻¹ : R) ^ m ∧
    outer q m (pr (m + 1)) (m + 1) = -((q : R) - ↑q⁻¹) * (↑q⁻¹ : R) ^ (2 * m) ∧
    ∀ p, m + 1 < p → outer q m (pr (m + 1)) p = (0 : R) := by
  have e := q.mul_inv
  induction m with
  | zero =>
    simp only [outer, letter_right]
    refine ⟨by simp [pr], by simp [pr], fun p hp => ?_⟩
    have h1 : p ≠ 0 := by omega
    have h2 : p ≠ 1 := by omega
    simp [pr, h1, h2]
  | succ m ih =>
    obtain ⟨h0, h1, h2⟩ := ih
    have key : outer q (m + 1) (pr (m + 1 + 1)) = letter q (m + 1) (outer q m (pr (m + 1))
        + (-((q : R) - ↑q⁻¹) * (↑q⁻¹ : R) ^ (2 * m + 1)) • pr (m + 1 + 1)) := by
      simp only [outer]
      rw [letter_right, outer_add, outer_smul, outer_far q m (m + 1 + 1) (by omega), smul_smul]
    rw [key]
    refine ⟨?_, ?_, fun p hp => ?_⟩
    · simp only [letter, Pi.add_apply, Pi.smul_apply, smul_eq_mul, pr, h0]
      simp [pow_succ']
    · simp only [letter, Pi.add_apply, Pi.smul_apply, smul_eq_mul, pr, h1,
        h2 (m + 1 + 1) (by omega)]
      simp only [ite_false, ite_true, show m + 1 ≠ m + 1 + 1 by omega,
        show m + 1 + 1 ≠ m + 1 by omega]
      linear_combination (-((q : R) - ↑q⁻¹) * (↑q⁻¹ : R) ^ (2 * m)) * (-e)
    · have a1 : p ≠ m + 1 := by omega
      have a2 : p ≠ m + 1 + 1 := by omega
      simp [letter, pr, a1, a2, h2 p (by omega)]

/-- The value of the exchange, with the factor `q^(2m+1)` of the spins, on the difference of
"proton first" and "proton last". The square of the length of this state is `2`. -/
def value (q : Rˣ) (m : ℕ) : R :=
  (q : R) ^ (2 * m + 1) * (outer q m (pr 0 + (-1 : R) • pr (m + 1)) 0
    - outer q m (pr 0 + (-1 : R) • pr (m + 1)) (m + 1))

/-- **The value of the outer exchange.** -/
theorem outer_value (q : Rˣ) (m : ℕ) :
    value q m = -(2 * (q : R) ^ (m + 1) + ((q : R) ^ 2 - 1)) := by
  obtain ⟨h0, h1, -⟩ := outer_last (R := R) q m
  have e := q.mul_inv
  have em : (q : R) ^ m * (↑q⁻¹ : R) ^ m = 1 := by rw [← mul_pow, e, one_pow]
  have e2 : (q : R) ^ (2 * m) * (↑q⁻¹ : R) ^ (2 * m) = 1 := by rw [← mul_pow, e, one_pow]
  have n0 : (0 : ℕ) ≠ m + 1 := by omega
  simp only [value, outer_add, outer_smul, outer_first, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    h0, h1, pr, n0, ite_false, ite_true]
  have p1 : (q : R) ^ (2 * m + 1) = (q : R) ^ (m + 1) * (q : R) ^ m := by ring
  have t1 : (q : R) ^ (2 * m + 1) * (↑q⁻¹ : R) ^ m = (q : R) ^ (m + 1) := by
    rw [p1, mul_assoc, em, mul_one]
  have t2 : (q : R) ^ (2 * m + 1) * (↑q⁻¹ : R) ^ (2 * m) = q := by
    rw [pow_succ', mul_assoc, e2, mul_one]
  linear_combination (-2 : R) * t1 - ((q : R) - ↑q⁻¹) * t2 + e

variable [LinearOrder R] [IsStrictOrderedRing R] [Archimedean R]

/-- **No saturation at a fixed cost.** The mean value of the bond "one minus exchange" in this
state is half of `2 - value q m`. For `q > 1` it passes every cost `k`. -/
theorem outer_gain_unbounded (q : Rˣ) (hq : 1 < (q : R)) (k : R) :
    ∃ m : ℕ, 2 * k < 2 - value q m := by
  obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt k hq
  refine ⟨m, ?_⟩
  rw [outer_value]
  have h1 : (q : R) ^ m ≤ (q : R) ^ (m + 1) := pow_le_pow_right₀ hq.le (Nat.le_succ m)
  nlinarith [mul_pos (sub_pos.mpr hq) (sub_pos.mpr hq)]

end QOU.Nuclear.LeastActionPassing
