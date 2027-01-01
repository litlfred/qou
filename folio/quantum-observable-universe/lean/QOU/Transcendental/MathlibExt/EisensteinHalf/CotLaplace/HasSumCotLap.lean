import QOU.Transcendental.MathlibExt.EisensteinHalf.CotLaplace.NormCotLapLe

/-!
# The Laplace integral of the cotangent: `hasSum_cotLap`

A step of `CotLaplace`.

Archimedean step: T2 hasSum_cotLap
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

section

variable {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0)

include hn he in
/-- The partial fractions may be integrated term by term. -/
theorem hasSum_cotLap {A : ℂ} (hA : 0 < (A * e).re) :
    HasSum (fun j : ℕ => ∫ s in Ioi (0 : ℝ), exp (-(A * e * s)) * cotRay e j s * e)
      (cotLap e A) := by
  have hm : ∀ j, AEStronglyMeasurable (fun s : ℝ => exp (-(A * e * s)) * cotRay e j s * e)
      (volume.restrict (Ioi 0)) := fun j => by
    refine Continuous.aestronglyMeasurable ?_
    have h1 : Continuous fun s : ℝ => cotRay e j s :=
      Continuous.div (by fun_prop) (by fun_prop) (cotRay_den hn he j)
    fun_prop
  have hb : ∀ j, ∀ᵐ s : ℝ ∂volume.restrict (Ioi 0), ‖exp (-(A * e * s)) * cotRay e j s * e‖ ≤
      2 / (2 * Real.pi * |e.im|) ^ 2 * (1 / ((j : ℝ) + 1) ^ 2) *
        (Real.exp (-((A * e).re * s)) * s ^ 1) := fun j =>
    (ae_restrict_mem measurableSet_Ioi).mono fun s hs =>
      norm_exp_mul_le hn (norm_cotRay_le hn he j hs)
  have hi : ∀ j, Integrable (fun s : ℝ => exp (-(A * e * s)) * cotRay e j s * e)
      (volume.restrict (Ioi 0)) := fun j =>
    ((integrable_pow_mul_exp hA 1).const_mul _).mono' (hm j) (hb j)
  have hs : Summable fun j : ℕ => ∫ s in Ioi (0 : ℝ), ‖exp (-(A * e * s)) * cotRay e j s * e‖ := by
    refine Summable.of_nonneg_of_le (fun j => integral_nonneg fun s => norm_nonneg _) (fun j => ?_)
      ((summable_sq.mul_left (2 / (2 * Real.pi * |e.im|) ^ 2)).mul_right
        (∫ s in Ioi (0 : ℝ), Real.exp (-((A * e).re * s)) * s ^ 1))
    rw [← integral_const_mul]
    exact integral_mono_ae (hi j).norm ((integrable_pow_mul_exp hA 1).const_mul _) (hb j)
  have h1 := hasSum_integral_of_summable_integral_norm hi hs
  have h2 : ∫ s in Ioi (0 : ℝ), ∑' j : ℕ, exp (-(A * e * s)) * cotRay e j s * e = cotLap e A :=
    setIntegral_congr_fun measurableSet_Ioi fun s hs =>
      (((hasSum_cot (exp_ray_ne he hs).1).mul_left _).mul_right e).tsum_eq
  rwa [h2] at h1

end

end MathlibExt.EisensteinHalf
