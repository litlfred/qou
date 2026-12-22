import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.HasDerivAtPhiPrime
import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.PhiRiemannSumBracket
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectSubMidpointLe
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.SmoothDefectSqueeze
import QOU.Core.KashaevLevelProduct

/-!
# `LogSineSharpConstant`, step 8 of 10: `sum_phiDeriv_telescope`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 sum_phiDeriv_telescope
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The two Riemann sums differ by exactly the endpoint gap** — the
    telescope that makes the Euler–Maclaurin error `O(h²)` rather than `O(h)`. -/
theorem sum_phiDeriv_telescope {h : ℝ} {n : ℕ} (hn : 1 ≤ n) :
    (∑ i ∈ Finset.Ico 1 n, phiDeriv ((i : ℝ) * h))
        - ∑ i ∈ Finset.Ico 1 n, phiDeriv (((i : ℝ) + 1) * h)
      = phiDeriv h - phiDeriv ((n : ℝ) * h) := by
  have hg := sum_Ico_one_telescope (fun k : ℕ => phiDeriv ((k : ℝ) * h)) hn
  push_cast at hg
  rw [Finset.sum_sub_distrib] at hg
  simp only [one_mul] at hg
  linarith
end QOU.Knot.FigureEightVolume
