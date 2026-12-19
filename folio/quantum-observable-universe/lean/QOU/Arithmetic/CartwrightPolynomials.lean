/-
Adapted from Mathlib `Mathlib/Analysis/Real/Pi/Irrational.lean`
(Copyright (c) 2022 Bhavik Mehta, Apache 2.0); the proofs there are private.
-/
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Monomial
import Mathlib.Tactic

/-!
# Cartwright's integer polynomials, in the variable `θ²`

The algebraic half of the proof that `π²` is irrational
(`QOU.Transcendental.Analysis.PiSqIrrational`): the two integer polynomials, a degree bound, and the
denominator-clearing lemma, over any characteristic-zero field.
-/

open Polynomial

noncomputable section

namespace QOU.Arithmetic.CartwrightPolynomials

/-- The sine polynomial, in the variable `θ²`. -/
def sinPolySq : ℕ → ℤ[X]
  | 0 => C 2
  | 1 => C 4
  | (n+2) => ((2 : ℤ) * (2 * n + 3)) • sinPolySq (n + 1) + monomial 1 (-4) * sinPolySq n

/-- The cosine polynomial divided by `θ`, in the variable `θ²`. -/
def cosPolySq : ℕ → ℤ[X]
  | 0 => 0
  | 1 => C (-4)
  | (n+2) => ((2 : ℤ) * (2 * n + 3)) • cosPolySq (n + 1) + monomial 1 (-4) * cosPolySq n

lemma sinPolySq_natDegree_le : ∀ n : ℕ, (sinPolySq n).natDegree ≤ n
  | 0 => by simp [sinPolySq]
  | 1 => by simp only [natDegree_C, zero_le', sinPolySq]
  | n + 2 => by
      rw [sinPolySq]
      refine natDegree_add_le_of_degree_le ((natDegree_smul_le _ _).trans ?_) ?_
      · exact (sinPolySq_natDegree_le (n + 1)).trans (by omega)
      refine natDegree_mul_le.trans ?_
      have := sinPolySq_natDegree_le n
      have h1 : (monomial 1 (-4 : ℤ)).natDegree ≤ 1 := natDegree_monomial_le _
      omega

/-- Clearing denominators, division-free: if `b·x = a` with `a b : ℤ` and `p` has degree at most
`k`, then `p(x)·bᵏ` is an integer. -/
lemma is_integer {K : Type*} [CommRing K] {p : ℤ[X]} (a b : ℤ) {k : ℕ} (hp : p.natDegree ≤ k)
    {x : K} (hx : (b : K) * x = a) :
    ∃ z : ℤ, p.eval₂ (Int.castRingHom K) x * (b : K) ^ k = z := by
  refine ⟨∑ i ∈ p.support, p.coeff i * a ^ i * b ^ (k - i), ?_⟩
  conv => lhs; rw [← sum_monomial_eq p]
  rw [eval₂_sum, sum, Finset.sum_mul, Int.cast_sum]
  refine Finset.sum_congr rfl (fun i hi => ?_)
  have ik := (le_natDegree_of_mem_supp i hi).trans hp
  simp only [eval₂_monomial, eq_intCast, Int.cast_mul, Int.cast_pow]
  rw [← hx, ← Nat.sub_add_cancel ik, pow_add]
  simp only [Nat.add_sub_cancel]
  ring

end QOU.Arithmetic.CartwrightPolynomials
end
