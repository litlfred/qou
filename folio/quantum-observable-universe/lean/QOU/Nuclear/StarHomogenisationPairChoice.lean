/-
# Star homogenisation: the one-body part is forced, the pair part is a choice

A radial star is an orbit of the point group acting on the lattice sites. Put `k` nucleons of the
minority species on a partly filled star of `s` sites.

* **One-body part, forced.** In any state invariant under a group acting transitively on the star,
  the occupation is the same on every site, so `s · n = k` (`orbit_occupation_const`,
  `occupation_of_invariant`). This is the uniform fractional occupancy of the homogenised binding.
* **Pair part, a choice.** The homogenised binding weights a pair of star sites by `n²`, the
  product of one-site occupations. The average over all placements of `k` nucleons on the `s`
  sites weights it instead by `k(k-1)/(s(s-1))` (`placement_average_pair`). Both are invariant under
  every permutation of the star. They agree only when the star is empty or full
  (`product_ne_placement_average`): `k²(s-1) - k(k-1)s = k(s-k)`.

The production code (`radial_star_qalpha_and_prolate_wkb_probe.py`) weights every edge, face,
tetrahedron and hinge by products of independent site occupations, so it uses the product weights.
Those weights are a mixture of nucleon numbers (`second_moment_product`); the placement average keeps
exactly `k` (`second_moment_placement`). So star homogenisation splits into a theorem and one
smaller choice: the many-site occupation of the partial star. No fractions: every identity is stated with the denominators cleared.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Tactic

namespace QOU.Nuclear.StarHomogenisationPairChoice

open Finset

variable {G S R : Type*}

/-- A function on an orbit that is invariant under the group is constant. -/
theorem orbit_occupation_const [Group G] [MulAction G S] [MulAction.IsPretransitive G S]
    (n : S → R) (hn : ∀ (g : G) (x : S), n (g • x) = n x) (x y : S) : n x = n y := by
  obtain ⟨g, rfl⟩ := MulAction.exists_smul_eq G x y
  exact (hn g x).symm

/-- In an invariant state on a star of `s = card S` sites holding `k` nucleons, every site has
occupation `n` with `s · n = k`. -/
theorem occupation_of_invariant [Group G] [MulAction G S] [MulAction.IsPretransitive G S]
    [Fintype S] [AddCommMonoid R] (n : S → R) (hn : ∀ (g : G) (x : S), n (g • x) = n x)
    (k : R) (hk : ∑ x, n x = k) (x₀ : S) : Fintype.card S • n x₀ = k := by
  rw [← hk, ← Finset.card_univ, ← Finset.sum_const]
  exact Finset.sum_congr rfl fun y _ => orbit_occupation_const (G := G) n hn x₀ y

/-- **Average over placements.** Of the `C(s, k)` placements of `k` nucleons on `s` sites, those
occupying two given sites number `C(s-2, k-2)`, and `C(s-2, k-2) · s(s-1) = C(s, k) · k(k-1)`:
the placement average of a pair occupation is `k(k-1)/(s(s-1))`. -/
theorem placement_average_pair (s k : ℕ) :
    (s + 2).choose (k + 2) * ((k + 2) * (k + 1)) = s.choose k * ((s + 2) * (s + 1)) := by
  have h1 := Nat.add_one_mul_choose_eq (s + 1) (k + 1)
  have h2 := Nat.add_one_mul_choose_eq s k
  -- h1 : (s+2) * C(s+1,k+1) = C(s+2,k+2) * (k+2); h2 : (s+1) * C(s,k) = C(s+1,k+1) * (k+1)
  calc (s + 2).choose (k + 2) * ((k + 2) * (k + 1))
      = ((s + 2).choose (k + 2) * (k + 2)) * (k + 1) := by ring
    _ = ((s + 2) * (s + 1).choose (k + 1)) * (k + 1) := by rw [← h1]
    _ = (s + 2) * ((s + 1).choose (k + 1) * (k + 1)) := by ring
    _ = (s + 2) * ((s + 1) * s.choose k) := by rw [← h2]
    _ = s.choose k * ((s + 2) * (s + 1)) := by ring

/-- The identity behind the gap: `k²(s-1) - k(k-1)s = k(s-k)`, over any commutative ring. -/
theorem product_minus_average {R : Type*} [CommRing R] (s k : R) :
    k ^ 2 * (s - 1) - k * (k - 1) * s = k * (s - k) := by ring

/-- **The two pair weights differ on every partly filled star.** With denominators cleared, the
product weight `k²/s²` and the placement average `k(k-1)/(s(s-1))` agree iff `k(s-k) = 0`, that
is iff the star is empty (`k = 0`) or full (`k = s`). -/
theorem product_ne_placement_average {R : Type*} [CommRing R] [IsDomain R] (s k : R) :
    k ^ 2 * (s - 1) = k * (k - 1) * s ↔ k = 0 ∨ k = s := by
  constructor
  · intro h
    have : k * (s - k) = 0 := by rw [← product_minus_average, h, sub_self]
    rcases mul_eq_zero.mp this with h0 | h0
    · exact Or.inl h0
    · exact Or.inr (sub_eq_zero.mp h0).symm
  · rintro (rfl | rfl) <;> ring

/-- Both pair weights are constant off the diagonal, hence invariant under every permutation of
the star; symmetry alone cannot choose between them. -/
theorem both_invariant (c : R) (σ : Equiv.Perm S) (x y : S) :
    (fun _ _ => c : S → S → R) (σ x) (σ y) = (fun _ _ => c : S → S → R) x y := rfl

/-- **The product weights do not describe `k` nucleons.** The second moment of the number of
occupied star sites is `∑ pᵢ + ∑_{i≠j} pᵢⱼ`. With the placement average (`s(s-1) p₂ = k(k-1)`) it
is `k²`: the count is exactly `k`. With the product weights (`s p = k`, `p₂ = p²`) it is
`k² + k(s-k)/s` (here times `s`): the count fluctuates on every partly filled star, so the product
weights are a mixture of different nucleon numbers. -/
theorem second_moment_placement {R : Type*} [CommRing R] (k : R) :
    k + k * (k - 1) = k ^ 2 := by ring

theorem second_moment_product {R : Type*} [CommRing R] (s k : R) :
    s * k + (s - 1) * k ^ 2 = s * k ^ 2 + k * (s - k) := by ring

end QOU.Nuclear.StarHomogenisationPairChoice
