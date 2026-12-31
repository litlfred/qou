import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group.Structure

/-!
# Hyperbolic 3-space as a group: `lintegral_affine`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group`.

Archimedean step: T2 `lintegral_affine`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup

namespace QOU.FluidDynamics.H3

lemma lintegral_affine (a : ℂ) {b : ℝ} (hb : 0 < b) {f : ℂ × ℝ → ENNReal} (hf : Measurable f) :
    ∫⁻ p : ℂ × ℝ, f (a + b * p.1, b * p.2) = ENNReal.ofReal ((b ^ 3)⁻¹) * ∫⁻ p, f p := by
  have h1 : ∀ p : ℂ × ℝ, (a + b * p.1, b * p.2) = (a, (0 : ℝ)) + b • p := fun p => by
    ext <;> simp
  haveI : (volume : Measure (ℂ × ℝ)).IsAddHaarMeasure := by rw [Measure.volume_eq_prod]; infer_instance
  simp only [h1]
  have h2 := lintegral_map (μ := volume) (f := fun p : ℂ × ℝ => f ((a, (0 : ℝ)) + p)) (g := fun p => b • p)
    (hf.comp (measurable_const_add _)) (measurable_const_smul b)
  rw [← h2, Measure.map_addHaar_smul _ hb.ne', lintegral_smul_measure, lintegral_add_left_eq_self f, smul_eq_mul]
  congr 2
  rw [show Module.finrank ℝ (ℂ × ℝ) = 3 by simp [Module.finrank_prod, Complex.finrank_real_complex], abs_of_pos (by positivity)]

end QOU.FluidDynamics.H3
