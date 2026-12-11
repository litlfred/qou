import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.BelowLe

/-!
# `gaussWindowErr_div_winG'`

One link of `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut`:
The 4₁ constant as an explicit per-level cut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 gaussWindowErr_div_winG'
-/

namespace QOU.Knot.FigureEightVolume

open Real Filter Topology

/-- `E/G = X + e^{L²/a}·Y·s`. -/
theorem gaussWindowErr_div_winG' {N W : ℕ} (hN : 6 ≤ N) :
    gaussWindowErr (kashaevGaussCoeff N (5 * N / 6)) (kashaevTilt N (5 * N / 6)) (W)
        / winG N
      = winX N + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
          * (Real.exp (-kashaevGaussCoeff N (5 * N / 6) * ((W : ℝ) + 1) ^ 2 / 4)
            * (1 + 2 * Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)
                 / (1 - Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4))))
          * winS N := by
  have hpi := Real.pi_pos
  set a := kashaevGaussCoeff N (5 * N / 6) with ha
  set L := kashaevTilt N (5 * N / 6) with hL
  have hapos : 0 < a := gaussCoeff_pos hN
  have hsq : 0 < Real.sqrt (π / a) := Real.sqrt_pos.mpr (by positivity)
  have hss : Real.sqrt (π / a) * winS N = 1 := by
    rw [winS, ← ha, ← Real.sqrt_mul (by positivity)]
    rw [show π / a * (a / π) = 1 by field_simp, Real.sqrt_one]
  have haL : a * (L / a) ^ 2 = L ^ 2 / a := by field_simp
  have hG : winG N = Real.exp (L ^ 2 / a) * Real.sqrt (π / a) := rfl
  rw [hG, div_eq_iff (by positivity)]
  unfold gaussWindowErr winX
  rw [← ha, haL]
  have e1 : Real.exp (L ^ 2 / a) * (Real.sqrt (π / a) * winS N) = Real.exp (L ^ 2 / a) := by
    rw [hss, mul_one]
  first
  | linear_combination (Real.exp (-a * ((W : ℝ) + 1) ^ 2 / 4)
      * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4)))) * Real.exp (L ^ 2 / a) ^ 2 * hss
  | linear_combination (-(Real.exp (-a * ((W : ℝ) + 1) ^ 2 / 4)
      * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4))))) * Real.exp (L ^ 2 / a) ^ 2 * hss

end QOU.Knot.FigureEightVolume
