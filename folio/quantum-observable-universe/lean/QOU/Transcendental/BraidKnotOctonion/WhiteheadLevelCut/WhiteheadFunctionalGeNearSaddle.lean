import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoLogWhiteheadKashaevVol

/-!
# `WhiteheadLevelCut`, step 2 of 5: `whiteheadFunctional_ge_near_saddle`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `WhiteheadLevelCut.lean`, which holds step 1.

Archimedean step: T2 whiteheadFunctional_ge_near_saddle
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The Whitehead functional just below its saddle, one-sided and explicit.**
    For `π/6 ≤ y ≤ π/4`, `WF(y) ≥ 4·Cl₂(π/2) − 4·log 2·(π/4 − y)`.

    Mean value theorem with `WF′(c) = −4·log(2 sin c) + 4·log(2 sin(c + π/2))`:
    `2 sin(c + π/2) ≤ 2` and `2 sin c ≥ 2 sin(π/6) = 1` on this window. -/
theorem whiteheadFunctional_ge_near_saddle {y : ℝ}
    (hlo : π / 6 ≤ y) (hhi : y ≤ π / 4) :
    4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - 4 * Real.log 2 * (π / 4 - y)
      ≤ whiteheadFunctional y := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le hhi with hye | hylt
  · rw [hye, whiteheadFunctional_quarter]; simp
  · obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope whiteheadFunctional
      (fun t => -4 * Real.log (2 * Real.sin t) + 4 * Real.log (2 * Real.sin (t + π / 2)))
      hylt continuous_whiteheadFunctional.continuousOn
      (fun t ht => hasDerivAt_whiteheadFunctional (by linarith [ht.1]) (by linarith [ht.2]))
    have hsin6 : 1 / 2 ≤ Real.sin c := by
      rw [← Real.sin_pi_div_six]
      exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith [hc.2])
        (by linarith [hc.1])
    have hlogc : 0 ≤ Real.log (2 * Real.sin c) := Real.log_nonneg (by linarith)
    have hsinc2 : 0 < Real.sin (c + π / 2) :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith [hc.1]) (by linarith [hc.2])
    have hlog2c : Real.log (2 * Real.sin (c + π / 2)) ≤ Real.log 2 :=
      Real.log_le_log (by positivity) (by linarith [Real.sin_le_one (c + π / 2)])
    have hd : 0 < π / 4 - y := by linarith
    have hslope : whiteheadFunctional (π / 4) - whiteheadFunctional y
        = (-4 * Real.log (2 * Real.sin c) + 4 * Real.log (2 * Real.sin (c + π / 2)))
          * (π / 4 - y) := by
      rw [hcd, div_mul_cancel₀ _ (ne_of_gt hd)]
    have hm : (-4 * Real.log (2 * Real.sin c) + 4 * Real.log (2 * Real.sin (c + π / 2)))
          * (π / 4 - y) ≤ 4 * Real.log 2 * (π / 4 - y) :=
      mul_le_mul_of_nonneg_right (by linarith) (le_of_lt hd)
    rw [whiteheadFunctional_quarter] at hslope
    linarith

end QOU.Knot.FigureEightVolume
