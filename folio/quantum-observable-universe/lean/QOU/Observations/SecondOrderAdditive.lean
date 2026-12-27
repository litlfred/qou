import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Submonoid.BigOperators
import Mathlib.RingTheory.Ideal.Defs
import Mathlib.Tactic.Ring

/-!
# Second-order energies of independent parts add

Bean `qou-zf5a`. A body is made of parts whose operators commute with each other. `L` is the left
ideal of operators that kill the ground state, and `ω` is the expectation in the ground state. For a
disturbance `V` with `ω V = 0`, an operator `X` with `(H - E) X + V ∈ L` gives the first-order
state, and the second-order energy is `ω (V X)`.

* `first_order_sum`: the first-order operators of the parts add up to one of the whole body.
* `second_order_sum`: the second-order energies add, so a polarizability is a sum over the parts.
* `pair_second_order_sum`: the second-order energy between two bodies is a sum over the pairs of a
  part of one and a part of the other.
* `alkane_linear`, `alkane_pair_quadratic`: with `n - 1` bonds of one kind and `2n + 2` of another,
  the polarizability is linear in `n` and the energy between two equal chains is quadratic in `n`.
-/

set_option autoImplicit false

namespace QOU.Molecular.SecondOrderAdditive

section Parts

variable {R A ι κ : Type*} [CommRing R] [Ring A]

/-- A disturbance of one part, and the first-order operator of that part, for the whole body. -/
theorem first_order_part [DecidableEq ι] (L : Ideal A) (S : Finset ι) (H : ι → A) {i : ι}
    (hi : i ∈ S) {X V : A} (h0 : ∀ j ∈ S, H j ∈ L) (hc : ∀ j ∈ S, j ≠ i → H j * X = X * H j)
    (h1 : H i * X + V ∈ L) : (∑ j ∈ S, H j) * X + V ∈ L := by
  rw [← Finset.add_sum_erase S H hi, add_mul, add_right_comm]
  refine L.add_mem h1 ?_
  rw [Finset.sum_mul]
  refine sum_mem fun j hj => ?_
  rw [Finset.mem_erase] at hj
  rw [hc j hj.2 hj.1]
  exact L.mul_mem_left X (h0 j hj.2)

/-- **First-order operators add.** Here `H i` stands for the energy operator of part `i` minus its
ground-state energy. -/
theorem first_order_sum [DecidableEq ι] (L : Ideal A) (S : Finset ι) (H X V : ι → A)
    (h0 : ∀ j ∈ S, H j ∈ L) (hc : ∀ i ∈ S, ∀ j ∈ S, j ≠ i → H j * X i = X i * H j)
    (h1 : ∀ i ∈ S, H i * X i + V i ∈ L) :
    (∑ j ∈ S, H j) * (∑ i ∈ S, X i) + ∑ i ∈ S, V i ∈ L := by
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  exact sum_mem fun i hi => first_order_part L S H hi h0 (hc i hi) (h1 i hi)

/-- A sum over two indices keeps only its diagonal when the other terms vanish. -/
theorem diagonal_sum [DecidableEq ι] (ω : A →+ R) (S : Finset ι) (V X : ι → A)
    (h : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → ω (V i * X j) = 0) :
    ω ((∑ i ∈ S, V i) * ∑ j ∈ S, X j) = ∑ i ∈ S, ω (V i * X i) := by
  rw [Finset.sum_mul_sum, map_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [map_sum]
  exact Finset.sum_eq_single_of_mem i hi fun j hj hji => h i hi j hj (Ne.symm hji)

/-- **Second-order energies add.** For different parts the expectation of a product is the
product of the expectations, and each disturbance has expectation `0`. -/
theorem second_order_sum [DecidableEq ι] (ω : A →+ R) (S : Finset ι) (V X : ι → A)
    (hω : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → ω (V i * X j) = ω (V i) * ω (X j))
    (hV : ∀ i ∈ S, ω (V i) = 0) :
    ω ((∑ i ∈ S, V i) * ∑ j ∈ S, X j) = ∑ i ∈ S, ω (V i * X i) :=
  diagonal_sum ω S V X fun i hi j hj hij => by rw [hω i hi j hj hij, hV i hi, zero_mul]

/-- **Two bodies.** The disturbance is a sum of products `d i * d' j` of one part of each body, and
`X i j` is the first-order operator of that pair of parts. -/
theorem pair_second_order_sum [DecidableEq ι] [DecidableEq κ] (ω : A →+ R) (S : Finset ι)
    (S' : Finset κ) (d : ι → A) (d' : κ → A) (X : ι × κ → A)
    (hd : ∀ i ∈ S, ω (d i) = 0) (hd' : ∀ j ∈ S', ω (d' j) = 0)
    (h1 : ∀ i ∈ S, ∀ j ∈ S', ∀ k ∈ S, ∀ l ∈ S', i ≠ k →
      ω (d i * d' j * X (k, l)) = ω (d i) * ω (d' j * X (k, l)))
    (h2 : ∀ i ∈ S, ∀ j ∈ S', ∀ l ∈ S', j ≠ l →
      ω (d i * d' j * X (i, l)) = ω (d' j) * ω (d i * X (i, l))) :
    ω ((∑ s ∈ S ×ˢ S', d s.1 * d' s.2) * ∑ s ∈ S ×ˢ S', X s) =
      ∑ i ∈ S, ∑ j ∈ S', ω (d i * d' j * X (i, j)) := by
  rw [diagonal_sum ω _ (fun s : ι × κ => d s.1 * d' s.2) X, Finset.sum_product]
  rintro ⟨i, j⟩ hs ⟨k, l⟩ ht hne
  rw [Finset.mem_product] at hs ht
  by_cases hik : i = k
  · subst hik
    have hjl : j ≠ l := fun e => hne (by rw [e])
    change ω (d i * d' j * X (i, l)) = 0
    rw [h2 i hs.1 j hs.2 l ht.2 hjl, hd' j hs.2, zero_mul]
  · change ω (d i * d' j * X (k, l)) = 0
    rw [h1 i hs.1 j hs.2 k ht.1 l ht.2 hik, hd i hs.1, zero_mul]

end Parts

section Alkanes

variable {R : Type*} [CommRing R]

/-- The chain `CₙH₂ₙ₊₂` has `n - 1` bonds C–C and `2n + 2` bonds C–H. -/
def chain (cc ch : R) (n : ℕ) : R := (n - 1) * cc + (2 * n + 2) * ch

/-- **Linear in `n`**: equal steps, whatever the two bonds contribute. -/
theorem alkane_linear (cc ch : R) (n : ℕ) :
    chain cc ch (n + 2) + chain cc ch n = 2 * chain cc ch (n + 1) := by
  simp only [chain]; push_cast; ring

/-- The energy between two equal chains: a sum over pairs of bonds, with three pair constants. -/
def chainPair (x y w : R) (n : ℕ) : R :=
  (n - 1) ^ 2 * x + 2 * ((n - 1) * (2 * n + 2)) * y + (2 * n + 2) ^ 2 * w

/-- **Quadratic in `n`**: the third difference vanishes, whatever the pair constants are. -/
theorem alkane_pair_quadratic (x y w : R) (n : ℕ) :
    chainPair x y w (n + 3) + 3 * chainPair x y w (n + 1) =
      3 * chainPair x y w (n + 2) + chainPair x y w n := by
  simp only [chainPair]; push_cast; ring

end Alkanes

end QOU.Molecular.SecondOrderAdditive
