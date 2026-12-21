import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoMasterErr
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegTwoCl2AtFiveSixths

/-!
# `FigureEightVolumeSqueeze`, step 3 of 7: `abs_deviation_le_masterErr`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_deviation_le_masterErr
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- E5c-4 in `masterErr` form. -/
theorem abs_deviation_le_masterErr {N k : ℕ} (hN : 4 ≤ N) (hk : 1 ≤ k)
    (hkN : k ≤ N - 1) :
    |(π / N) * (∑ j ∈ Finset.Icc 1 k,
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        - (-clausen (2 * ((k : ℝ) * (π / N))) / 2)|
      ≤ masterErr N :=
  abs_deviation_le hN hk hkN


end QOU.Knot.FigureEightVolume
