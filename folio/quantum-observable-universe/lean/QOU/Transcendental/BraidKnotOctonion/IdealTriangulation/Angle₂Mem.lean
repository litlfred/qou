import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.Angle₁Mem

/-!
# `IdealTriangulation`, step 2 of 12: `angle₂_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 angle₂_mem
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTetrahedron
variable (T : IdealTetrahedron)

theorem angle₂_mem : 0 < T.angle₂ ∧ T.angle₂ < π :=
  arg_mem_Ioo_of_im_pos _ (tet_im_pos _ T.im_pos).1

end IdealTetrahedron
end QOU.MathlibExt
