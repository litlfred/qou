import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.AbsVol3Le
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs

/-!
# The degree of maps into the 3-sphere is additive: `tendsto_sphDeg`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `tendsto_sphDeg`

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

/-- The degree is continuous for convergence of the first derivatives. -/
lemma tendsto_sphDeg {G : ℕ → E3 → ℍ[ℝ]} {f : E3 → ℍ[ℝ]} (hG : ∀ n, ContDiff ℝ 1 (G n)) (hG1 : ∀ n x, ‖G n x‖ = 1)
    (h0 : ∀ x, Tendsto (fun n => G n x) atTop (𝓝 (f x))) (h1 : ∀ i x, Tendsto (fun n => pDer (G n) i x) atTop (𝓝 (pDer f i x)))
    {C : ℝ} (hC : ∀ n i x, ‖pDer (G n) i x‖ ≤ C) : Tendsto (fun n => sphDeg (G n)) atTop (𝓝 (sphDeg f)) := by
  refine Tendsto.const_mul _ (tendsto_integral_of_dominated_convergence (fun _ => C * C * C)
    (fun n => (continuous_volPull (hG n)).aestronglyMeasurable) (continuousOn_const.integrableOn_compact isCompact_Icc) (fun n => Eventually.of_forall fun x => ?_)
    (Eventually.of_forall fun x => ?_))
  · have b : ∀ i, ‖logL (G n) i x‖ ≤ C := fun i => by
      rw [logL, norm_mul, norm_star, hG1, one_mul]; exact hC n i x
    have c0 := (norm_nonneg _).trans (b 0)
    exact (abs_vol3_le _ _ _).trans (mul_le_mul (mul_le_mul (b 0) (b 1) (norm_nonneg _) c0) (b 2) (norm_nonneg _) (mul_nonneg c0 c0))
  · have t : ∀ i, Tendsto (fun n => logL (G n) i x) atTop (𝓝 (logL f i x)) := fun i =>
      ((continuous_star.tendsto _).comp (h0 x)).mul (h1 i x)
    exact ((Quaternion.continuous_re.tendsto _).comp (((t 0).mul (t 1)).mul (t 2))).neg

end QOU.TripleLinking
