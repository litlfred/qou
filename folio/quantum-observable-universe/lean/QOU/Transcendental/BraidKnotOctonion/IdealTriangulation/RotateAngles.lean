import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.ArgParam

/-!
# `IdealTriangulation`, step 8 of 12: `rotate_angles`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 rotate_angles
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTetrahedron
variable (T : IdealTetrahedron)

/-- **The dihedral angles cycle under relabelling.** -/
theorem rotate_angles :
    T.rotate.angle₁ = T.angle₂ ∧ T.rotate.angle₂ = T.angle₃
      ∧ T.rotate.angle₃ = T.angle₁ := by
  refine ⟨rfl, ?_, ?_⟩
  · show tetAngle₂ (1 / (1 - T.shape)) = tetAngle₃ T.shape
    unfold tetAngle₂ tetAngle₃
    rw [T.shape_cycle₂ T.shape_ne_zero T.one_sub_shape_ne_zero]
  · show tetAngle₃ (1 / (1 - T.shape)) = tetAngle₁ T.shape
    unfold tetAngle₃ tetAngle₁
    rw [T.shape_cycle₃]

end IdealTetrahedron
end QOU.MathlibExt
