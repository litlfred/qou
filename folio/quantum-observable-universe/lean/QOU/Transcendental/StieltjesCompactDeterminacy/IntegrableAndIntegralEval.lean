import QOU.Transcendental.StieltjesCompactDeterminacy.MeasureIoiEqZeroOfMomentBound
import QOU.Transcendental.FrechetShohat
import Mathlib.Topology.ContinuousMap.Weierstrass
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `StieltjesCompactDeterminacy`, step 4 of 10: `integrable_and_integral_eval`

Split from `QOU.Transcendental.StieltjesCompactDeterminacy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integrable_and_integral_eval
-/

namespace QOU.MathlibExt.StieltjesCompactDeterminacy
open MeasureTheory Filter Topology Set
open QOU.MathlibExt.FrechetShohat

/-- Integral of a polynomial against a measure with integrable monomials,
expressed through the monomial integrals. -/
lemma integrable_and_integral_eval {μ : Measure ℝ}
    (hint : ∀ k : ℕ, Integrable (fun s : ℝ => s ^ k) μ) (p : Polynomial ℝ) :
    Integrable (fun s => p.eval s) μ ∧
      ∫ s, p.eval s ∂μ = ∑ i ∈ Finset.range (p.natDegree + 1),
        p.coeff i * ∫ s, s ^ i ∂μ := by
  have hfun : (fun s => p.eval s)
      = fun s => ∑ i ∈ Finset.range (p.natDegree + 1), p.coeff i * s ^ i := by
    funext s; exact Polynomial.eval_eq_sum_range s
  have hi : ∀ i ∈ Finset.range (p.natDegree + 1),
      Integrable (fun s : ℝ => p.coeff i * s ^ i) μ :=
    fun i _ => (hint i).const_mul _
  rw [hfun]
  refine ⟨integrable_finset_sum _ hi, ?_⟩
  rw [integral_finset_sum _ hi]
  refine Finset.sum_congr rfl fun i _ => ?_
  exact integral_const_mul _ _
end QOU.MathlibExt.StieltjesCompactDeterminacy
