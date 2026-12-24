import QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic.LieHomConjApply

/-!
# Invariant quadratic elements act on the smooth vectors and commute with the smoothing operators, step 3 of 7: `quad_map_conj`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic`.

Archimedean step: T3 `SmoothVectors.quad_map_conj`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology TensorProduct InnerProductSpace

section

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

theorem quad_map_conj (g : Aˣ) (t : A ⊗[ℝ] A) (v : smoothVectors π) :
    quad π (TensorProduct.map (conj g) (conj g) t) (restrict π g v) =
      restrict π g (quad π t v) := by
  induction t with
  | zero => simp only [map_zero, LinearMap.zero_apply]
  | tmul x y =>
    rw [TensorProduct.map_tmul, quad_tmul, quad_tmul, lieHom_conj_apply, lieHom_conj_apply]
  | add s t hs ht => simp only [map_add, LinearMap.add_apply, hs, ht]

end

end MathlibExt.SmoothVectors
