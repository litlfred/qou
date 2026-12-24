import QOU.Confinement.TwistBlockConstraints
import Mathlib.RingTheory.Idempotents

/-!
# Functional calculus on complete orthogonal idempotents

Over a commutative ring `R`, let `A` be an `R`-algebra with a complete family of pairwise
orthogonal idempotents `e i`, and let `Δ = ∑ i, μ i • e i`. Then:

* `mul_idem_of_eq_sum` — `Δ * e i = μ i • e i`: each `e i` is an eigenvector of `Δ`;
* `aeval_eq_sum_of_eq_sum` — for any polynomial `p`, `p(Δ) = ∑ i, p(μ i) • e i`
  (through `TwistBlockConstraints.twist_projector`);
* `truncated_series_eq_sum` — for any coefficient sequence `a : ℕ → R` and any `N`,
  `∑_{n ≤ N} a n • Δ^n = ∑ i, (∑_{n ≤ N} a n * μ i ^ n) • e i`.

The last statement is the truncated heat series acting blockwise. No factorial is divided:
the caller supplies the coefficients `a n` already in divided-power form (`a n = t^[n]`, the
`n`-th divided power of the time parameter), so the statement stays inside the ring `R`.
-/

set_option autoImplicit false

namespace QOU.IdempotentFunctionalCalculus

open Finset Polynomial

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι]

/-- **Each block idempotent is an eigenvector of `Δ = ∑ μ_i e_i`.** -/
theorem mul_idem_of_eq_sum {e : ι → A} (he : CompleteOrthogonalIdempotents e) (μ : ι → R)
    {Δ : A} (hΔ : Δ = ∑ i, μ i • e i) (i : ι) : Δ * e i = μ i • e i := by
  rw [hΔ, Finset.sum_mul, Finset.sum_eq_single i]
  · rw [smul_mul_assoc, (he.idem i).eq]
  · intro j _ hji
    rw [smul_mul_assoc, he.ortho hji, smul_zero]
  · intro h; exact absurd (mem_univ i) h

/-- **A polynomial in `Δ` is the sum of its values on the blocks:** `p(Δ) = ∑ p(μ_i) e_i`. -/
theorem aeval_eq_sum_of_eq_sum {e : ι → A} (he : CompleteOrthogonalIdempotents e) (μ : ι → R)
    {Δ : A} (hΔ : Δ = ∑ i, μ i • e i) (p : R[X]) :
    aeval Δ p = ∑ i, p.eval (μ i) • e i :=
  QOU.TwistBlockConstraints.twist_projector Δ e μ (mul_idem_of_eq_sum he μ hΔ) he.complete p

/-- **The truncated series acts blockwise.** For any coefficients `a : ℕ → R`,
`∑_{n ≤ N} a n • Δ^n = ∑ i, (∑_{n ≤ N} a n * μ i ^ n) • e i`. With `a n` the divided powers
of the time parameter this is the truncated heat kernel, with no factorial division. -/
theorem truncated_series_eq_sum {e : ι → A} (he : CompleteOrthogonalIdempotents e)
    (μ : ι → R) {Δ : A} (hΔ : Δ = ∑ i, μ i • e i) (a : ℕ → R) (N : ℕ) :
    ∑ n ∈ range (N + 1), a n • Δ ^ n =
      ∑ i, (∑ n ∈ range (N + 1), a n * μ i ^ n) • e i := by
  have h := aeval_eq_sum_of_eq_sum he μ hΔ (∑ n ∈ range (N + 1), Polynomial.C (a n) * X ^ n)
  simp only [map_sum, map_mul, aeval_C, aeval_X_pow, eval_finset_sum, eval_mul, eval_C,
    eval_pow, eval_X] at h
  rw [← h]
  refine Finset.sum_congr rfl (fun n _ => ?_)
  rw [Algebra.smul_def]

/-- The statement of the proposition: the three parts together. -/
theorem blockwise_functional_calculus {e : ι → A} (he : CompleteOrthogonalIdempotents e)
    (μ : ι → R) {Δ : A} (hΔ : Δ = ∑ i, μ i • e i) :
    (∀ i, Δ * e i = μ i • e i) ∧
    (∀ p : R[X], aeval Δ p = ∑ i, p.eval (μ i) • e i) ∧
    ∀ (a : ℕ → R) (N : ℕ), ∑ n ∈ range (N + 1), a n • Δ ^ n =
      ∑ i, (∑ n ∈ range (N + 1), a n * μ i ^ n) • e i :=
  ⟨mul_idem_of_eq_sum he μ hΔ, aeval_eq_sum_of_eq_sum he μ hΔ,
    truncated_series_eq_sum he μ hΔ⟩

end QOU.IdempotentFunctionalCalculus
