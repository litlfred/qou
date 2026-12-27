import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors

/-!
# The boost relation for any particle of an `S₅`-symmetric lattice theory, composite or not

`c i j` are the second-order coefficients of the inverse two-point function of any `S₅`-symmetric
operator (one strand, or a word of several), `m0` its value at zero momentum. The momentum has a
space part `a` (four entries with sum zero) and a time part `w` along the fifth coordinate:
`k = (a + w, -4 w)`. The particle is a zero of `m0 + ∑ c i j k i k j`.

`composite_boost`: if it is a zero at `(a, w)` and, at rest, at `(0, w₀)`, then
`∑ a i ^ 2 = 20 (w₀² - w²)`. With `w = i E` this is `20 E² = 20 E₀² + p²`. No detail of the
interaction enters: only the symmetry, and that the coefficient is not a zero divisor.
-/

set_option autoImplicit false

namespace CompositeBoost

variable {R : Type*} [CommRing R]

def mom (a : Fin 4 → R) (w : R) : Fin 5 → R := ![a 0 + w, a 1 + w, a 2 + w, a 3 + w, -4 * w]

def quad (c : Fin 5 → Fin 5 → R) (k : Fin 5 → R) : R := ∑ i, ∑ j, c i j * k i * k j

theorem quad_symm (c : Fin 5 → Fin 5 → R)
    (hc : ∀ (s : Equiv.Perm (Fin 5)) i j, c (s i) (s j) = c i j)
    (a : Fin 4 → R) (w : R) (ha : ∑ i, a i = 0) :
    quad c (mom a w) = (c 0 0 - c 0 1) * (∑ i, a i ^ 2 + 20 * w ^ 2) := by
  have hd : ∀ i, c i i = c 0 0 := fun i => by
    simpa using hc (Equiv.swap 0 i) 0 0
  have ho : ∀ i j, i ≠ j → c i j = c 0 1 := by
    intro i j hij
    obtain ⟨s, h0, h1⟩ : ∃ s : Equiv.Perm (Fin 5), s 0 = i ∧ s 1 = j := by
      refine ⟨Equiv.swap 0 i * Equiv.swap 1 (Equiv.swap 0 i j), ?_, ?_⟩ <;> revert i j <;> decide
    rw [← h0, ← h1, hc]
  have e : ∀ i j, c i j = c 0 1 + (if i = j then c 0 0 - c 0 1 else 0) := by
    intro i j
    by_cases h : i = j
    · subst h; rw [hd]; simp
    · rw [ho i j h]; simp [h]
  have q1 : quad c (mom a w) = c 0 1 * (∑ i, mom a w i) ^ 2
      + (c 0 0 - c 0 1) * ∑ i, mom a w i ^ 2 := by
    have r : quad c (mom a w) = ∑ i, ∑ j,
        (c 0 1 + (if i = j then c 0 0 - c 0 1 else 0)) * mom a w i * mom a w j :=
      Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by rw [← e i j]
    rw [r]
    generalize mom a w = k
    simp only [add_mul, ite_mul, zero_mul, Finset.sum_add_distrib, Finset.sum_ite_eq,
      Finset.mem_univ, if_true]
    simp only [Fin.sum_univ_five]
    ring
  have s0 : ∑ i, mom a w i = 0 := by
    simp only [Fin.sum_univ_four] at ha
    simp [mom, Fin.sum_univ_five]; linear_combination ha
  rw [q1, s0]
  simp only [Fin.sum_univ_four] at ha
  simp [mom, Fin.sum_univ_five, Fin.sum_univ_four]
  linear_combination (c 0 0 - c 0 1) * 2 * w * ha

/-- **The boost relation, for one strand or any bound state.** -/
theorem composite_boost (c : Fin 5 → Fin 5 → R)
    (hc : ∀ (s : Equiv.Perm (Fin 5)) i j, c (s i) (s j) = c i j)
    (hreg : c 0 0 - c 0 1 ∈ nonZeroDivisors R)
    (m0 w w0 : R) (a : Fin 4 → R) (ha : ∑ i, a i = 0)
    (hrest : m0 + quad c (mom 0 w0) = 0) (hmove : m0 + quad c (mom a w) = 0) :
    ∑ i, a i ^ 2 = 20 * (w0 ^ 2 - w ^ 2) := by
  rw [quad_symm c hc 0 w0 (by simp)] at hrest
  rw [quad_symm c hc a w ha] at hmove
  simp only [Pi.zero_apply, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
    Finset.sum_const_zero, zero_add] at hrest
  refine sub_eq_zero.1 ((mem_nonZeroDivisors_iff_right.1 hreg) _ ?_)
  linear_combination hmove - hrest

end CompositeBoost
