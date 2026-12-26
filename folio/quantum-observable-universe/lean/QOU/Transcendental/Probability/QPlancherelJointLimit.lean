import QOU.Transcendental.MathlibExt.LevyContinuity.Multivariate
import QOU.Transcendental.Probability.QPlancherelGaussianVector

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

/-- The vector `((λᵢ - n pᵢ) / √n)_{i < k}`. -/
noncomputable def rowVector (q : ℝ) (k : ℕ) {n : ℕ} (μ : Level n) (i : Fin k) : ℝ :=
  ((μ.1.rowLen i : ℝ) - n * ((1 - q) * q ^ (i : ℕ))) / √n

/-- The law of `((λᵢ - n pᵢ) / √n)_{i < k}` under the q-Plancherel measure. -/
noncomputable def jointLaw {q : ℝ} (h0 : 0 < q) (k n : ℕ) : ProbabilityMeasure (Fin k → ℝ) :=
  ⟨∑ μ : Level n, ENNReal.ofReal (qPlancherel q μ.1) • Measure.dirac (rowVector q k μ), by
    constructor
    simp only [Measure.finset_sum_apply, Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
    rw [← ENNReal.ofReal_sum_of_nonneg fun μ _ => qPlancherel_nonneg h0 μ, sum_qPlancherel h0,
      ENNReal.ofReal_one]⟩

theorem sum_mul_rowVector (q : ℝ) {k n : ℕ} (t : Fin k → ℝ) (μ : Level n) :
    ∑ i, t i * rowVector q k μ i = rowDev q k (extend t) μ / √n := by
  rw [rowDev, ← Fin.sum_univ_eq_sum_range fun i =>
    extend t i * ((μ.1.rowLen i : ℝ) - n * letterWeight q i), sum_div]
  exact sum_congr rfl fun i _ => by rw [extend_coe, rowVector, letterWeight, mul_div_assoc]

theorem integral_exp_jointLaw {q : ℝ} (h0 : 0 < q) {k : ℕ} (n : ℕ) (t : Fin k → ℝ) :
    ∫ y, Complex.exp ((∑ i, t i * y i : ℝ) * Complex.I) ∂(jointLaw h0 k n : Measure (Fin k → ℝ)) =
      ∑ μ : Level n, qPlancherel q μ.1 •
        Complex.exp ((rowDev q k (extend t) μ / √n : ℝ) * Complex.I) := by
  rw [jointLaw, ProbabilityMeasure.coe_mk, integral_finset_sum_measure fun μ _ =>
    (integrable_dirac (by finiteness)).smul_measure ENNReal.ofReal_ne_top]
  refine sum_congr rfl fun μ _ => ?_
  rw [integral_smul_measure, integral_dirac, ENNReal.toReal_ofReal (qPlancherel_nonneg h0 μ),
    sum_mul_rowVector]

/-- **Second order asymptotics of the q-Plancherel measure**: the rescaled rows converge jointly in
law to a Gaussian vector. -/
-- Ref: [feray-meliot2012] Theorem 2
theorem tendsto_jointLaw {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) :
    Tendsto (jointLaw h0 k) atTop (𝓝 (rowGaussian q k)) := by
  refine ProbabilityMeasure.tendsto_of_tendsto_integral_exp fun t => ?_
  simp only [integral_exp_jointLaw]
  rw [integral_exp_rowGaussian h0 h1]
  exact tendsto_mean_exp_rowDev h0 h1 k (extend t)

end QOU.QPlancherelProcess
