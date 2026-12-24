import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.IsPerUnif

/-!
# The degree of maps into the 3-sphere is additive: `moll_unif`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `moll_unif`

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

lemma moll_unif [CompleteSpace F] {f : E3 → F} (h : IsPer f) (hc : Continuous f) {ε : ℝ} (hε : 0 < ε) : ∀ᶠ n in atTop, ∀ x, ‖moll f n x - f x‖ ≤ ε := by
  obtain ⟨δ, hδ, H⟩ := h.unif hc hε
  filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat).eventually (gt_mem_nhds hδ)] with n hn x
  rw [← dist_eq_norm]
  exact ContDiffBump.dist_normed_convolution_le hc.aestronglyMeasurable fun y hy =>
    (H x y ((Metric.mem_ball.1 hy).trans hn)).le

end QOU.TripleLinking
