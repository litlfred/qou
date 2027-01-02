import QOU.Transcendental.BringsSurface.CurveTriangulation.InvariantSmul

/-!
# Shape and orientation of the conjugate point

Archimedean step: T3 `invariant_conj`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- Complex conjugation of the coordinates. -/
noncomputable def conjugate (v : Fin 5 → ℂ) : Fin 5 → ℂ := fun i => conj (v i)

/-- Complex conjugation keeps the shape and reverses the orientation. -/
theorem invariant_conj (v : Fin 5 → ℂ) : shape (conjugate v) = shape v ∧ orient (conjugate v) = -orient v := by
  have hP : formP (conjugate v) = conj (formP v) := formP_map v (starRingEnd ℂ)
  have hQ : formQ (conjugate v) = conj (formQ v) := formQ_map v (starRingEnd ℂ)
  obtain ⟨h1, h2, h3⟩ := fold_conj (formP v) (formQ v)
  constructor
  · rw [shape, hP, hQ, h2, shape]
  · rw [orient, hP, hQ, h1, h3, orient, neg_div]

end QOU.Brings.CurveChambers
