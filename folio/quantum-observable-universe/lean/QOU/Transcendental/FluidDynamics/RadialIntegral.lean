/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.RadialKernel

/-!
# The kernel over a geodesic ball about its pole

If the balls about a point have the volumes of the balls of `S³` or `H³`, then the integral of a
function of the distance over a ball is the integral over the radius against the area of geodesic
spheres. For the length `|φ'|` of the Biot–Savart kernel this is `N(R)`.

Archimedean step: T3 `lintegral_ball_absDeriv`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set

/-- The radii `0 < r ≤ R` are radii of balls of the geometry when `R` is. -/
theorem mem_distances_of_lt {g : Geometry} {r R : ℝ} (h0 : 0 < r) (hr : r < R)
    (hR : g = .sphere → R ≤ π) : r ∈ distances g := by
  cases g with
  | sphere => exact ⟨h0, hr.trans_le (hR rfl)⟩
  | hyperbolic => exact h0

theorem absDeriv_eq (g : Geometry) {r : ℝ} (hr : r ∈ distances g) :
    |deriv (kernel g) r| = kernelDeriv g r := by
  rw [(hasDerivAt_kernel g hr).deriv, abs_of_nonneg (kernelDeriv_nonneg g hr)]

theorem ballVolume_mono (g : Geometry) : Monotone (ballVolume g) :=
  monotone_of_deriv_nonneg (fun r => (hasDerivAt_ballVolume g r).differentiableAt)
    fun r => by rw [(hasDerivAt_ballVolume g r).deriv]; exact sphereArea_nonneg g r

theorem continuous_sphereArea (g : Geometry) : Continuous (sphereArea g) := by
  cases g with
  | sphere =>
    change Continuous fun r => 4 * π * sin r ^ 2
    fun_prop
  | hyperbolic =>
    change Continuous fun r => 4 * π * sinh r ^ 2
    exact continuous_const.mul (continuous_sinh.pow 2)

/-- `∫_a^b area = volume(b) - volume(a)`. -/
theorem lintegral_sphereArea (g : Geometry) {a b : ℝ} (hab : a ≤ b) :
    ∫⁻ r in Ioc a b, ENNReal.ofReal (sphereArea g r)
      = ENNReal.ofReal (ballVolume g b - ballVolume g a) := by
  rw [← intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => hasDerivAt_ballVolume g r)
    ((continuous_sphereArea g).intervalIntegrable a b), intervalIntegral.integral_of_le hab,
    ofReal_integral_eq_lintegral_ofReal
      (((continuous_sphereArea g).integrableOn_Icc).mono_set Ioc_subset_Icc_self)
      (Filter.Eventually.of_forall fun r => sphereArea_nonneg g r)]

variable {M : Type*} [PseudoMetricSpace M] [MeasurableSpace M] [BorelSpace M]

/-- The distribution of the distance to `x` on a ball about `x`. -/
theorem map_dist_restrict_ball {g : Geometry} {μ : Measure M} {x : M} {R : ℝ} (hR : 0 < R)
    (hv : ∀ r, 0 < r → r ≤ R → μ (Metric.ball x r) = ENNReal.ofReal (ballVolume g r)) :
    (μ.restrict (Metric.ball x R)).map (fun y => dist y x) =
      (volume.restrict (Ioo 0 R)).withDensity fun r => ENNReal.ofReal (sphereArea g r) := by
  have hd : Measurable fun y : M => dist y x := (continuous_id.dist continuous_const).measurable
  have hfin : IsFiniteMeasure (μ.restrict (Metric.ball x R)) :=
    ⟨by rw [Measure.restrict_apply_univ, hv R hR le_rfl]; exact ENNReal.ofReal_lt_top⟩
  have hfin' : IsFiniteMeasure ((μ.restrict (Metric.ball x R)).map fun y => dist y x) :=
    Measure.isFiniteMeasure_map _ _
  refine Measure.ext_of_Ici _ _ fun a => ?_
  rw [Measure.map_apply hd measurableSet_Ici, withDensity_apply _ measurableSet_Ici,
    Measure.restrict_apply (hd measurableSet_Ici), Measure.restrict_restrict measurableSet_Ici]
  rcases le_or_gt a 0 with ha | ha
  · have h1 : (fun y : M => dist y x) ⁻¹' Ici a ∩ Metric.ball x R = Metric.ball x R :=
      inter_eq_right.mpr fun y _ => ha.trans dist_nonneg
    have h2 : Ici a ∩ Ioo 0 R = Ioo 0 R := inter_eq_right.mpr fun r hr => ha.trans hr.1.le
    rw [h1, h2, hv R hR le_rfl, setLIntegral_congr Ioo_ae_eq_Ioc, lintegral_sphereArea g hR.le,
      ballVolume_zero, sub_zero]
  rcases le_or_gt R a with haR | haR
  · have h1 : (fun y : M => dist y x) ⁻¹' Ici a ∩ Metric.ball x R = ∅ := by
      ext y
      simp only [mem_inter_iff, mem_preimage, mem_Ici, Metric.mem_ball, mem_empty_iff_false,
        iff_false, not_and, not_lt]
      exact fun h => haR.trans h
    have h2 : Ici a ∩ Ioo 0 R = ∅ := by
      ext r
      simp only [mem_inter_iff, mem_Ici, mem_Ioo, mem_empty_iff_false, iff_false]
      exact fun h => absurd (h.2.2.trans_le haR) (not_lt.mpr h.1)
    rw [h1, h2]; simp
  · have h1 : (fun y : M => dist y x) ⁻¹' Ici a ∩ Metric.ball x R =
        Metric.ball x R \ Metric.ball x a := by
      ext y
      simp only [mem_inter_iff, mem_preimage, mem_Ici, Metric.mem_ball, mem_diff, not_lt]
      exact and_comm
    have h2 : Ici a ∩ Ioo 0 R = Ico a R := by
      ext r
      simp only [mem_inter_iff, mem_Ici, mem_Ioo, mem_Ico]
      exact ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, ha.trans_le h.1, h.2⟩⟩
    rw [h1, h2, measure_diff (Metric.ball_subset_ball haR.le)
      Metric.isOpen_ball.measurableSet.nullMeasurableSet
      (by rw [hv a ha haR.le]; exact ENNReal.ofReal_ne_top), hv R hR le_rfl, hv a ha haR.le,
      setLIntegral_congr Ico_ae_eq_Ioc, lintegral_sphereArea g haR.le,
      ENNReal.ofReal_sub]
    exact (ballVolume_zero g).symm.le.trans (ballVolume_mono g ha.le)

/-- `∫_0^R φ'(r) area(r) dr = N(R)`. -/
theorem lintegral_kernelDeriv_area (g : Geometry) {R : ℝ} (hR : 0 < R)
    (hRπ : g = .sphere → R ≤ π) :
    ∫⁻ r in Ioo 0 R, ENNReal.ofReal (kernelDeriv g r * sphereArea g r)
      = ENNReal.ofReal (normBound g R) := by
  have hpos : ∀ r ∈ Ioo 0 R, 0 ≤ kernelDeriv g r * sphereArea g r := fun r hr =>
    mul_nonneg (kernelDeriv_nonneg g (mem_distances_of_lt hr.1 hr.2 hRπ)) (sphereArea_nonneg g r)
  have hder : ∀ r ∈ Ioo 0 R, HasDerivAt (normBound g) (kernelDeriv g r * sphereArea g r) r :=
    fun r hr => hasDerivAt_normBound g (mem_distances_of_lt hr.1 hr.2 hRπ)
  have hint : IntegrableOn (fun r => kernelDeriv g r * sphereArea g r) (Ioc 0 R) :=
    intervalIntegral.integrableOn_deriv_of_nonneg (continuous_normBound g).continuousOn hder hpos
  have hval := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hR.le
    (continuous_normBound g).continuousOn hder
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le hR.le).mpr hint)
  rw [normBound_zero, sub_zero, intervalIntegral.integral_of_le hR.le,
    integral_Ioc_eq_integral_Ioo] at hval
  rw [← hval, ofReal_integral_eq_lintegral_ofReal (hint.mono_set Ioo_subset_Ioc_self)
    ((ae_restrict_iff' measurableSet_Ioo).mpr (Filter.Eventually.of_forall hpos))]

/-- `∫_{B(x, R)} |φ'(d(y, x))| dy = N(R)`. -/
theorem lintegral_ball_absDeriv {g : Geometry} {μ : Measure M} {x : M} {R : ℝ} (hR : 0 < R)
    (hRπ : g = .sphere → R ≤ π)
    (hv : ∀ r, 0 < r → r ≤ R → μ (Metric.ball x r) = ENNReal.ofReal (ballVolume g r)) :
    ∫⁻ y in Metric.ball x R, ENNReal.ofReal |deriv (kernel g) (dist y x)| ∂μ
      = ENNReal.ofReal (normBound g R) := by
  have hd : Measurable fun y : M => dist y x := (continuous_id.dist continuous_const).measurable
  have hk : Measurable fun r => ENNReal.ofReal |deriv (kernel g) r| :=
    (continuous_abs.measurable.comp (measurable_deriv _)).ennreal_ofReal
  have hw : Measurable fun r => ENNReal.ofReal (sphereArea g r) :=
    (continuous_sphereArea g).measurable.ennreal_ofReal
  rw [← lintegral_map (f := fun r => ENNReal.ofReal |deriv (kernel g) r|) hk hd,
    map_dist_restrict_ball hR hv, lintegral_withDensity_eq_lintegral_mul _ hw hk,
    ← lintegral_kernelDeriv_area g hR hRπ]
  refine setLIntegral_congr_fun measurableSet_Ioo fun r hr => ?_
  have hm := mem_distances_of_lt hr.1 hr.2 hRπ
  simp only [Pi.mul_apply]
  rw [absDeriv_eq g hm, mul_comm, ENNReal.ofReal_mul (kernelDeriv_nonneg g hm)]

end QOU.FluidDynamics.DeTurckGluck
