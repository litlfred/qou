import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.LawOfSines

/-!
# `IdealTriangulation`, step 7 of 12: `arg_param`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 arg_param
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTetrahedron
variable (T : IdealTetrahedron)

/-- The argument of the `i`-th edge parameter is the `i`-th dihedral angle. -/
theorem arg_param : ∀ i, (T.param i).arg = ![T.angle₁, T.angle₂, T.angle₃] i
  | 0 => rfl
  | 1 => rfl
  | 2 => rfl

end IdealTetrahedron
end QOU.MathlibExt
