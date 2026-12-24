import QOU.Transcendental.MassTheory.SWGaussianLogNormalMoments.IntegralExpNatMulSwGaussian

/-!
# `SWGaussianLogNormalMoments`, step 2 of 3: `integral_pow_swLogNormal`

Split from `QOU.Transcendental.MassTheory.SWGaussianLogNormalMoments` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SWGaussianLogNormalMoments.lean`.

Archimedean step: T3 integral_pow_swLogNormal
-/

open MeasureTheory ProbabilityTheory Real
namespace QOU.Archimedean.SWGaussianLogNormalMoments

open QOU.Archimedean.SWJacksonMomentFactorization (pPoch balancedNormalizer_eq_gauss_mul_jackson)
open QOU.Archimedean.BalancedMomentConfluence (balancedNormalizer)

/-- **`G_k` is a moment sequence.** The `k`-th moment of the log-normal `LN(−L/2, L)`,
`L = log v`, is `v^{C(k,2)} = v^{k(k−1)/2}`. -/
theorem integral_pow_swLogNormal (v : ℝ) (hv : 1 ≤ v) (k : ℕ) :
    ∫ y, y ^ k ∂(swLogNormal v hv) = v ^ (k.choose 2) := by
  rw [swLogNormal, integral_map measurable_exp.aemeasurable
    (continuous_pow k).aestronglyMeasurable]
  simp_rw [← exp_nat_mul]
  exact integral_exp_nat_mul_swGaussian v hv k

end QOU.Archimedean.SWGaussianLogNormalMoments
