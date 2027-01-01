import Mathlib.Probability.Distributions.Gaussian.Real
import QOU.MassTheory.SWJacksonMomentFactorization

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `SWGaussianLogNormalMoments`, step 1 of 3: `integral_exp_nat_mul_swGaussian`

Split from `QOU.Transcendental.MassTheory.SWGaussianLogNormalMoments` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SWGaussianLogNormalMoments.lean`.

Archimedean step: T3 integral_exp_nat_mul_swGaussian
-/

open MeasureTheory ProbabilityTheory Real
namespace QOU.Archimedean.SWGaussianLogNormalMoments

open QOU.Archimedean.SWJacksonMomentFactorization (pPoch balancedNormalizer_eq_gauss_mul_jackson)
open QOU.Archimedean.BalancedMomentConfluence (balancedNormalizer)

/-- The normal law `N(−L/2, L)` with `L = log v`, for `1 ≤ v`. -/
noncomputable def swGaussian (v : ℝ) (hv : 1 ≤ v) : Measure ℝ :=
  gaussianReal (-(log v) / 2) ⟨log v, log_nonneg hv⟩

/-- The log-normal law `LN(−L/2, L)`, `L = log v`: the push-forward of `swGaussian` by `exp`. -/
noncomputable def swLogNormal (v : ℝ) (hv : 1 ≤ v) : Measure ℝ :=
  (swGaussian v hv).map exp

/-- `E[e^{kX}] = v^{C(k,2)}` for `X ~ N(−L/2, L)`, `L = log v`. -/
theorem integral_exp_nat_mul_swGaussian (v : ℝ) (hv : 1 ≤ v) (k : ℕ) :
    ∫ x, exp (k * x) ∂(swGaussian v hv) = v ^ (k.choose 2) := by
  have h := congrFun (mgf_id_gaussianReal (μ := -(log v) / 2) (v := ⟨log v, log_nonneg hv⟩))
    (k : ℝ)
  simp only [mgf, id] at h
  rw [swGaussian, h]
  have hv0 : 0 < v := lt_of_lt_of_le one_pos hv
  rw [← exp_log (pow_pos hv0 (k.choose 2)), log_pow, Nat.cast_choose_two]
  congr 1
  first
    | (simp only [NNReal.coe_mk]; ring)
    | (erw [NNReal.coe_mk]; ring)
    | (simp; ring)
    | (norm_num; ring)

end QOU.Archimedean.SWGaussianLogNormalMoments
