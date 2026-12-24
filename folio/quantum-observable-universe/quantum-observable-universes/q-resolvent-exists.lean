import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.BigOperators.GroupWithZero.Action

namespace QOU.QResolventExists

open Finset

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι] [DecidableEq ι]

/-- A Peter–Weyl (isotypic) decomposition: orthogonal idempotents summing to `1`. -/
structure IsotypicDecomp (e : ι → A) : Prop where
  orth : ∀ i j, e i * e j = if i = j then e i else 0
  sum_one : ∑ i, e i = 1

omit [Fintype ι] in
theorem diag_mul {e : ι → A} [Fintype ι] (he : IsotypicDecomp e) (a b : ι → R) :
    (∑ i, a i • e i) * (∑ j, b j • e j) = ∑ i, (a i * b i) • e i := by
  rw [sum_mul]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_sum]
  simp only [smul_mul_smul_comm, he.orth]
  simp

omit [Fintype ι] in
theorem scalar_eq_diag {e : ι → A} [Fintype ι] (he : IsotypicDecomp e) (s : R) :
    algebraMap R A s = ∑ i, s • e i := by
  rw [← Finset.smul_sum (r := s) (f := e) (s := univ), he.sum_one, Algebra.algebraMap_eq_smul_one]

/-- **Existence of the q-resolvent** (Peter–Weyl construction). If the q-Laplacian acts
by `λ i` on the `i`-th isotypic summand and `s` lies outside its spectrum, i.e. every
`s + λ i` is a unit, then `R_q(s) = ∑ (s + λ i)⁻¹ π_i` is a two-sided inverse of
`s + Δ_q`. -/
theorem q_resolvent_exists {e : ι → A} (he : IsotypicDecomp e) (lam : ι → R) (s : R)
    (hs : ∀ i, IsUnit (s + lam i)) :
    ∃ Rq : A, (algebraMap R A s + ∑ i, lam i • e i) * Rq = 1 ∧
      Rq * (algebraMap R A s + ∑ i, lam i • e i) = 1 := by
  choose u hu using hs
  have hL : algebraMap R A s + ∑ i, lam i • e i = ∑ i, (s + lam i) • e i := by
    rw [scalar_eq_diag he, ← sum_add_distrib]; simp [add_smul]
  refine ⟨∑ i, (↑(u i)⁻¹ : R) • e i, ?_, ?_⟩
  · rw [hL, diag_mul he, ← he.sum_one]
    refine sum_congr rfl fun i _ => ?_
    rw [← hu i, Units.mul_inv, one_smul]
  · rw [hL, diag_mul he, ← he.sum_one]
    refine sum_congr rfl fun i _ => ?_
    rw [← hu i, Units.inv_mul, one_smul]

end QOU.QResolventExists
