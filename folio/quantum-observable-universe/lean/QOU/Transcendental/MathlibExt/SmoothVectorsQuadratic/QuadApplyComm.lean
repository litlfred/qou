import QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic.QuadMapConj

/-!
# Invariant quadratic elements act on the smooth vectors and commute with the smoothing operators, step 4 of 7: `quad_apply_comm`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic`.

Archimedean step: T3 `SmoothVectors.quad_apply_comm`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology TensorProduct InnerProductSpace

section

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

/-- **An invariant tensor commutes with the group.** -/
theorem quad_apply_comm {t : A ⊗[ℝ] A} {g : Aˣ} (ht : TensorProduct.map (conj g) (conj g) t = t)
    (v : smoothVectors π) : quad π t (restrict π g v) = restrict π g (quad π t v) := by
  have h := quad_map_conj π g t v
  rwa [ht] at h

end

end MathlibExt.SmoothVectors
