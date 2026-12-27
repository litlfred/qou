import QOU.Core.AngledGluingWalk

/-!
# The rotation of the sides at a vertex moves no side to the vertex
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

theorem rotFace_facts : ∀ v k : Fin 4, v ≠ k → rotFace v k ≠ v ∧ rotFace v k ≠ k ∧ rotFace v (rotFace v k) ≠ v ∧ rotFace v (rotFace v k) ≠ k ∧
    rotFace v k ≠ rotFace v (rotFace v k) := by decide

end QOU.Core.AngledGluing
