import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeDef

/-!
# `IdealTriangulation`, step 11 of 12: `volume_eq_dilog`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 volume_eq_dilog
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTriangulation
variable {n : ℕ} (T : IdealTriangulation n)

/-- The volume in dilogarithm form, termwise. -/
theorem volume_eq_dilog :
    T.volume = ∑ i, ((cLiTwoExt (T.tet i).shape).im
      + Real.log ‖((T.tet i).shape : ℂ)‖ * Complex.arg (1 - (T.tet i).shape)) :=
  Finset.sum_congr rfl fun i _ => (T.tet i).volume_eq_dilog

end IdealTriangulation
end QOU.MathlibExt
