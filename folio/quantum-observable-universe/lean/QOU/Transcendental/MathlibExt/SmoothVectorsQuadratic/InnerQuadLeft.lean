import QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic.QuadApplyComm

/-!
# Invariant quadratic elements act on the smooth vectors and commute with the smoothing operators, step 5 of 7: `inner_quad_left`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic`.

Archimedean step: T3 `SmoothVectors.inner_quad_left`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology TensorProduct InnerProductSpace

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

/-- The adjoint of the action of a tensor is the action of the tensor with the factors exchanged. -/
theorem inner_quad_left (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ) (t : A ⊗[ℝ] A)
    (v w : smoothVectors π) : ⟪(quad π t v : H), w⟫_ℝ =
      ⟪(v : H), quad π (TensorProduct.comm ℝ A A t) w⟫_ℝ := by
  induction t with
  | zero => simp only [map_zero, LinearMap.zero_apply, Submodule.coe_zero, inner_zero_left,
      inner_zero_right]
  | tmul x y =>
    rw [TensorProduct.comm_tmul, quad_tmul, quad_tmul, inner_lieHom_left hπ,
      inner_lieHom_left hπ, neg_neg]
  | add s t hs ht => simp only [map_add, LinearMap.add_apply, Submodule.coe_add, inner_add_left,
      inner_add_right, hs, ht]

end MathlibExt.SmoothVectors
