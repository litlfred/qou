import QOU.Transcendental.MathlibExt.LevyContinuity
import QOU.Transcendental.Probability.QPlancherelCharFun
import QOU.Transcendental.Probability.QPlancherelGaussianVector
import QOU.Transcendental.Probability.QPlancherelJointLaw

/-!
# Second order asymptotics of the q-Plancherel measure

Let `0 < q < 1` and let `λ` have law `M_{n,q}`. For every `k`, the vector
`((λᵢ - n (1 - q) qⁱ) / √n)_{i < k}` converges in law to the centred Gaussian vector with covariance
`δᵢⱼ pᵢ - pᵢ pⱼ`, `pᵢ = (1 - q) qⁱ`. This is Theorem 2 of Féray and Méliot, with rows numbered
from `0`.

Archimedean step: T3 tendsto_jointLaw

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
Theorem 2.
-/

set_option autoImplicit false

open Finset Filter Topology MeasureTheory QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- **Second order asymptotics of the q-Plancherel measure**: the rescaled rows converge jointly in
law to a Gaussian vector.

Cited result: arxiv-1001.2180v2#theorem:2 -/
-- Ref: [feray-meliot2012] Theorem 2
theorem tendsto_jointLaw {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) :
    Tendsto (jointLaw h0 k) atTop (𝓝 (rowGaussian q k)) := by
  refine ProbabilityMeasure.tendsto_of_tendsto_integral_exp fun t => ?_
  simp only [integral_exp_jointLaw]
  rw [integral_exp_rowGaussian h0 h1]
  exact tendsto_mean_exp_rowDev h0 h1 k (extend t)

end QOU.QPlancherelProcess
