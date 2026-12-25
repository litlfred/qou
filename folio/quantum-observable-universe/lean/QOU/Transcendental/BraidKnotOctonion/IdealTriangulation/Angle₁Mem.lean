import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation

/-!
# `IdealTriangulation`, step 1 of 12: `angle₁_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 angle₁_mem
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTetrahedron
variable (T : IdealTetrahedron)

theorem angle₁_mem : 0 < T.angle₁ ∧ T.angle₁ < π :=
  arg_mem_Ioo_of_im_pos _ T.im_pos

end IdealTetrahedron
end QOU.MathlibExt
