import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffAdd
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffD

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: `integral_div`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique`.

Archimedean step: T3 `integral_div`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **The integral of a divergence is zero.** -/
theorem integral_div {X : S3 → T3} (h : CDiff 1 X) : ∫ z, div X z ∂vol = 0 := by
  have hU : Continuous (tr X 1) := (h.hasFlow 1).cont
  have hW : ∀ a, Continuous (tr' X 1 a) := (h.hasFlow 1).cont'
  have hf : ∀ a, HasFlow (fun _ : Unit => flow a) (fun z => rot z (tr X 1 z) a) fun _ z => rot' a z (tr X 1 z) (tr' X 1 a z) a := fun a =>
    ⟨(EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp (continuous_rot.comp (f := fun z : S3 => (z, tr X 1 z)) (continuous_id.prodMk hU)),
      fun _ => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp (continuous_rot' hU (hW a) a), fun _ z => by
        have := hasDerivAt_coord' (hasDerivAt_rot a z (trd h 1 a z)) a
        simpa only [flow_zero] using this⟩
  have h0 := fun a => integral_flow (μ := vol) ⟨fun _ => flows.add a, fun _ => flows.cont a⟩ (hf a) (HasCompactSupport.of_compactSpace _) ()
  have h1 : ∫ z, ∑ a, rot' a z (tr X 1 z) (tr' X 1 a z) a ∂vol = 0 :=
    (integral_finset_sum _ fun a _ => integrable_of_continuous ((hf a).cont' ())).trans (Finset.sum_eq_zero fun a _ => h0 a)
  rw [← h1]
  refine integral_congr_ae (Eventually.of_forall fun z => ?_)
  have h3 := sum_rot_conj z fun a => D X (1 * z) (bas a)
  beta_reduce
  rw [sum_rot (z := z) (fun a => tr' X 1 a z) (tr X 1 z), div_eq]
  conv_lhs => rw [← one_mul z]
  rw [← h3]
  exact Finset.sum_congr rfl fun a _ => by rw [← D_eq_sum]

end QOU.FluidDynamics.S3
