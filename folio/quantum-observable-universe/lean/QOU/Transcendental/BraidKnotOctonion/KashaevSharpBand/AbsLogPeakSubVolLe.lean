import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.PeakMainEqVol

/-!
# `abs_log_peak_sub_vol_le`

One link of `QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand`:
KashaevSharpBand.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 abs_log_peak_sub_vol_le
-/
namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The saddle grid angle `θ* = ⌊5N/6⌋·π/N`. -/
noncomputable def saddleAngle (N : ℕ) : ℝ := ((5 * N / 6 : ℕ) : ℝ) * π / N

/-- The centre correction `c_N = log(2N sin θ*) + (π/6N)·cot θ*`. -/
noncomputable def bandCentre (N : ℕ) : ℝ :=
  Real.log (2 * N * Real.sin (saddleAngle N))
    + (π / (6 * N)) * (Real.cos (saddleAngle N) / Real.sin (saddleAngle N))

/-- The explicit error `e_N` of `log_kashaevProd_argmax` (the same expression). -/
noncomputable def bandPeakErr (N : ℕ) : ℝ :=
  2 * (1 / (144 * ((5 * N / 6 : ℕ) : ℝ) ^ 2) + 7 / 12 * (π / N) ^ 2
       + (π / N) ^ 2 / (12 * Real.sin (saddleAngle N) ^ 2))
  + (2 * (N : ℝ) / π) * (Real.sqrt 3 * (π / N) ^ 2 / 2 + 4 * (π / N) ^ 3 / 6)

/-- The lower split point `m_N = ⌊√⌊N/6⌋⌋` (inside the Gaussian window). -/
def bandLowerIndex (N : ℕ) : ℕ := Nat.sqrt (N / 6)

/-- The upper split point `w_N = ⌊(2N+5)/3⌋` (inside the secant region). -/
def bandUpperSplit (N : ℕ) : ℕ := (2 * N + 5) / 3

/-- `log g_{k*}` against `N·Vol/2π + c_N`, with error `e_N`. -/
theorem abs_log_peak_sub_vol_le {N : ℕ} (hN : 6 ≤ N) :
    |Real.log (kashaevProd N (5 * N / 6)) - ((N : ℝ) * VOL_4_1 / (2 * π) + bandCentre N)|
      ≤ bandPeakErr N := by
  have h := log_kashaevProd_argmax hN
  rw [← peak_main_eq_vol N]
  unfold bandCentre bandPeakErr saddleAngle
  convert h using 2
  ring

end QOU.Knot.FigureEightVolume
