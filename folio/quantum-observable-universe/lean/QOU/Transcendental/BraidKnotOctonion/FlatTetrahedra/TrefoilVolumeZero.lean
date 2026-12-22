import QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra.ShapedTriangulationVolumeEqZeroOfFlat
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeConst
import BraidKnotOctonion.ShapeParameter

/-!
# `FlatTetrahedra`, step 6 of 8: `trefoil_volume_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 trefoil_volume_zero
-/

namespace QOU.Knot.FlatTet
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.MathlibExt
variable {n : ℕ}

/-! ## §4 — the trefoil, worked

SnapPy's `3₁` triangulation has two tetrahedra with shapes `−1` and `2`, and edge
exponent rows `[1,2,2, 2,1,2]` and `[1,0,0, 0,1,0]`.  Both edge equations hold, both
shapes are flat, and the volume is `0`. -/

-- `trefoilShape₀`, `trefoilShape₁`, `trefoilTriangulation`: `BraidKnotOctonion/ShapeParameter.lean`.

-- `trefoil_edge_zero`, `trefoil_edge_one`, `trefoil_flat` (the edge equations and flatness,
-- rational arithmetic): `BraidKnotOctonion/ShapeParameter.lean`, beside the shapes.

/-- **The trefoil triangulation has volume zero** — every tetrahedron is flat. -/
theorem trefoil_volume_zero : trefoilTriangulation.volume = 0 :=
  trefoilTriangulation.volume_eq_zero_of_flat trefoil_flat
end QOU.Knot.FlatTet
