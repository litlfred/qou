import QOU.Transcendental.MathlibExt.KhesinClosed.LineAngle.CrossUpper
import MathlibExt.CurvePieces.Times

/-!
# A curve turns around a point by a bounded angle: `lintegral_sqrt_ne_top`

One step towards `exists_angle_le`; see `LineAngle.lean`.

Archimedean step: T3 lintegral_sqrt_ne_top
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma lintegral_sqrt_ne_top (L : ℝ) :
    ∫⁻ x in Icc (-L) L, ENNReal.ofReal (√|x|)⁻¹ ≠ ⊤ := by
  have hi : IntegrableOn (fun t : ℝ => t ^ (-(1 / 2) : ℝ)) (Ioc 0 |L|) :=
    (intervalIntegrable_iff_integrableOn_Ioc_of_le (abs_nonneg L)).1
      (intervalIntegral.intervalIntegrable_rpow' (by norm_num))
  let f : ℝ → ℝ := (Iic |L|).indicator fun t => t ^ (-(1 / 2) : ℝ)
  have h1 : IntegrableOn (fun x => f |x|) (Ioi 0) := by
    have h2 : IntegrableOn f (Ioi 0) := by
      rw [IntegrableOn, integrable_indicator_iff measurableSet_Iic, IntegrableOn,
        Measure.restrict_restrict measurableSet_Iic, inter_comm, Ioi_inter_Iic]
      exact hi
    exact h2.congr_fun (fun x hx => by rw [abs_of_pos hx]) measurableSet_Ioi
  have h1' : IntegrableOn (fun x => f |x|) (Iic 0) := by
    have h3 := (Measure.measurePreserving_neg (volume : Measure ℝ)).integrableOn_comp_preimage
      (MeasurableEquiv.neg ℝ).measurableEmbedding (f := fun x => f |x|) (s := Ioi 0)
    have h4 : (Neg.neg ⁻¹' Ioi (0 : ℝ)) = Iio 0 := by ext x; simp
    rw [h4] at h3
    refine (integrableOn_Iic_iff_integrableOn_Iio).2 ((h3.2 h1).congr_fun (fun x _ => ?_)
      measurableSet_Iio)
    simp only [Function.comp_apply, abs_neg]
  have h5 : Integrable fun x => f |x| := by
    rw [← integrableOn_univ, ← Iic_union_Ioi (a := (0 : ℝ))]; exact h1'.union h1
  have h2 := h5.lintegral_lt_top
  refine ((setLIntegral_mono' measurableSet_Icc fun x hx => ?_).trans
    (setLIntegral_le_lintegral (Icc (-L) L) fun x => ENNReal.ofReal (f |x|))).trans_lt h2 |>.ne
  have h3 : |x| ≤ |L| := (abs_le.2 hx).trans (le_abs_self L)
  simp only [f]
  rw [indicator_of_mem (by exact h3), Real.rpow_neg (abs_nonneg _), ← Real.sqrt_eq_rpow]

end MathlibExt.KhesinClosed
