import QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra.BlochWignerLobOfReal
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeConst
import BraidKnotOctonion.ShapeParameter

/-!
# `FlatTetrahedra`, step 3 of 8: `BlochWigner_lob_eq_zero_of_im_eq_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 BlochWigner_lob_eq_zero_of_im_eq_zero
-/

namespace QOU.Knot.FlatTet
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.MathlibExt

/-- **Flat ⇒ zero volume**, in the form the geometry layer wants: a shape with vanishing
imaginary part contributes nothing. -/
theorem BlochWigner_lob_eq_zero_of_im_eq_zero {z : ℂ} (hz : z.im = 0) :
    BlochWigner_lob z = 0 := by
  have : z = ((z.re : ℝ) : ℂ) := by
    apply Complex.ext <;> simp [hz]
  rw [this]
  exact BlochWigner_lob_ofReal _
end QOU.Knot.FlatTet
