import QOU.Transcendental.Probability.QPlancherelGaussianMarginals
import QOU.Transcendental.Probability.QPlancherelJointLimit

/-!
# Linear combinations of the rescaled rows

Let `0 < q < 1`, let `λ` have law `M_{n,q}`, and write `pᵢ = (1 - q) qⁱ`. The law of
`∑ᵢ tᵢ (λᵢ - n pᵢ) / √n` converges weakly to the centred Gaussian law of variance
`∑ᵢⱼ tᵢ tⱼ (δᵢⱼ pᵢ - pᵢ pⱼ)` (`rowVar_eq_sum`). For `t` a basis vector this is the central limit
theorem for one row, with variance `pᵢ (1 - pᵢ)`.

Archimedean step: T3 tendsto_map_jointLaw

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
Theorem 2.
-/

set_option autoImplicit false

open Finset Filter Topology MeasureTheory ProbabilityTheory QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- **Central limit theorem for a linear combination of rows.** -/
-- Ref: [feray-meliot2012] Theorem 2
theorem tendsto_map_jointLaw {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {k : ℕ} (t : Fin k → ℝ) :
    Tendsto (fun n => (jointLaw h0 k n).map (f := fun y : Fin k → ℝ => ∑ i, t i * y i)
        (Continuous.measurable (by fun_prop)).aemeasurable) atTop
      (𝓝 ⟨gaussianReal 0 (rowVar q k (extend t)).toNNReal, inferInstance⟩) := by
  have hc : Continuous fun y : Fin k → ℝ => ∑ i, t i * y i := by fun_prop
  refine (ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _
    (tendsto_jointLaw h0 h1 k) hc).trans (le_of_eq (congrArg _ (Subtype.ext ?_)))
  exact map_rowGaussian h0 h1 t

end QOU.QPlancherelProcess
