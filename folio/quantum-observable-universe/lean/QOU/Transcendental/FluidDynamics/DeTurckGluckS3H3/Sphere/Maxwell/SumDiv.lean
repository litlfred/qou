import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.SumProj
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Trd

/-!
# Properties of the Biot–Savart integral on the 3-sphere: `sum_div`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell`.

Archimedean step: T3 `sum_div`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {V : S3 → T3}

/-- **No divergence.** -/
theorem sum_div (h : CDiff 1 V) (y : S3) : div (conv (kerL 1) V) y = 0 := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have hK := fun a => integrable_apply (integrable_kerL 1) (hW a)
  have key := integral_sum (F := fun a z => ker 1 z (tr V y z) a) (F' := fun a z => ker' 1 a z (tr V y z) (tr' V y a z) a) (v₀ := 0)
    (fun a => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp_continuousOn (continuousOn_ker hU 1))
    (fun a => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp_continuousOn (continuousOn_ker' hU (hW a) 1 a))
    (fun a z hz => ?_) ?_ ?_
  · have e : ∀ᵐ z ∂vol, ∑ a, ker' 1 a z (tr V y z) (tr' V y a z) a = ∑ a, kerL 1 z (tr' V y a z) a := by
      filter_upwards [ae_ne 1] with z hz
      have := sum_ker hz (fun a => tr' V y a z) (tr V y z)
      simpa [bas, EuclideanSpace.inner_single_left, kerL_apply] using this
    have hs : ∫ z, ∑ a, kerL 1 z (tr' V y a z) a ∂vol = ∑ a, ∫ z, kerL 1 z (tr' V y a z) a ∂vol :=
      integral_finset_sum _ fun a _ => (EuclideanSpace.proj (𝕜 := ℝ) a).integrable_comp (hK a)
    rw [integral_congr_ae e, hs, neg_zero] at key
    rw [div_eq, ← key]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [D_conv (integrable_kerL 1) h]
    exact sum_proj (hK a) a
  · have := hasDerivAt_coord' (hasDerivAt_ker 1 a hz (trd h y a z)) a
    simpa only [flow_zero] using this
  · have e : (fun z => ∑ a, kerL 1 z (tr' V y a z) a) =ᵐ[vol] fun z => ∑ a, ker' 1 a z (tr V y z) (tr' V y a z) a := by
      filter_upwards [ae_ne 1] with z hz
      have := sum_ker hz (fun a => tr' V y a z) (tr V y z)
      simpa [bas, EuclideanSpace.inner_single_left, kerL_apply] using this.symm
    exact (integrable_finset_sum _ fun a _ => (EuclideanSpace.proj (𝕜 := ℝ) a).integrable_comp (hK a)).congr e
  · refine tendsto_const_nhds.congr fun z => ?_
    have : ∑ a, -im z a * ker 1 z (tr V y z) a = 0 := by
      simp only [Fin.sum_univ_three, ker, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
      simp; ring
    simp only [smul_eq_mul]
    rw [this, mul_zero]

end QOU.FluidDynamics.S3
