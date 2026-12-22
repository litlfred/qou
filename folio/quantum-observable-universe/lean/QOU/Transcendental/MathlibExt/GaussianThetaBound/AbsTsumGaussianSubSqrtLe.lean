import QOU.Transcendental.MathlibExt.GaussianThetaBound.NormJacobiTheta₂SubOneLe
import QOU.Transcendental.MathlibExt.GaussianThetaSum

/-!
# `GaussianThetaBound`, step 4 of 4: `abs_tsum_gaussian_sub_sqrt_le`

Split from `QOU.Transcendental.MathlibExt.GaussianThetaBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_tsum_gaussian_sub_sqrt_le
-/


namespace MathlibExt

open Complex Real


/-- **The sharp Laplace sum.**  `∑_{n∈ℤ} e^{−a(n−c)²}` is `√(π/a)` — the
Gaussian integral — with a relative error that is exponentially small in `1/a`
and uniform in the shift `c`. -/
theorem abs_tsum_gaussian_sub_sqrt_le (a c : ℝ) (ha : 0 < a) :
    |(∑' n : ℤ, Real.exp (-a * ((n : ℝ) - c) ^ 2)) - Real.sqrt (π / a)|
      ≤ Real.sqrt (π / a)
        * (2 * Real.exp (-(π ^ 2 / a)) / (1 - Real.exp (-(π ^ 2 / a)))) := by
  have h := hasSum_gaussian_theta_real a c ha
  rw [h.tsum_eq]
  set T := jacobiTheta₂ (-(c : ℂ)) (Complex.I * π / a) with hTdef
  have hs : (0 : ℝ) ≤ Real.sqrt (π / a) := Real.sqrt_nonneg _
  have hre : |T.re - 1| ≤ ‖T - 1‖ := by
    have hr : (T - 1).re = T.re - 1 := by simp
    calc |T.re - 1| = |(T - 1).re| := by rw [hr]
      _ ≤ ‖T - 1‖ := Complex.abs_re_le_norm _
  have hb := norm_jacobiTheta₂_sub_one_le c a ha
  have hfac : Real.sqrt (π / a) * T.re - Real.sqrt (π / a)
      = Real.sqrt (π / a) * (T.re - 1) := by ring
  rw [hfac, abs_mul, abs_of_nonneg hs]
  exact mul_le_mul_of_nonneg_left (le_trans hre hb) hs


end MathlibExt
