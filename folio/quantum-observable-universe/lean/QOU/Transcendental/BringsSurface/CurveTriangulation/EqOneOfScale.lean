import QOU.Transcendental.BringsSurface.CurveTriangulation.CommuteOfFix

/-!
# Permutations that fix all coordinates

Archimedean step: T3 `IsModel.eq_one_of_scale`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The coordinates of a point with `P ≠ Q` are distinct, so only the identity fixes them. -/
theorem IsModel.eq_one_of_scale (h : IsModel E) {g : Perm (Fin 5)} {x : X} (hPQ : formP (E x) ≠ formQ (E x))
    (hg : E x ∘ g = (1 : ℂ) • E x) : g = 1 :=
  Equiv.ext fun i => (h.isB x).injective hPQ (by simpa using congrFun hg i)

end QOU.Brings.CurveChambers
