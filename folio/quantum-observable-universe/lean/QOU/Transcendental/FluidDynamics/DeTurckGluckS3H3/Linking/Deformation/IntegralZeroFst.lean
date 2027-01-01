import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.Defs

/-!
# The linking integral of a cone and a curve in `ℝ⁴` under deformations: `integral_zero_fst`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation`.

Archimedean step: T2 `integral_zero_fst`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

section Fubini

variable {α β : Type*} [MeasurableSpace α] [MeasurableSpace β] {μ : Measure α} {ν : Measure β} [SFinite μ] [SFinite ν] {f : α × β → ℝ}

lemma integral_zero_fst (hf : Integrable f (μ.prod ν)) (h : ∀ᵐ b ∂ν, Integrable (fun a => f (a, b)) μ → ∫ a, f (a, b) ∂μ = 0) :
    ∫ q, f q ∂μ.prod ν = 0 := by
  rw [integral_prod_symm _ hf]
  refine integral_eq_zero_of_ae ?_
  filter_upwards [h, hf.prod_left_ae] with b h1 h2 using h1 h2

end Fubini

end QOU.FluidDynamics.S3
