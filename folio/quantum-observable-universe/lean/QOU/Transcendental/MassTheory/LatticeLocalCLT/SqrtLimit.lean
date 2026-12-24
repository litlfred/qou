import QOU.Transcendental.MassTheory.LatticeLocalCLT.ScaledBound
import QOU.Transcendental.MassTheory.LatticeLocalCLT.ScaledPointwise
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `LatticeLocalCLT`, step 5 of 11: `√t · latticeReturn t → 1/√(4π)`

The overview is in `LatticeLocalCLT.lean`.

Dominated convergence with the Gaussian dominator of step 3 and the pointwise limit of
step 4 gives `∫ scaled t → ∫ exp(−u²) = √π`, so by step 1
`√t · latticeReturn t → (2π)⁻¹ √π = 1/√(4π)`. Equivalently `√t · e^{−2t} I₀(2t) → 1/√(4π)`,
the leading term of the classical asymptotic `I₀(z) ~ e^z/√(2πz)` (DLMF 10.40.1); it is
proved here directly and not taken from that asymptotic.

Archimedean step: T3 tendsto_sqrt_mul_latticeReturn
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Real MeasureTheory Filter Topology Set

/-- **One-dimensional local CLT.** `√t · latticeReturn t → 1/√(4π)`. -/
theorem tendsto_sqrt_mul_latticeReturn :
    Tendsto (fun t => √t * latticeReturn t) atTop (𝓝 (√(4 * π))⁻¹) := by
  have hpi := pi_pos
  have hlim : Tendsto (fun t => ∫ u, scaled t u) atTop (𝓝 (∫ u, exp (-1 * u ^ 2))) := by
    refine tendsto_integral_filter_of_dominated_convergence (fun u => exp (-(4 / π ^ 2) * u ^ 2))
      ?_ ?_ (integrable_exp_neg_mul_sq (by positivity)) (ae_of_all _ scaled_tendsto)
    · filter_upwards with t
      unfold scaled
      exact (Continuous.aestronglyMeasurable (by fun_prop)).indicator measurableSet_Ioc
    · filter_upwards [eventually_gt_atTop 0] with t ht
      exact ae_of_all _ (scaled_le t · ht)
  rw [integral_gaussian, div_one] at hlim
  have hval : (2 * π)⁻¹ * √π = (√(4 * π))⁻¹ := by
    rw [sqrt_mul (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, sqrt_sq (by norm_num)]
    have hs : 0 < √π := sqrt_pos.mpr hpi
    have h2 : √π * √π = π := mul_self_sqrt hpi.le
    field_simp
    nlinarith [h2]
  rw [← hval]
  refine (hlim.const_mul (2 * π)⁻¹).congr' ?_
  filter_upwards [eventually_gt_atTop 0] with t ht
  exact (sqrt_mul_latticeReturn t ht).symm

end LatticeLocalCLT
end QOU.Archimedean
