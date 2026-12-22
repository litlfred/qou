import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.Angle₃Mem

/-!
# `IdealTriangulation`, step 4 of 12: `volume_eq_lob_sum`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 volume_eq_lob_sum
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTetrahedron
variable (T : IdealTetrahedron)

theorem volume_eq_lob_sum :
    T.volume = Lob T.angle₁ + Lob T.angle₂ + Lob T.angle₃ := rfl

end IdealTetrahedron
end QOU.MathlibExt
