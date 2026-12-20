import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol

/-!
# `BorromeanLevelCut`, step 2 of 7: `borromeanFunctional_ge_near_saddle`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BorromeanLevelCut.lean`, which holds step 1.

Archimedean step: T2 borromeanFunctional_ge_near_saddle
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The Borromean functional just below its saddle, one-sided and explicit.**
    For `7π/12 ≤ a ≤ 3π/4`, `G(a) ≥ 4·Cl₂(π/2) − 8·log 2·(3π/4 − a)`.

    Mean value theorem with `G′(c) = 8·log(2 sin c) − 4·log(2 sin(2c − π))`:
    `2 sin c ≤ 2` and `2 sin(2c − π) ≥ 2 sin(π/6) = 1` on this window. -/
theorem borromeanFunctional_ge_near_saddle {a : ℝ}
    (hlo : 7 * π / 12 ≤ a) (hhi : a ≤ 3 * π / 4) :
    4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - 8 * Real.log 2 * (3 * π / 4 - a)
      ≤ borromeanFunctional a := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le hhi with hae | halt
  · rw [hae, borromeanFunctional_three_quarters]; simp
  · obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope borromeanFunctional
      (fun t => 8 * Real.log (2 * Real.sin t) - 4 * Real.log (2 * Real.sin (2 * t - π)))
      halt continuous_borromeanFunctional.continuousOn
      (fun t ht => hasDerivAt_borromeanFunctional (by linarith [ht.1]) (by linarith [ht.2]))
    have hsinc : 0 < Real.sin c :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith [hc.1]) (by linarith [hc.2])
    have hlogc : Real.log (2 * Real.sin c) ≤ Real.log 2 :=
      Real.log_le_log (by positivity) (by linarith [Real.sin_le_one c])
    have hsin6 : 1 / 2 ≤ Real.sin (2 * c - π) := by
      rw [← Real.sin_pi_div_six]
      exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith [hc.2])
        (by linarith [hc.1])
    have hlog2c : 0 ≤ Real.log (2 * Real.sin (2 * c - π)) :=
      Real.log_nonneg (by linarith)
    have hd : 0 < 3 * π / 4 - a := by linarith
    have hslope : borromeanFunctional (3 * π / 4) - borromeanFunctional a
        = (8 * Real.log (2 * Real.sin c) - 4 * Real.log (2 * Real.sin (2 * c - π)))
          * (3 * π / 4 - a) := by
      rw [hcd, div_mul_cancel₀ _ (ne_of_gt hd)]
    have hm : (8 * Real.log (2 * Real.sin c) - 4 * Real.log (2 * Real.sin (2 * c - π)))
          * (3 * π / 4 - a) ≤ 8 * Real.log 2 * (3 * π / 4 - a) :=
      mul_le_mul_of_nonneg_right (by linarith) (le_of_lt hd)
    rw [borromeanFunctional_three_quarters] at hslope
    linarith

end QOU.Knot.FigureEightVolume
