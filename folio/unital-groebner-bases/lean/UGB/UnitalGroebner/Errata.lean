import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Module
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.RingTheory.Ideal.Span

/-!
# Errata of *Unital Gröbner bases*, formalised

The editorial notes of the folio `unital-groebner-bases` (Leitner–Pawloski, arXiv:math/0409565v2)
that carry mathematics, stated and proved over an arbitrary commutative ring `R` with the leading
coefficients units of `R`, as in the paper.

* Proof of Proposition 7, note (b): the decomposition uses `c₁a₁ + ⋯ + cₙaₙ = 0` (the
  coefficient of `α` in `f`), not `Σ cᵢ = 0` as printed. `sum_eq_telescope` is the identity
  of the displayed computation for every `n`, and `sum_eq_sPoly_combination` is Proposition 7's
  conclusion under the corrected hypothesis. Leading monomials are not tracked here: this is the
  algebra of the proof, in any `R`-module.
* Theorem 2, note (c): `theorem2_literal_reading_not_direct`.
* Proof of Lemma 6, note (c): the coefficient of `u_{k₁} g_{γ_{k₁}} v_{k₁}` is
  `λ_{k₁} + λ_{k₂} c_{k₂}/c_{k₁}` (`generatorChoice_coeff`).

-- Ref: [leitnerpawloski2004] F. Leitner, R. Pawloski, arXiv:math/0409565v2, Prop. 7, Lemma 6.
-/

namespace UGB.UnitalGroebner.Errata

open Finset

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

/-- The normalised element `aᵢ⁻¹ fᵢ`. -/
def normed (a : ℕ → Rˣ) (f : ℕ → M) (i : ℕ) : M := (↑(a i)⁻¹ : R) • f i

/-- The S-polynomial `S_{i,i+1} = aᵢ⁻¹ fᵢ − a_{i+1}⁻¹ f_{i+1}`. -/
def sPoly (a : ℕ → Rˣ) (f : ℕ → M) (i : ℕ) : M := normed a f i - normed a f (i + 1)

/-- The partialSum sums `Pᵢ = c₀a₀ + ⋯ + cᵢaᵢ`. -/
def partialSum (a : ℕ → Rˣ) (c : ℕ → R) (i : ℕ) : R := ∑ j ∈ range (i + 1), c j * a j

/-- The telescoping identity of the proof of Proposition 7 (Abel summation):
`Σ_{i ≤ n} cᵢ fᵢ = Σ_{i < n} Pᵢ S_{i,i+1} + Pₙ aₙ⁻¹ fₙ`. -/
theorem sum_eq_telescope (a : ℕ → Rˣ) (c : ℕ → R) (f : ℕ → M) (n : ℕ) :
    ∑ i ∈ range (n + 1), c i • f i =
      ∑ i ∈ range n, partialSum a c i • sPoly a f i + partialSum a c n • normed a f n := by
  induction n with
  | zero =>
    simp only [zero_add, range_one, sum_singleton, range_zero, sum_empty, partialSum, normed]
    rw [smul_smul, mul_assoc, Units.mul_inv, mul_one]
  | succ n ih =>
    rw [sum_range_succ, ih, sum_range_succ]
    have hP : partialSum a c (n + 1) = partialSum a c n + c (n + 1) * a (n + 1) := by
      simp [partialSum, sum_range_succ]
    have hf : c (n + 1) • f (n + 1) = (c (n + 1) * a (n + 1)) • normed a f (n + 1) := by
      rw [normed, smul_smul, mul_assoc, Units.mul_inv, mul_one]
    rw [hP, hf, sPoly]
    module

/-- **Proposition 7, with the hypothesis of note (b).** If `c₀a₀ + ⋯ + cₙaₙ = 0`, then
`Σ cᵢ fᵢ = Σ_{i < n} Pᵢ S_{i,i+1}`. -/
theorem sum_eq_sPoly_combination (a : ℕ → Rˣ) (c : ℕ → R) (f : ℕ → M) (n : ℕ)
    (hcancel : ∑ i ∈ range (n + 1), c i * a i = 0) :
    ∑ i ∈ range (n + 1), c i • f i = ∑ i ∈ range n, partialSum a c i • sPoly a f i := by
  rw [sum_eq_telescope, show partialSum a c n = 0 from hcancel, zero_smul, add_zero]

/-- **Lemma 6, note (c).** With `S := λ₂ (c₂/c₁) x₁ − λ₂ x₂` (where `xᵢ = u_{kᵢ} g_{γ_{kᵢ}} v_{kᵢ}`),
`λ₁ x₁ + λ₂ x₂ = (λ₁ + λ₂ c₂/c₁) x₁ − S`. The paper prints the coefficient `λ₁ − λ₂ c₂/c₁`. -/
theorem generatorChoice_coeff (l₁ l₂ c₂ : R) (c₁ : Rˣ) (x₁ x₂ : M) :
    l₁ • x₁ + l₂ • x₂ =
      (l₁ + l₂ * (c₂ * ↑c₁⁻¹)) • x₁ - ((l₂ * (c₂ * ↑c₁⁻¹)) • x₁ - l₂ • x₂) := by
  module

/-- **Theorem 2, note (c).** Read literally ("monomials that are not leading monomials of members
of `𝒢`"), Theorem 2.2 fails: for `𝒢 = {x}` in `R[x]`, the monomial `x²` is not `x`, yet it lies in
`I = (x)`, so `I` meets the span of the remaining monomials. -/
theorem theorem2_literal_reading_not_direct [Nontrivial R] :
    (Polynomial.X ^ 2 : Polynomial R) ∈ Ideal.span {Polynomial.X} ∧
      (Polynomial.X ^ 2 : Polynomial R) ≠ Polynomial.X ∧
      (Polynomial.X ^ 2 : Polynomial R) ≠ 0 := by
  have c2 : (Polynomial.X ^ 2 : Polynomial R).coeff 2 = 1 := by simp [Polynomial.coeff_X_pow]
  refine ⟨?_, ?_, ?_⟩
  · rw [pow_two]; exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)
  · intro h
    have := c2; rw [h, Polynomial.coeff_X] at this
    simp at this
  · intro h
    have := c2; rw [h, Polynomial.coeff_zero] at this
    exact zero_ne_one this

end UGB.UnitalGroebner.Errata
