import QOU.Transcendental.BraidKnotOctonion.M004VolumeMaximum.IsMaxIffRegular
import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave
import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave.M004VolConcaveOn
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `M004VolumeMaximum`, step 4 of 4: `totalVol_regularPoint`

Split from `QOU.Transcendental.BraidKnotOctonion.M004VolumeMaximum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 totalVol_regularPoint
-/


namespace QOU.Knot.M004VolumeMaximum

open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Knot.MultiTetVolumeConcave
open _root_.IdealTetrahedronConcavity


/-- The maximum value is `2·Cl₂(π/3)` — twice the regular tetrahedron's
Lobachevsky sum (`volChart_max_value`). A value of the analytic functional only;
see the module docstring. -/
theorem totalVol_regularPoint :
    totalVol regularPoint = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  have h : tetVol ((Real.pi / 3, Real.pi / 3) : ℝ × ℝ) = ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) :=
    volChart_max_value
  simp only [totalVol, Fin.sum_univ_two, regularPoint, Matrix.cons_val_zero,
    Matrix.cons_val_one, h]
  ring


end QOU.Knot.M004VolumeMaximum
