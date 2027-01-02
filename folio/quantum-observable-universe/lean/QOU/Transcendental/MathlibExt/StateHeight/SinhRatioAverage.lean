import QOU.Transcendental.MathlibExt.StateHeight.IntegralSinhRatio
import Mathlib.MeasureTheory.Integral.Prod

/-!
# Averages of sinh(tzs)/sinh(s) over t

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 sinh_ratio_average
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- The integral over `s` may be taken under an average over `0 ≤ t ≤ 1`. -/
theorem sinh_ratio_average {z : ℂ} (hz : |z.re| < 1) {φ : ℝ → ℂ} (hφ : Continuous φ) :
    IntegrableOn (fun s : ℝ => ∫ t in (0 : ℝ)..1, φ t * (sinh (t * z * s) / Real.sinh s)) (Ioi 0) ∧
      ∫ s in Ioi (0 : ℝ), (∫ t in (0 : ℝ)..1, φ t * (sinh (t * z * s) / Real.sinh s)) =
        ∫ t in (0 : ℝ)..1, φ t * (Real.pi / 2 * tan (Real.pi * (t * z) / 2)) := by
  have m0 : 0 < 1 - |z.re| := by linarith
  obtain ⟨iM, hM⟩ := norm_sinh_ratio_le m0
  obtain ⟨C, hC⟩ := isCompact_Icc.exists_bound_of_continuousOn (s := Icc (0 : ℝ) 1) hφ.continuousOn
  have re : ∀ t ∈ Ioc (0 : ℝ) 1, |((t : ℂ) * z).re| ≤ |z.re| := fun t ht => by
    rw [re_ofReal_mul, abs_mul, abs_of_pos ht.1]; exact mul_le_of_le_one_left (abs_nonneg _) ht.2
  have I : Integrable (Function.uncurry fun (s t : ℝ) => φ t * (sinh (t * z * s) / Real.sinh s))
      ((volume.restrict (Ioi 0)).prod (volume.restrict (Ioc (0 : ℝ) 1))) := by
    have M := ((iM.const_mul ‖z‖).mul_prod (integrableOn_const (μ := volume) (s := Ioc (0 : ℝ) 1) (C := C) (by simp)))
    refine M.mono' ?_ ?_
    · have : Measurable (Function.uncurry fun (s t : ℝ) => φ t * (sinh (t * z * s) / Real.sinh s)) := by
        have := hφ.measurable
        unfold Function.uncurry
        fun_prop
      exact this.aestronglyMeasurable
    · rw [Measure.prod_restrict]
      refine (ae_restrict_iff' (measurableSet_Ioi.prod measurableSet_Ioc)).2 (Eventually.of_forall fun p hp => ?_)
      obtain ⟨h1, h2⟩ := hp
      have h3 := hM (p.2 * z) (by linarith [re p.2 h2]) p.1 h1
      have h4 : ‖(p.2 : ℂ) * z‖ ≤ ‖z‖ := by
        rw [norm_mul, norm_real, Real.norm_of_nonneg h2.1.le]; exact mul_le_of_le_one_left (norm_nonneg _) h2.2
      have h5 := hC p.2 ⟨h2.1.le, h2.2⟩
      have p1 : 0 < p.1 := h1
      change ‖φ p.2 * _‖ ≤ _
      rw [norm_mul, mul_comm]
      refine mul_le_mul (h3.trans ?_) h5 (norm_nonneg _) (by positivity)
      gcongr
  constructor
  · have := I.integral_prod_left
    simp only [intervalIntegral.integral_of_le (zero_le_one' ℝ)]; exact this
  · simp only [intervalIntegral.integral_of_le (zero_le_one' ℝ)]
    rw [integral_integral_swap I]
    refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
    rw [integral_const_mul, (integral_sinh_ratio (z := t * z) ((re t ht).trans_lt hz)).2]

end Complex.StateHeight
