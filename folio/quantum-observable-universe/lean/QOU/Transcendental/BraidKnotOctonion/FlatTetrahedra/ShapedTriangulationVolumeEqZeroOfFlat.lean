import QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra.VolumeEqZeroOfFlat
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeConst
import BraidKnotOctonion.ShapeParameter

/-!
# `FlatTetrahedra`, step 5 of 8: `ShapedTriangulation.volume_eq_zero_of_flat`

Split from `QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 ShapedTriangulation.volume_eq_zero_of_flat
-/

namespace QOU.Knot.FlatTet
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.MathlibExt
namespace Shape
variable (S : Shape)

end Shape

/-- Every `IdealTetrahedron` is a `Shape` — the positivity requirement is dropped, not
contradicted, so all existing results remain available. -/
noncomputable def _root_.QOU.MathlibExt.IdealTetrahedron.toShape
    (T : IdealTetrahedron) : Shape :=
  ⟨T.shape, T.shape_ne_zero, fun h => by
    have := T.im_pos; rw [h] at this; simp at this⟩

/-! ## §3 — volume of a shaped triangulation (gluing equations: `BraidKnotOctonion/ShapeParameter.lean`) -/

variable {n : ℕ}

/-- Total volume — well defined with flat shapes present, which contribute `0`. -/
noncomputable def ShapedTriangulation.volume (T : ShapedTriangulation n) : ℝ :=
  ∑ i, (T.tet i).volume

/-- **If every shape is flat the total volume is zero.** -/
theorem ShapedTriangulation.volume_eq_zero_of_flat (T : ShapedTriangulation n)
    (h : ∀ i, (T.tet i).IsFlat) : T.volume = 0 := by
  unfold ShapedTriangulation.volume
  exact Finset.sum_eq_zero fun i _ => (T.tet i).volume_eq_zero_of_flat (h i)
end QOU.Knot.FlatTet
