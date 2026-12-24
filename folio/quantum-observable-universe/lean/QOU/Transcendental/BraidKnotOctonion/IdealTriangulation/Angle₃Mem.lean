import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.Angle₂Mem

/-!
# `IdealTriangulation`, step 3 of 12: `angle₃_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 angle₃_mem
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTetrahedron
variable (T : IdealTetrahedron)

theorem angle₃_mem : 0 < T.angle₃ ∧ T.angle₃ < π :=
  arg_mem_Ioo_of_im_pos _ (tet_im_pos _ T.im_pos).2

end IdealTetrahedron
end QOU.MathlibExt
