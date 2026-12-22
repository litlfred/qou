import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeEqDilog'

/-!
# `IdealTriangulation`, step 12 of 12: `volume_const`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 volume_const
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTriangulation
variable {n : ℕ} (T : IdealTriangulation n)

@[simp] theorem volume_const (n : ℕ) (S : IdealTetrahedron) :
    (const n S).volume = n * S.volume := by
  simp [volume, const]

end IdealTriangulation
end QOU.MathlibExt
