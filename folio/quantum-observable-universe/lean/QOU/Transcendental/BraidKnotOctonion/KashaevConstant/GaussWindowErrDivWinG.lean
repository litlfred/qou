import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoWinU

/-!
# `KashaevConstant`, step 32 of 37: `gaussWindowErr_div_winG`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 gaussWindowErr_div_winG
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `E/G = X + e^{L²/a}·Y·s`. -/
theorem gaussWindowErr_div_winG {N : ℕ} (hN : 6 ≤ N) :
    gaussWindowErr (kashaevGaussCoeff N (5 * N / 6)) (kashaevTilt N (5 * N / 6)) (winW N)
        / winG N
      = winX N + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
          * (Real.exp (-kashaevGaussCoeff N (5 * N / 6) * ((winW N : ℝ) + 1) ^ 2 / 4)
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
  | linear_combination (Real.exp (-a * ((winW N : ℝ) + 1) ^ 2 / 4)
      * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4)))) * Real.exp (L ^ 2 / a) ^ 2 * hss
  | linear_combination (-(Real.exp (-a * ((winW N : ℝ) + 1) ^ 2 / 4)
      * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4))))) * Real.exp (L ^ 2 / a) ^ 2 * hss

end QOU.Knot.FigureEightVolume
