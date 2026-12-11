import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `vol41_eq_two_regular_tetrahedra`

One link of `QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand`:
KashaevSharpBand.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 vol41_eq_two_regular_tetrahedra
-/
namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Two regular ideal tetrahedra.**  `Vol(4₁) = 2 · (3Λ(π/3))`. -/
theorem vol41_eq_two_regular_tetrahedra : VOL_4_1 = 2 * (3 * Lob (π / 3)) := by
  have h := three_Lob_pi_div_three
  unfold Lob
  show 2 * Cl_2 (π / 3) = _
  rw [h]

end QOU.Knot.FigureEightVolume
