import QOU.Transcendental.FluidDynamics.Sphere3.Volume.IntegralRegion
import QOU.Transcendental.FluidDynamics.Sphere3.Volume.MeasurePreservingSplit
import QOU.Transcendental.FluidDynamics.Sphere3.Volume.NormSplit
import QOU.Transcendental.FluidDynamics.Sphere3.Volume.InnerE0
import QOU.Transcendental.FluidDynamics.Sphere3.Volume.MeasurableSetCone
import QOU.Transcendental.FluidDynamics.Sphere3.Volume.VolumeConeLtTop
import QOU.Transcendental.FluidDynamics.Sphere3.Volume.IntegrableRegion

/-!
# The volume of a ball in the 3-sphere: `volume_cone_e0`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

Archimedean step: T3 `volume_cone_e0`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma volume_cone_e0 {R : ℝ} (hR : 0 < R) (hRπ : R ≤ π) :
    volume.real (cone e0 R) = π / 2 * (R - sin R * cos R) := by
  have hm := (measurableSet_cone e0 R)
  have hpre : ∀ x, (split ⁻¹' cone e0 R).indicator (fun _ => (1 : ℝ)) x = region R x.1 ‖x.2‖ := by
    intro x
    have h1 : 0 ≤ x.1 ^ 2 + ‖x.2‖ ^ 2 := by positivity
    have : x ∈ split ⁻¹' cone e0 R ↔ (0 < x.1 ^ 2 + ‖x.2‖ ^ 2 ∧ x.1 ^ 2 + ‖x.2‖ ^ 2 < 1 ∧
        cos R * √(x.1 ^ 2 + ‖x.2‖ ^ 2) < x.1) := by
      change (0 < ‖split x‖ ∧ ‖split x‖ < 1 ∧ cos R * ‖split x‖ < ⟪e0, split x⟫) ↔ _
      rw [norm_split, inner_e0, sqrt_pos, sqrt_lt' one_pos, one_pow]
    by_cases hx : x ∈ split ⁻¹' cone e0 R
    · rw [Set.indicator_of_mem hx, region, if_pos (this.1 hx)]
    · rw [Set.indicator_of_notMem hx, region, if_neg fun h => hx (this.2 h)]
  have hvol : volume (split ⁻¹' cone e0 R) = volume (cone e0 R) :=
    measurePreserving_split.measure_preimage hm.nullMeasurableSet
  have hpm : MeasurableSet (split ⁻¹' cone e0 R) := measurePreserving_split.measurable hm
  have hint : Integrable (fun x : ℝ × EuclideanSpace ℝ (Fin 3) => region R x.1 ‖x.2‖) := by
    have h1 : IntegrableOn (fun _ : ℝ × EuclideanSpace ℝ (Fin 3) => (1 : ℝ)) (split ⁻¹' cone e0 R) :=
      integrableOn_const (by rw [hvol]; exact (volume_cone_lt_top _ _).ne)
    exact ((integrable_indicator_iff hpm).2 h1).congr (Filter.Eventually.of_forall hpre)
  have hG := integrable_region R
  have hball : volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) 1) = π * 4 / 3 := by
    rw [Measure.real, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow,
      ENNReal.toReal_ofReal zero_le_one, ENNReal.toReal_ofReal (by positivity)]; ring
  calc volume.real (cone e0 R) = ∫ x : ℝ × EuclideanSpace ℝ (Fin 3), region R x.1 ‖x.2‖ := by
        rw [← integral_congr_ae (Filter.Eventually.of_forall hpre), integral_indicator hpm,
          setIntegral_const, smul_eq_mul, mul_one, Measure.real, Measure.real, hvol]
    _ = ∫ t : ℝ, ∫ y : EuclideanSpace ℝ (Fin 3), region R t ‖y‖ := integral_prod _ hint
    _ = ∫ t : ℝ, 4 * π * ∫ r, (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R t r) r := by
        refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
        dsimp only
        rw [integral_fun_norm_addHaar volume (fun r => region R t r), hball,
          integral_indicator measurableSet_Ioi, finrank_euclideanSpace_fin]
        simp only [smul_eq_mul, nsmul_eq_mul]
        push_cast; ring
    _ = 4 * π * ((R - sin R * cos R) / 8) := by
        rw [integral_const_mul, ← integral_region hR hRπ, Measure.volume_eq_prod, integral_prod _ hG]
    _ = _ := by ring

end QOU.FluidDynamics.S3
