import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.IsPerBounded
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.MollEq

/-!
# The degree of maps into the 3-sphere is additive: `hasFDerivAt_moll`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `hasFDerivAt_moll`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion Convolution

namespace QOU.TripleLinking

variable {F : Type*} [NormedAddCommGroup F]

variable [NormedSpace ℝ F]

/-- The derivative of the approximation is the approximation of the derivative. -/
lemma hasFDerivAt_moll [CompleteSpace F] {f : E3 → F} (h : IsPer f) (hf : ContDiff ℝ 1 f) (n : ℕ) (x : E3) :
    HasFDerivAt (moll f n) (moll (fderiv ℝ f) n x) x := by
  have hc' := hf.continuous_fderiv one_ne_zero
  have p' : IsPer (fderiv ℝ f) := fun y j => by
    rw [← fderiv_comp_add_right (𝕜 := ℝ) (f := f), funext fun y => h y j]
  obtain ⟨C, hC0, hC⟩ := p'.bounded hc'
  have hφ : Continuous ((bmp n).normed volume : E3 → ℝ) := (bmp n).continuous_normed
  rw [moll_eq, show moll f n = fun x => ∫ t, (bmp n).normed volume t • f (x - t) from funext (moll_eq f n)]
  refine hasFDerivAt_integral_of_dominated_of_fderiv_le (𝕜 := ℝ) (F := fun y t => (bmp n).normed volume t • f (y - t))
    (F' := fun y t => (bmp n).normed volume t • fderiv ℝ f (y - t)) (bound := fun t => (bmp n).normed volume t * C) (Metric.ball_mem_nhds x one_pos)
    (Eventually.of_forall fun y => (hφ.smul (hf.continuous.comp (continuous_const.sub continuous_id))).aestronglyMeasurable) ?_
    (hφ.smul (hc'.comp (continuous_const.sub continuous_id))).aestronglyMeasurable (Eventually.of_forall fun t y _ => ?_)
    ((bmp n).integrable_normed.mul_const C) (Eventually.of_forall fun t y _ => ?_)
  · exact (hφ.smul (hf.continuous.comp (continuous_const.sub continuous_id))).integrable_of_hasCompactSupport
      ((bmp n).hasCompactSupport_normed.smul_right)
  · rw [norm_smul, Real.norm_of_nonneg ((bmp n).nonneg_normed t)]
    exact mul_le_mul_of_nonneg_left (hC _) ((bmp n).nonneg_normed t)
  · have h1 := (hf.differentiable one_ne_zero (y - t)).hasFDerivAt.comp y ((hasFDerivAt_id y).sub_const t)
    exact h1.const_smul _

end QOU.TripleLinking
