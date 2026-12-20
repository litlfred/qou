import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeEqDilog

/-!
# `IdealTriangulation`, step 6 of 12: `law_of_sines`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 law_of_sines
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTetrahedron
variable (T : IdealTetrahedron)

/-- The ideal-tetrahedron law of sines, `‖z‖ = sin θ₂ / sin θ₃`. -/
theorem law_of_sines :
    ‖(T.shape : ℂ)‖ = Real.sin T.angle₂ / Real.sin T.angle₃ :=
  QOU.Knot.IdealTet.norm_eq_sin_div_sin T.im_pos

end IdealTetrahedron
end QOU.MathlibExt
