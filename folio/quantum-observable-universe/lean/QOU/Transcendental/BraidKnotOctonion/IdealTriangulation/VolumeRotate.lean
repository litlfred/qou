import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.RotateAngles

/-!
# `IdealTriangulation`, step 9 of 12: `volume_rotate`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 volume_rotate
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTetrahedron
variable (T : IdealTetrahedron)

/-- **The volume is invariant under relabelling** — the three `Λ` terms are
merely permuted. -/
@[simp] theorem volume_rotate : T.rotate.volume = T.volume := by
  obtain ⟨h1, h2, h3⟩ := T.rotate_angles
  rw [volume_eq_lob_sum, volume_eq_lob_sum, h1, h2, h3]
  ring

end IdealTetrahedron
end QOU.MathlibExt
