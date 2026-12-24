import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.HasDerivAtPhiPrime
import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.SumPhiDerivTelescope
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectSubMidpointLe
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.SmoothDefectSqueeze
import QOU.Core.KashaevLevelProduct

/-!
# `LogSineSharpConstant`, step 9 of 10: `phi_smooth_defect_sharp`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 phi_smooth_defect_sharp
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **L4-1 sharp constant (step 3, final form).**  The interior-cell smooth
    defect equals the first Euler–Maclaurin term to within `O(h²)`:

        | Σ_{i=1}^{n−1} ∫_{cell_i} (φ(x_{i+1}) − φ(u)) du
              −  (h/2)·(φ(nh) − φ(h)) |   ≤   (h²/2)·(φ′(h) − φ′(nh)).

    This is the `½` that `LogSineSmoothPart.smooth_defect_squeeze` provably
    cannot pin (measured: `computations/logsine_smooth_defect_constant.py`,
    where the scaled defect converges to the *midpoint* of the squeeze
    interval, whose width does not shrink).  Effective and hypothesis-light:
    valid for every `0 < h` and every `n ≥ 1` with `nh < π`; no limit is
    taken, and no modulus of continuity is carried. -/
theorem phi_smooth_defect_sharp {h : ℝ} (hh : 0 < h) {n : ℕ} (hn : 1 ≤ n)
    (hnπ : (n : ℝ) * h < π) :
    |(∑ i ∈ Finset.Ico 1 n,
        ∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
          (phi (((i : ℝ) + 1) * h) - phi u))
        - h / 2 * (phi ((n : ℝ) * h) - phi h)|
      ≤ h ^ 2 / 2 * (phiDeriv h - phiDeriv ((n : ℝ) * h)) := by
  obtain ⟨hS1, hS2⟩ := phi_interior_bracket hh hnπ
  obtain ⟨hI1, hI2⟩ := phi_riemann_sum_bracket hh hn hnπ
  have htel := sum_phiDeriv_telescope (h := h) hn
  have hhalf : (0 : ℝ) ≤ h / 2 := by linarith
  have e1 := mul_le_mul_of_nonneg_left hI1 hhalf
  have e2 := mul_le_mul_of_nonneg_left hI2 hhalf
  rw [← htel, abs_le]
  constructor <;> nlinarith [hS1, hS2, e1, e2]

end QOU.Knot.FigureEightVolume
