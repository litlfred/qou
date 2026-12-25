import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
import Mathlib.Tactic.Ring

/-!
# Exact fixed-`N` fermion occupation over a commutative ring

Source: J.-C. Pain, F. Gilleron and Q. Porcherot, *Generating functions for
canonical systems of fermions* (arXiv:1106.0734, library key `pain2011`); see also V. Kashcheyevs,
arXiv:1110.6264 (`kashcheyevs2011`).

Model reading (names only; nothing here is measured). Give each single-particle
level `i` a weight `x i` in a commutative ring `R`. The canonical `N`-fermion
partition function is the elementary symmetric polynomial
`Z N = esymm (x) N`: each `N`-element set of occupied levels contributes the
product of its weights. Two exact facts follow, and neither needs division:

* `occupation_numerator`: the numerator of the occupation of a level `a`,
  `a · Z'_{N-1}` (with `Z'` the partition function of the other levels), is the
  alternating sum `∑_{k=0}^{N-1} (-1)^k a^{k+1} Z_{N-1-k}`. Dividing by `Z N`
  (where it is a unit) gives the usual fixed-`N` occupation; that step is not
  taken here.
* `pain_recursion`: the canonical recursion
  `N · Z_N = (-1)^{N+1} ∑_{j<N} (-1)^j Z_j p_{N-j}`, with `p_m = ∑ x_i^m`,
  is Newton's identity, transported from Mathlib's
  `MvPolynomial.mul_esymm_eq_sum` by evaluation.
-/

open Finset Multiset

namespace QOU.Nuclear.FixedNFermionOccupation

variable {R : Type*} [CommRing R]

/-- Adding one level of weight `a`: the `(n+1)`-particle partition function
splits by whether that level is occupied. -/
theorem esymm_cons_succ (a : R) (s : Multiset R) (n : ℕ) :
    (a ::ₘ s).esymm (n + 1) = a * s.esymm n + s.esymm (n + 1) := by
  simp only [Multiset.esymm, Multiset.powersetCard_cons, Multiset.map_add, Multiset.sum_add,
    Multiset.map_map, Function.comp_def, Multiset.prod_cons]
  rw [add_comm, Multiset.sum_map_mul_left]

/-- Occupation numerator of a level of weight `a` in the `(n+1)`-fermion
ensemble, written through the partition functions of the full level set
`a ::ₘ s` only. -/
theorem occupation_numerator (a : R) (s : Multiset R) (n : ℕ) :
    a * s.esymm n =
      ∑ k ∈ range (n + 1), (-1) ^ k * a ^ (k + 1) * (a ::ₘ s).esymm (n - k) := by
  induction n with
  | zero => simp [Multiset.esymm, Multiset.powersetCard_zero_left]
  | succ n ih =>
    rw [Finset.sum_range_succ', Nat.sub_zero, esymm_cons_succ]
    have hs : ∑ k ∈ range (n + 1), (-1 : R) ^ (k + 1) * a ^ (k + 1 + 1) *
        (a ::ₘ s).esymm (n + 1 - (k + 1)) = -a * (a * s.esymm n) := by
      rw [ih, Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Nat.add_sub_add_right]
      ring
    rw [hs]
    ring

/-- The canonical-ensemble recursion for the fermion partition function
(Newton's identity evaluated at the level weights `f`). -/
theorem pain_recursion {σ : Type*} [Fintype σ] [DecidableEq σ] (f : σ → R) (k : ℕ) :
    (k : R) * (univ.val.map f).esymm k = (-1) ^ (k + 1) *
      ∑ a ∈ antidiagonal k with a.1 < k,
        (-1) ^ a.1 * (univ.val.map f).esymm a.1 * ∑ i, f i ^ a.2 := by
  have h := congrArg (MvPolynomial.aeval (R := ℤ) f) (MvPolynomial.mul_esymm_eq_sum σ ℤ k)
  simpa [MvPolynomial.aeval_esymm_eq_multiset_esymm, MvPolynomial.psum, map_sum,
    map_mul, map_pow] using h

end QOU.Nuclear.FixedNFermionOccupation
