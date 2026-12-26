import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# No higher term of the quantum dilogarithm respects the five-term relation

The logarithm of the quantum dilogarithm at shape `x` expands in `t = log q` as `Li₂(x)/t`, then a multiple of `log (1 − x)`, then terms
`t ^ (2k−1) · Li_(2−2k)(x)`. Each function `Li_(−m)(x)` is a polynomial in `w = 1/(1 − x)`. A mass that does not depend on the triangulation
must respect Suslin's five-term relation

  `f(x) − f(y) + f(y/x) − f((1 − x⁻¹)/(1 − y⁻¹)) + f((1 − x)/(1 − y)) = 0`.

Let `x` approach `1`, with `1 − x = e` small and `y` fixed. The other four shapes keep away from `1`, so four of the five values stay
regular, and the relation makes the fifth regular too (`regular_of_fiveTerm`). A nonzero polynomial in `1/e` is not regular, so no nonzero
polynomial in `w` satisfies the relation (`polynomial_eq_zero_of_fiveTerm`). The logarithm fails in the same way: the order of vanishing of
`1 − x` is one at the first shape and zero at the others (`order_coeff_eq_zero_of_fiveTerm`).

So a linear readout of the expansion that respects the relation sees the first term only: it is a multiple of the residue. "Regular" is
membership in a subring `S`, and "small" is divisibility by `e`, so no limit is taken. No measured value enters.

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-/

namespace QOU.MassTheory.FiveTermPoleExclusion

open Polynomial Finset

/-- **Four regular values force the fifth.** -/
theorem regular_of_fiveTerm {G : Type*} [AddCommGroup G] (H : AddSubgroup G) {a₁ a₂ a₃ a₄ a₅ : G}
    (h : a₁ - a₂ + a₃ - a₄ + a₅ = 0) (h₂ : a₂ ∈ H) (h₃ : a₃ ∈ H) (h₄ : a₄ ∈ H) (h₅ : a₅ ∈ H) : a₁ ∈ H := by
  have e : a₁ = a₂ - a₃ + a₄ - a₅ := by
    rw [← sub_eq_zero, ← h]
    abel
  rw [e]
  exact H.sub_mem (H.add_mem (H.sub_mem h₂ h₃) h₄) h₅

section Ring

variable {R : Type*} [CommRing R]

/-- The five shapes, through `w = 1/(1 − z)`. With `1 − x = e` and `r (x − y) = 1`, the values of `1 − z` at the last three shapes are
`(x − y)/x`, `(y − x)/(x (y − 1))` and `(x − y)/(1 − y)`. Their inverses, written without fractions, are the last three products. -/
theorem shape_inverses {x y r : R} (hr : r * (x - y) = 1) :
    (x - y) * (x * r) = x ∧ (x - y) * (x * (1 - y) * r) = x * (1 - y) ∧ (x - y) * ((1 - y) * r) = 1 - y :=
  ⟨by linear_combination x * hr, by linear_combination x * (1 - y) * hr, by linear_combination (1 - y) * hr⟩

/-- A polynomial in `w`, where `w e = 1`, whose value is regular has leading coefficient divisible by `e`. -/
theorem leadingCoeff_dvd (S : Subring R) {e w : R} (he : e ∈ S) (hw : w * e = 1) {Q : R[X]} (hQ : ∀ i, Q.coeff i ∈ S)
    (hd : 1 ≤ Q.natDegree) (hreg : Q.eval w ∈ S) : ∃ s ∈ S, Q.leadingCoeff = e * s := by
  obtain ⟨d, hd'⟩ : ∃ d, Q.natDegree = d + 1 := ⟨Q.natDegree - 1, by omega⟩
  have hpow : ∀ i j, i ≤ j → w ^ i * e ^ j = e ^ (j - i) := by
    intro i j hij
    rw [← Nat.add_sub_cancel' hij, pow_add, ← mul_assoc, ← mul_pow, hw, one_pow, one_mul, Nat.add_sub_cancel_left]
  have key : Q.eval w * e ^ (d + 1) = Q.leadingCoeff + e * ∑ i ∈ range (d + 1), Q.coeff i * e ^ (d - i) := by
    rw [eval_eq_sum_range, hd', sum_range_succ, add_mul, sum_mul, mul_sum, mul_assoc, hpow _ _ le_rfl, Nat.sub_self, pow_zero,
      mul_one, leadingCoeff, hd', add_comm]
    congr 1
    refine sum_congr rfl fun i hi => ?_
    have hi' : i ≤ d := Nat.lt_succ_iff.mp (mem_range.mp hi)
    rw [mul_assoc, hpow i (d + 1) (by omega), Nat.succ_sub hi', pow_succ]
    ring
  refine ⟨Q.eval w * e ^ d - ∑ i ∈ range (d + 1), Q.coeff i * e ^ (d - i), ?_, ?_⟩
  · exact S.sub_mem (S.mul_mem hreg (S.pow_mem he _)) (S.sum_mem fun i _ => S.mul_mem (hQ i) (S.pow_mem he _))
  · linear_combination -key

theorem eval_mem (S : Subring R) {Q : R[X]} (hQ : ∀ i, Q.coeff i ∈ S) {z : R} (hz : z ∈ S) : Q.eval z ∈ S := by
  rw [eval_eq_sum_range]
  exact S.sum_mem fun i _ => S.mul_mem (hQ i) (S.pow_mem hz _)

/-- **No nonzero polynomial in `1/(1 − z)` respects the five-term relation.** `S` is the ring of regular elements, `e = 1 − x ∈ S` is
small with inverse `w` outside `S`, `y` is fixed with `1 − y` and `x − y` invertible in `S`, and `C` holds the constants: no nonzero
constant is a multiple of `e`. One instance of the relation is enough. -/
theorem polynomial_eq_zero_of_fiveTerm (S C : Subring R) (hCS : C ≤ S) {e w y v r : R} (he : e ∈ S) (hw : w * e = 1)
    (hsmall : ∀ c ∈ C, ∀ s ∈ S, c = e * s → c = 0) (hy : y ∈ S) (hv : v ∈ S) (hr : r ∈ S)
    {Q : R[X]} (hQ : ∀ i, Q.coeff i ∈ C)
    (h : Q.eval w - Q.eval v + Q.eval ((1 - e) * r) - Q.eval ((1 - e) * (1 - y) * r) + Q.eval ((1 - y) * r) = 0) : Q = 0 := by
  have hQS : ∀ i, Q.coeff i ∈ S := fun i => hCS (hQ i)
  have hx : 1 - e ∈ S := S.sub_mem S.one_mem he
  have hy' : 1 - y ∈ S := S.sub_mem S.one_mem hy
  have hreg : Q.eval w ∈ S := regular_of_fiveTerm S.toAddSubgroup h (eval_mem S hQS hv)
    (eval_mem S hQS (S.mul_mem hx hr)) (eval_mem S hQS (S.mul_mem (S.mul_mem hx hy') hr)) (eval_mem S hQS (S.mul_mem hy' hr))
  rcases Nat.eq_zero_or_pos Q.natDegree with h0 | hpos
  · rw [eq_C_of_natDegree_eq_zero h0] at h ⊢
    simp only [eval_C, sub_self, zero_add] at h
    rw [show Q.coeff 0 = 0 by linear_combination h, map_zero]
  · obtain ⟨s, hs, hl⟩ := leadingCoeff_dvd S he hw hQS hpos hreg
    exact leadingCoeff_eq_zero.mp (hsmall _ (hQ _) s hs hl)

/-- **The logarithm fails too.** Let `ord` record the order of `1 − z` at the five shapes: one at the first, where `1 − x = e`, and zero at
the others. A multiple `a · ord` respects the relation only if `a = 0`. -/
theorem order_coeff_eq_zero_of_fiveTerm {a : R} {n₁ n₂ n₃ n₄ n₅ : ℤ} (h₁ : n₁ = 1) (h₂ : n₂ = 0) (h₃ : n₃ = 0) (h₄ : n₄ = 0)
    (h₅ : n₅ = 0) (h : a * n₁ - a * n₂ + a * n₃ - a * n₄ + a * n₅ = 0) : a = 0 := by
  subst h₁ h₂ h₃ h₄ h₅
  simpa using h

end Ring

end QOU.MassTheory.FiveTermPoleExclusion
