import QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra.TrefoilVolumeZero
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeConst
import BraidKnotOctonion.ShapeParameter

/-!
# `FlatTetrahedra`, step 7 of 8: `edge_equations_do_not_detect_hyperbolicity`

Split from `QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 edge_equations_do_not_detect_hyperbolicity
-/

namespace QOU.Knot.FlatTet
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.MathlibExt
variable {n : ℕ}

/-- **The headline, stated as one theorem: the edge equations do not detect
hyperbolicity.**

The trefoil complement is Seifert fibred, not hyperbolic, yet its shapes satisfy the edge
equations and have volume `0`.  So satisfying the gluing equations is *not* sufficient for
a geometric solution — positivity of the imaginary parts is the missing condition, and it
is exactly what `IdealTetrahedron.im_pos` supplies. -/
theorem edge_equations_do_not_detect_hyperbolicity :
    (trefoilShape₀.param 0 * trefoilShape₁.param 1 = 1)
      ∧ (∀ i, (trefoilTriangulation.tet i).IsFlat)
      ∧ trefoilTriangulation.volume = 0 :=
  ⟨trefoil_edge_one, trefoil_flat, trefoil_volume_zero⟩

end QOU.Knot.FlatTet
