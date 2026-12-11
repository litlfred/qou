import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.Vol41EqTwoRegularTetrahedra

/-!
# `peak_main_eq_vol`

One link of `QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand`:
KashaevSharpBand.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 peak_main_eq_vol
-/
namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The peak's leading term is the volume.**
    `−(2N/π)·Λ(5π/6) = N·Vol(4₁)/2π`, from `Λ(5π/6) = Cl₂(5π/3)/2 = −Cl₂(π/3)/2`. -/
theorem peak_main_eq_vol (N : ℕ) :
    -(2 * (N : ℝ) / π) * Lob (5 * π / 6) = (N : ℝ) * VOL_4_1 / (2 * π) := by
  have hpi := Real.pi_pos
  have h : Lob (5 * π / 6) = -Cl_2 (π / 3) / 2 := by
    unfold Lob
    rw [show 2 * (5 * π / 6) = 2 * π - π / 3 by ring, Cl_2_two_pi_sub]
  rw [h]
  show _ = (N : ℝ) * (2 * Cl_2 (π / 3)) / (2 * π)
  field_simp

end QOU.Knot.FigureEightVolume
