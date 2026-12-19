import Mathlib.Tactic

/-!
# Which point groups force an isotropic `k²` term (N64, #14178, T12–T14)

An invariant quadratic form on the momentum directions is a matrix `g` with
`g (σ i) (σ j) = g i j` for every point-group element `σ`. Isotropy means `g` is a multiple of
the identity (on the relevant subspace).

* `perm_inv_eq` (classification): a permutation-invariant form on `n ≥ 2` directions has one
  diagonal value `g 0 0` and one off-diagonal value `g 0 1`.
* `allOnes_perm_inv`, `allOnes_not_scalar` (T12): the all-ones form is permutation-invariant
  and not a multiple of the identity. Permutations alone do not force isotropy.
* `signed_perm_inv_scalar` (T13): adding the sign flips `k_i ↦ −k_i` forces `g = g 0 0 · I`.
* `perm_inv_on_sum_zero` (T14): on the sum-zero subspace (the `A_{n−1}` hyperplane, `S₅` for
  four dimensions) every permutation-invariant form is `(g 0 0 − g 0 1)` times the dot product.
* `even_signed_perm_inv_scalar`, `prod_quartic_flip` (T16): D₄ (even sign changes) already forces
  isotropy, and carries the extra quartic `k₀k₁k₂k₃` that the hypercubic group excludes.

Generic: a commutative ring; the sign-flip results take `2`-cancellation as a named hypothesis
(`h2 : ∀ x : R, 2 * x = 0 → x = 0`, true in any ring of characteristic zero without zero divisors). No measured value enters.
Preregistration: `computations/probes/n64_long_wavelength/PREREGISTRATION-4.md`.
-/

namespace QOU.Units.IsotropyFromPointGroup

open Equiv Finset

variable {R : Type*} [CommRing R] {n : ℕ}

/-- Invariance of a form under all permutations of the directions. -/
def PermInv (g : Fin n → Fin n → R) : Prop :=
  ∀ σ : Perm (Fin n), ∀ i j, g (σ i) (σ j) = g i j

omit [CommRing R] in
theorem perm_inv_eq (hn : 2 ≤ n) (g : Fin n → Fin n → R) (hg : PermInv g) (i j : Fin n) :
    g i j = if i = j then g ⟨0, by omega⟩ ⟨0, by omega⟩ else g ⟨0, by omega⟩ ⟨1, by omega⟩ := by
  set o : Fin n := ⟨0, by omega⟩
  set l : Fin n := ⟨1, by omega⟩
  have hol : o ≠ l := by simp [o, l, Fin.ext_iff]
  split_ifs with hij
  · subst hij
    have := hg (swap o i) o o
    simpa using this
  · set j' := swap o i j
    have hj' : j' ≠ o := by
      intro h
      apply hij
      have : swap o i j' = swap o i o := by rw [h]
      simpa [j'] using this.symm
    have h0 : swap l j' o = o := swap_apply_of_ne_of_ne hol hj'.symm
    have h1 : swap l j' l = j' := swap_apply_left l j'
    have key := hg (swap o i * swap l j') o l
    simp only [Perm.mul_apply, h0, h1, swap_apply_left] at key
    have : swap o i j' = j := by simp [j']
    rw [this] at key
    exact key

/-- **T12.** The all-ones form is permutation-invariant. -/
theorem allOnes_perm_inv : PermInv (fun _ _ : Fin n => (1 : R)) := fun _ _ _ => rfl

/-- **T12.** For `n ≥ 2` the all-ones form is not a multiple of the identity. -/
theorem allOnes_not_scalar [Nontrivial R] (hn : 2 ≤ n) :
    ¬ ∃ a : R, ∀ i j : Fin n, (1 : R) = if i = j then a else 0 := by
  rintro ⟨a, ha⟩
  have := ha ⟨0, by omega⟩ ⟨1, by omega⟩
  simp [Fin.ext_iff] at this

/-- **T13.** A form invariant under permutations and under each sign flip is scalar. -/
theorem signed_perm_inv_scalar (h2 : ∀ x : R, 2 * x = 0 → x = 0) (hn : 2 ≤ n) (g : Fin n → Fin n → R)
    (hg : PermInv g) (hsign : ∀ (ε : Fin n → R), (∀ i, ε i = 1 ∨ ε i = -1) →
      ∀ i j, ε i * ε j * g i j = g i j) (i j : Fin n) :
    g i j = if i = j then g ⟨0, by omega⟩ ⟨0, by omega⟩ else 0 := by
  rw [perm_inv_eq hn g hg i j]
  split_ifs with hij
  · rfl
  · set o : Fin n := ⟨0, by omega⟩
    set l : Fin n := ⟨1, by omega⟩
    have hol : o ≠ l := by simp [o, l, Fin.ext_iff]
    have := hsign (fun k => if k = o then -1 else 1)
      (fun k => by by_cases hk : k = o <;> simp [hk]) o l
    simp only [if_neg hol.symm, if_true, mul_one, neg_mul, one_mul] at this
    exact h2 _ (by linear_combination -this)

/-- **T14.** On the sum-zero subspace a permutation-invariant form is a multiple of the dot
product. -/
theorem perm_inv_on_sum_zero (hn : 2 ≤ n) (g : Fin n → Fin n → R) (hg : PermInv g)
    (x y : Fin n → R) (hy : ∑ j, y j = 0) :
    ∑ i, ∑ j, x i * g i j * y j
      = (g ⟨0, by omega⟩ ⟨0, by omega⟩ - g ⟨0, by omega⟩ ⟨1, by omega⟩) * ∑ i, x i * y i := by
  set a := g ⟨0, by omega⟩ ⟨0, by omega⟩
  set b := g ⟨0, by omega⟩ ⟨1, by omega⟩
  have hrow : ∀ i, ∑ j, x i * g i j * y j = x i * ((a - b) * y i) := by
    intro i
    have : ∀ j, x i * g i j * y j = x i * ((if i = j then a - b else 0) * y j + b * y j) := by
      intro j
      rw [perm_inv_eq hn g hg i j]
      split_ifs <;> ring
    rw [sum_congr rfl fun j _ => this j, ← mul_sum, sum_add_distrib, ← mul_sum, hy]
    simp [ite_mul]
  rw [sum_congr rfl fun i _ => hrow i, mul_sum]
  exact sum_congr rfl fun i _ => by ring


/-- **T16 (D₄).** Even sign changes suffice: a form invariant under permutations and under
every sign pattern with an even number of flips is scalar, for `n ≥ 3`. -/
theorem even_signed_perm_inv_scalar (h2 : ∀ x : R, 2 * x = 0 → x = 0) (hn : 3 ≤ n) (g : Fin n → Fin n → R)
    (hg : PermInv g) (hsign : ∀ a b : Fin n, a ≠ b →
      ∀ i j, (if i = a ∨ i = b then -1 else 1) * (if j = a ∨ j = b then -1 else 1) * g i j
        = g i j) (i j : Fin n) :
    g i j = if i = j then g ⟨0, by omega⟩ ⟨0, by omega⟩ else 0 := by
  rw [perm_inv_eq (by omega) g hg i j]
  split_ifs with hij
  · rfl
  · set o : Fin n := ⟨0, by omega⟩
    set l : Fin n := ⟨1, by omega⟩
    set m : Fin n := ⟨2, by omega⟩
    have hom : o ≠ m := by simp [o, m, Fin.ext_iff]
    have hlo : l ≠ o := by simp [o, l, Fin.ext_iff]
    have hlm : l ≠ m := by simp [l, m, Fin.ext_iff]
    have := hsign o m hom o l
    simp only [true_or, if_true, hlo, hlm, or_self, if_false, mul_one, neg_mul, one_mul] at this
    exact h2 _ (by linear_combination -this)

/-- **T16 (D₄ versus B₄ at `k⁴`).** The product `k₀k₁k₂k₃` is unchanged by flipping two signs
and changes sign under one flip: it is a D₄ quartic invariant that the hypercubic group kills. -/
theorem prod_quartic_flip (k : Fin 4 → R) :
    (-k 0) * (-k 1) * k 2 * k 3 = k 0 * k 1 * k 2 * k 3 ∧
      (-k 0) * k 1 * k 2 * k 3 = -(k 0 * k 1 * k 2 * k 3) := ⟨by ring, by ring⟩


end QOU.Units.IsotropyFromPointGroup

