import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Order.Ring.Defs

/-!
# QOU.LeastAction.DegreeMaxPlus — `lem:degree-max-plus-homomorphism`

Over an ordered commutative ring `R` (`ℤ` is the case used), the polynomials with
positive leading coefficient are closed under `+` and `*`, and on them the degree
is a homomorphism to the max-plus semiring: `deg (p + q) = max (deg p) (deg q)` and
`deg (p * q) = deg p + deg q`. Positive leading coefficients cannot cancel.
The finite-sum form `deg (∑ fᵢ) = max deg fᵢ` is the "best closed path" form used
by `def:dequantised-action`.

Mathlib-only, standalone. LaTeX label: `lem:degree-max-plus-homomorphism`.
-/

universe u v

namespace QOU.LeastAction.DegreeMaxPlus

open Polynomial

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Positive leading coefficients are closed under addition, and the degree of the
sum is the max. -/
theorem natDegree_add_of_pos (p q : R[X]) (hp : 0 < p.leadingCoeff)
    (hq : 0 < q.leadingCoeff) :
    (p + q).natDegree = max p.natDegree q.natDegree ∧ 0 < (p + q).leadingCoeff := by
  rcases lt_trichotomy p.natDegree q.natDegree with h | h | h
  · rw [natDegree_add_eq_right_of_natDegree_lt h, leadingCoeff_add_of_degree_lt
      (degree_lt_degree h)]
    exact ⟨(max_eq_right h.le).symm, hq⟩
  · have hc : p.leadingCoeff + q.leadingCoeff ≠ 0 := (add_pos hp hq).ne'
    have hdeg : p.degree = q.degree := by
      rw [degree_eq_natDegree (leadingCoeff_ne_zero.mp hp.ne'),
        degree_eq_natDegree (leadingCoeff_ne_zero.mp hq.ne'), h]
    refine ⟨?_, ?_⟩
    · have := degree_add_eq_of_leadingCoeff_add_ne_zero hc
      rw [hdeg, max_self] at this
      rw [natDegree_eq_of_degree_eq this, h, max_self]
    · rw [leadingCoeff_add_of_degree_eq hdeg hc]; exact add_pos hp hq
  · rw [natDegree_add_eq_left_of_natDegree_lt h, leadingCoeff_add_of_degree_lt'
      (degree_lt_degree h)]
    exact ⟨(max_eq_left h.le).symm, hp⟩

/-- The degree of a product is the sum, and the leading coefficient stays positive. -/
theorem natDegree_mul_of_pos (p q : R[X]) (hp : 0 < p.leadingCoeff)
    (hq : 0 < q.leadingCoeff) :
    (p * q).natDegree = p.natDegree + q.natDegree ∧ 0 < (p * q).leadingCoeff := by
  have h : p.leadingCoeff * q.leadingCoeff ≠ 0 := (mul_pos hp hq).ne'
  exact ⟨natDegree_mul' h, by rw [leadingCoeff_mul' h]; exact mul_pos hp hq⟩

/-- **Finite sums.** A nonempty finite sum of polynomials with positive leading
coefficients has positive leading coefficient, and its degree is the largest degree
of a summand. -/
theorem natDegree_sum_of_pos {ι : Type*} (s : Finset ι) (hs : s.Nonempty) (f : ι → R[X])
    (hf : ∀ i ∈ s, 0 < (f i).leadingCoeff) :
    (∑ i ∈ s, f i).natDegree = s.sup' hs (fun i => (f i).natDegree) ∧
      0 < (∑ i ∈ s, f i).leadingCoeff := by
  induction hs using Finset.Nonempty.cons_induction with
  | singleton a => simpa using hf a (by simp)
  | cons a t ha ht ih =>
    have ih' := ih (fun i hi => hf i (Finset.mem_cons_of_mem hi))
    have hfa := hf a (Finset.mem_cons_self a t)
    rw [Finset.sum_cons, Finset.sup'_cons ht]
    obtain ⟨h1, h2⟩ := natDegree_add_of_pos (f a) _ hfa ih'.2
    exact ⟨by rw [h1, ih'.1], h2⟩

/-- **The degree is a map to the max-plus semiring** on polynomials with positive leading
coefficient: sums and products stay in this set, the degree of a sum is the maximum, the degree of a
product is the sum, and the same holds for a finite nonempty family. -/
theorem degree_max_plus_homomorphism (R : Type u) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] :
    (∀ f g : R[X], 0 < f.leadingCoeff → 0 < g.leadingCoeff →
      0 < (f + g).leadingCoeff ∧ (f + g).natDegree = max f.natDegree g.natDegree) ∧
    (∀ f g : R[X], 0 < f.leadingCoeff → 0 < g.leadingCoeff →
      0 < (f * g).leadingCoeff ∧ (f * g).natDegree = f.natDegree + g.natDegree) ∧
    ∀ (ι : Type v) (s : Finset ι) (hs : s.Nonempty) (f : ι → R[X]),
      (∀ i ∈ s, 0 < (f i).leadingCoeff) →
      0 < (∑ i ∈ s, f i).leadingCoeff ∧
        (∑ i ∈ s, f i).natDegree = s.sup' hs fun i => (f i).natDegree :=
  ⟨fun f g hf hg => (natDegree_add_of_pos f g hf hg).symm,
    fun f g hf hg => (natDegree_mul_of_pos f g hf hg).symm,
    fun _ s hs f hf => (natDegree_sum_of_pos s hs f hf).symm⟩

end QOU.LeastAction.DegreeMaxPlus
