import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut.SaddleGridMem
import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# `KashaevLevelCut`, step 3 of 6: `clausen_le_near_saddle`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevLevelCut.lean`, which holds step 1.

Archimedean step: T2 clausen_le_near_saddle
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Clausen near its minimum, one-sided and explicit.**  For
    `5π/3 − 5π/(3N) ≤ x ≤ 5π/3` and `N ≥ 6`,
    `clausen x ≤ −Cl₂(π/3) + log 2 · (5π/3 − x)`.

    Mean value theorem with `Cl₂′(t) = −log(2 sin(t/2))` and `2 sin(t/2) ≤ 2`. -/
theorem clausen_le_near_saddle {N : ℕ} (hN6 : 6 ≤ N) {x : ℝ}
    (hlo : 5 * π / 3 - 5 * π / (3 * N) ≤ x) (hhi : x ≤ 5 * π / 3) :
    clausen x ≤ -ClausenFunctionMathlibFiller.Cl_2 (π / 3) + Real.log 2 * (5 * π / 3 - x) := by
  have hpi := Real.pi_pos
  have hNpos : (6:ℝ) ≤ N := by exact_mod_cast hN6
  have hstep : 5 * π / (3 * N) ≤ 5 * π / 18 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have hx0 : 0 < x := by linarith
  have h53 : clausen (5 * π / 3) = -ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
    have heq : clausen (5 * π / 3) = ClausenFunctionMathlibFiller.Cl_2 (5 * π / 3) :=
      clausen_eq_series ⟨by linarith, by linarith⟩
    have h2 := Cl_2_two_pi_sub (π / 3)
    rw [show 2 * π - π / 3 = 5 * π / 3 by ring] at h2
    rw [heq, h2]
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  rcases eq_or_lt_of_le hhi with hxe | hxlt
  · rw [hxe, h53]; simp
  · obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope clausen
      (fun t => -Real.log (2 * Real.sin (t / 2))) hxlt
      continuous_clausen.continuousOn
      (fun t ht => hasDerivAt_clausen (by linarith [ht.1]) (by linarith [ht.2]))
    have hsinpos : 0 < Real.sin (c / 2) :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith [hc.1]) (by linarith [hc.2])
    have hlogc : Real.log (2 * Real.sin (c / 2)) ≤ Real.log 2 :=
      Real.log_le_log (by positivity) (by linarith [Real.sin_le_one (c / 2)])
    have hd : 0 < 5 * π / 3 - x := by linarith
    have hslope : clausen (5 * π / 3) - clausen x
        = -Real.log (2 * Real.sin (c / 2)) * (5 * π / 3 - x) := by
      rw [hcd, div_mul_cancel₀ _ (ne_of_gt hd)]
    have hm : Real.log (2 * Real.sin (c / 2)) * (5 * π / 3 - x)
        ≤ Real.log 2 * (5 * π / 3 - x) :=
      mul_le_mul_of_nonneg_right hlogc (le_of_lt hd)
    linarith [h53]

end QOU.Knot.FigureEightVolume
