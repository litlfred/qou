import QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic.QuadTmul

/-!
# Invariant quadratic elements act on the smooth vectors and commute with the smoothing operators, step 2 of 7: `lieHom_conj_apply`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic`.

Archimedean step: T3 `SmoothVectors.lieHom_conj_apply`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology TensorProduct InnerProductSpace

section

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

/-- The conjugation by a unit. -/
noncomputable def conj (g : Aˣ) : A →ₗ[ℝ] A :=
  LinearMap.mulRight ℝ (↑g⁻¹ : A) ∘ₗ LinearMap.mulLeft ℝ (g : A)

/-- The action of the group on the smooth vectors. -/
def restrict (g : Aˣ) : Module.End ℝ (smoothVectors π) where
  toFun v := ⟨π g v, apply_mem v.2 g⟩
  map_add' v w := Subtype.ext (map_add (π g) v.1 w.1)
  map_smul' c v := Subtype.ext (map_smul (π g) c v.1)

theorem lieHom_conj_apply (g : Aˣ) (x : A) (v : smoothVectors π) :
    lieHom π (conj g x) (restrict π g v) = restrict π g (lieHom π x v) :=
  Subtype.ext (lieHom_conj g x v)

end

end MathlibExt.SmoothVectors
