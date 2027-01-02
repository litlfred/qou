import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsReflection

/-!
# Reflections have order two

Archimedean step: T3 `IsModel.sq_eq_one`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- A permutation that agrees with conjugation at a point without symmetries has order two. -/
theorem IsModel.sq_eq_one (h : IsModel E) (S : Symmetries E) {σ : Perm (Fin 5)} {x : X} (hx : shape (E x) ∈ (TriC ℝ))
    (hσ : S.kappa x = S.act σ x) : σ * σ = 1 := by
  refine h.free S hx ?_
  change S.act (σ * σ) x = x
  rw [(h.act_laws S).2.1, ← hσ, ← (h.kappa_laws S).2, ← hσ, (h.kappa_laws S).1]

end QOU.Brings.CurveChambers
