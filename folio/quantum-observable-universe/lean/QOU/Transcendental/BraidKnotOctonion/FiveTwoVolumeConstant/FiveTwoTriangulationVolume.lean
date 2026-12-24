import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoTriangulationMiddleShape

/-!
# `FiveTwoVolumeConstant`, step 11 of 18: `fiveTwoTriangulation_volume`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoTriangulation_volume
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-- **`volume (5₂ triangulation) = VOL_5_2`.**

Not by assuming the shapes are equal — they are not — but because the volume is
invariant under the relabelling that relates them. -/
theorem fiveTwoTriangulation_volume : fiveTwoTriangulation.volume = VOL_5_2 := by
  unfold VOL_5_2
  simp only [QOU.MathlibExt.IdealTriangulation.volume, Fin.sum_univ_three,
    fiveTwoTriangulation_tet_zero, fiveTwoTriangulation_tet_one, fiveTwoTriangulation_tet_two,
    QOU.MathlibExt.IdealTetrahedron.volume_rotate]
  show QOU.MathlibExt.IdealTetrahedron.volume fiveTwoTet
      + QOU.MathlibExt.IdealTetrahedron.volume fiveTwoTet
      + QOU.MathlibExt.IdealTetrahedron.volume fiveTwoTet = _
  unfold QOU.MathlibExt.IdealTetrahedron.volume fiveTwoTet
  rw [QOU.MathlibExt.IdealTetrahedron.ofIm_shape]
  ring

end QOU.Knot.FiveTwoVolume
