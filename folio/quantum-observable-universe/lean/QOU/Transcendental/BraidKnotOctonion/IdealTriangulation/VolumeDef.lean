import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeRotate

/-!
# `IdealTriangulation`, step 10 of 12: `volume_def`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 volume_def
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTriangulation
variable {n : ℕ} (T : IdealTriangulation n)

@[simp] theorem volume_def : T.volume = ∑ i, (T.tet i).volume := rfl

end IdealTriangulation
end QOU.MathlibExt
