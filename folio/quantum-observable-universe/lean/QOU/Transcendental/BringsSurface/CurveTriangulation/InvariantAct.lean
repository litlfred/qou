import QOU.Transcendental.BringsSurface.CurveTriangulation.EqOf

/-!
# Permutations keep shape and orientation

Archimedean step: T3 `IsModel.invariant_act`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- Permuting the coordinates keeps shape and orientation. -/
theorem IsModel.invariant_act (h : IsModel E) (S : Symmetries E) (g : Perm (Fin 5)) (x : X) :
    shape (E (S.act g x)) = shape (E x) ∧ orient (E (S.act g x)) = orient (E x) := by
  obtain ⟨c, hc, h1⟩ := S.act_spec g x
  rw [h1, (invariant_smul _ hc).1, (invariant_smul _ hc).2]
  simp only [shape, orient, formP, formQ, (h.isB x).e4_comp, e5_comp, and_self]

end QOU.Brings.CurveChambers
