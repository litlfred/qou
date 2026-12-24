import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.IntegralEvalEq

/-!
# `QCltMarkovSpectralMeasure`, step 11 of 21: `specWeight_nonneg_of_law`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 specWeight_nonneg_of_law
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders
section Necessity
variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ) {s : A} {Λ : Finset ℝ}

/-- **Necessity of positivity.** If `Π_{λ∈Λ}(s − λ) = 0` and some measure `μ` represents the
moments `φ(s^k)` (with every `x^k` integrable), then every spectral weight is `≥ 0`. So the
positivity hypothesis of §3 is not an extra assumption: it is equivalent to the existence of
a representing law. -/
theorem specWeight_nonneg_of_law (hann : aeval s (Lagrange.nodal Λ id) = 0) (μ : Measure ℝ)
    (hint : ∀ k : ℕ, Integrable (fun x => x ^ k) μ)
    (hmom : ∀ k : ℕ, ∫ x, x ^ k ∂μ = φ (s ^ k)) {l : ℝ} (hl : l ∈ Λ) :
    0 ≤ specWeight φ s Λ l := by
  set q := Lagrange.basis Λ id l
  have h := (integral_eval_eq φ μ hint hmom (q * q)).2
  rw [phi_aeval φ hann] at h
  have hsum : ∑ l' ∈ Λ, specWeight φ s Λ l' * (q * q).eval l' = specWeight φ s Λ l := by
    rw [sum_eq_single l]
    · rw [eval_mul, show q.eval l = 1 from Lagrange.eval_basis_self (v := id) (Set.injOn_id _) hl]
      ring
    · intro b hb hbl
      rw [eval_mul, show q.eval b = 0 from Lagrange.eval_basis_of_ne (v := id) (Ne.symm hbl) hb]
      ring
    · intro h'; exact absurd hl h'
  rw [← hsum, ← h]
  exact integral_nonneg fun x => by rw [eval_mul]; exact mul_self_nonneg _

end Necessity
end QOU.Observations.QCltMarkovSpectralMeasure
