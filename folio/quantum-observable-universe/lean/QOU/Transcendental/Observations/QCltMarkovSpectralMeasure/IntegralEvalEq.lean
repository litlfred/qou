import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.SpecMeasureCumulant

/-!
# `QCltMarkovSpectralMeasure`, step 10 of 21: `integral_eval_eq`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 integral_eval_eq
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders

/-! ## 4. Necessity: any representing law forces nonnegative spectral weights -/

section Necessity

variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ) {s : A} {Λ : Finset ℝ}

/-- If a measure has all polynomial moments and they agree with `φ(s^k)`, then integrating
any polynomial agrees with `φ` applied to it at `s`. -/
theorem integral_eval_eq (μ : Measure ℝ) (hint : ∀ k : ℕ, Integrable (fun x => x ^ k) μ)
    (hmom : ∀ k : ℕ, ∫ x, x ^ k ∂μ = φ (s ^ k)) (f : ℝ[X]) :
    Integrable (fun x => f.eval x) μ ∧ ∫ x, f.eval x ∂μ = φ (aeval s f) := by
  induction f using Polynomial.induction_on' with
  | add p q hp hq =>
    refine ⟨by simpa [eval_add, Pi.add_def] using hp.1.add hq.1, ?_⟩
    simp only [eval_add, map_add]
    rw [integral_add hp.1 hq.1, hp.2, hq.2]
  | monomial k a =>
    refine ⟨by simpa [eval_monomial] using (hint k).const_mul a, ?_⟩
    simp only [eval_monomial, aeval_monomial]
    rw [integral_const_mul, hmom k, ← Algebra.smul_def, map_smul, smul_eq_mul]

end Necessity
end QOU.Observations.QCltMarkovSpectralMeasure
