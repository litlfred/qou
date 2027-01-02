import Mathlib.LinearAlgebra.TensorProduct.Basic
import QOU.Transcendental.MathlibExt.SmoothVectorsDense
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# Invariant quadratic elements act on the smooth vectors and commute with the smoothing operators, step 1 of 7: `quad_tmul`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic`.

Archimedean step: T3 `SmoothVectors.quad_tmul`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology TensorProduct InnerProductSpace

section

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

/-- The action of `A ⊗ A` on the smooth vectors: the tensor `x ⊗ y` acts as `ρ(x) ρ(y)`. -/
noncomputable def quad : A ⊗[ℝ] A →ₗ[ℝ] Module.End ℝ (smoothVectors π) :=
  TensorProduct.lift ((LinearMap.mul ℝ (Module.End ℝ (smoothVectors π))).compl₁₂
    (lieHom π : A →ₗ[ℝ] _) (lieHom π : A →ₗ[ℝ] _))

theorem quad_tmul (x y : A) (v : smoothVectors π) :
    quad π (x ⊗ₜ y) v = lieHom π x (lieHom π y v) := rfl

end

end MathlibExt.SmoothVectors
