/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BallVolumeMono
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.ShellVolume

/-!
# DeTurck–Gluck on `S³` and `H³`: the distribution of the distance to a point

Archimedean step: T3 `map_dist_restrict_ball`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

variable {M : Type*} [PseudoMetricSpace M] [MeasurableSpace M] [BorelSpace M]

/-- The distribution of the distance to `x` on a ball about `x`. -/
theorem map_dist_restrict_ball {g : Geometry} {μ : Measure M} {x : M} {R : ℝ} (hR : 0 < R)
    (hv : ∀ r, 0 < r → r ≤ R → μ (Metric.ball x r) = ENNReal.ofReal (ballVolume g r)) :
    (μ.restrict (Metric.ball x R)).map (fun y => dist y x) =
      (volume.restrict (Ioo 0 R)).withDensity fun r => ENNReal.ofReal (sphereArea g r) := by
  have hv0 : ballVolume g 0 = 0 := by cases g <;> simp [ballVolume]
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
      hv0, sub_zero]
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
    exact hv0.symm.le.trans (ballVolume_mono g ha.le)

end QOU.FluidDynamics.DeTurckGluck
