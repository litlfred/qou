import QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra.BlochWignerLobEqZeroOfImEqZero
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeConst
import BraidKnotOctonion.ShapeParameter

/-!
# `FlatTetrahedra`, step 4 of 8: `volume_eq_zero_of_flat`

Split from `QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 volume_eq_zero_of_flat
-/

namespace QOU.Knot.FlatTet
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.MathlibExt

/-! ## §2 — shapes without a positivity requirement

`Shape` is `IdealTetrahedron` minus `im_pos`: any `z ∈ ℂ ∖ {0, 1}`.  Flat shapes are
allowed, which is the entire point. -/

namespace Shape

variable (S : Shape)

/-- The volume contributed by this shape.  Defined for flat shapes too, where it is `0`. -/
noncomputable def volume : ℝ := BlochWigner_lob S.z

/-- **A flat shape has zero volume.** -/
theorem volume_eq_zero_of_flat (h : S.IsFlat) : S.volume = 0 :=
  BlochWigner_lob_eq_zero_of_im_eq_zero h
end Shape
end QOU.Knot.FlatTet
