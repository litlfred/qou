import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeEqLobSum

/-!
# `IdealTriangulation`, step 5 of 12: `volume_eq_dilog`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTriangulation` so that each module carries one archimedean step.
The file's overview is in `IdealTriangulation.lean`. Statement and proof unchanged.

Archimedean step: T3 volume_eq_dilog
-/

namespace QOU.MathlibExt
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open scoped UpperHalfPlane
namespace IdealTetrahedron
variable (T : IdealTetrahedron)

/-- **The volume in dilogarithm form** — Neumann–Zagier eq. (38)/(39).

Equal to the angle form by `KummerRadial.kummer`.  Writing both and calling them
equal is precisely the transport `BlochWignerLobachevsky.lean` used to forbid;
it is licensed now that Kummer is proved on `{Im z > 0}`, where every
`IdealTetrahedron` lives by construction. -/
theorem volume_eq_dilog :
    T.volume = (cLiTwoExt T.shape).im
      + Real.log ‖(T.shape : ℂ)‖ * Complex.arg (1 - T.shape) :=
  QOU.Knot.KummerRadial.kummer T.im_pos

end IdealTetrahedron
end QOU.MathlibExt
