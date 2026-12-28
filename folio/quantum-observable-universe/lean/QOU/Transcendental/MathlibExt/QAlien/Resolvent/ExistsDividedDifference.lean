import Mathlib.Analysis.Calculus.Deriv.ZPow
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.LinearAlgebra.Eigenspace.Minpoly


/-!
# `exists_dividedDifference`

A step of `Resolvent`.

Archimedean step: T1 exists_dividedDifference
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set Metric Filter Topology Polynomial

variable {H : Type*} [NormedAddCommGroup H] [NormedSpace ℂ H]

/-- The divided difference of `f` at a scalar and at the operator `M`. -/
theorem exists_dividedDifference (M : H →L[ℂ] H) (f : ℂ[X]) : ∃ Q : ℂ → H →L[ℂ] H,
    Differentiable ℂ Q ∧ (∀ ρ, Q ρ * (ρ • 1 - M) = f.eval ρ • 1 - aeval M f) ∧
      ∀ ρ, (ρ • 1 - M) * Q ρ = f.eval ρ • 1 - aeval M f := by
  induction f using Polynomial.induction_on' with
  | add f g hf hg =>
    obtain ⟨Q, h1, h2, h3⟩ := hf
    obtain ⟨Q', h1', h2', h3'⟩ := hg
    refine ⟨fun ρ => Q ρ + Q' ρ, h1.add h1', fun ρ => ?_, fun ρ => ?_⟩
    · rw [add_mul, h2, h2', eval_add, map_add, add_smul]; abel
    · rw [mul_add, h3, h3', eval_add, map_add, add_smul]; abel
  | monomial n a =>
    have hc : ∀ ρ : ℂ, Commute (ρ • (1 : H →L[ℂ] H)) M := fun ρ => (Commute.one_left M).smul_left ρ
    have he : ∀ ρ : ℂ, a • ((ρ • (1 : H →L[ℂ] H)) ^ n - M ^ n) =
        (monomial n a).eval ρ • 1 - aeval M (monomial n a) := fun ρ => by
      rw [eval_monomial, aeval_monomial, smul_sub, smul_pow, one_pow, smul_smul,
        Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
    refine ⟨fun ρ => a • ∑ i ∈ Finset.range n, (ρ • (1 : H →L[ℂ] H)) ^ i * M ^ (n - 1 - i), ?_,
      fun ρ => ?_, fun ρ => ?_⟩
    · simp only [smul_pow, one_pow]
      fun_prop
    · rw [smul_mul_assoc, (hc ρ).geom_sum₂_mul, he]
    · rw [mul_smul_comm, (hc ρ).mul_geom_sum₂, he]

end MathlibExt.QAlien
