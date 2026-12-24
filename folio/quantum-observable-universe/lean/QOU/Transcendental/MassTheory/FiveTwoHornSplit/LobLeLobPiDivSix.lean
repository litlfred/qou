import QOU.Transcendental.MassTheory.FiveTwoHornSplit.NormOhtsukiSumLeExp

/-!
# `FiveTwoHornSplit`, step 18 of 20: `Lob_le_Lob_pi_div_six`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T3 Lob_le_Lob_pi_div_six
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

theorem Lob_le_Lob_pi_div_six {θ : ℝ} (h0 : 0 < θ) (h1 : θ ≤ π / 6) :
    Lob θ ≤ Lob (π / 6) := by
  have hpi := Real.pi_pos
  have hmono : MonotoneOn Lob (Set.Icc θ (π / 6)) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc θ (π / 6))
      continuous_Lob.continuousOn
    · intro t ht
      rw [interior_Icc] at ht
      exact (differentiableAt_Lob (by linarith [ht.1]) (by linarith [ht.2])).differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      have ht0 : 0 < t := by linarith [ht.1]
      have htpi : t < π := by linarith [ht.2]
      rw [deriv_Lob ht0 htpi]
      have hsin0 : 0 < Real.sin t := Real.sin_pos_of_pos_of_lt_pi ht0 htpi
      have hsin : Real.sin t ≤ 1 / 2 := by
        rw [← Real.sin_pi_div_six]
        exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) ht.2.le
      have : Real.log (2 * Real.sin t) ≤ 0 := Real.log_nonpos (by positivity) (by linarith)
      linarith
  exact hmono (Set.left_mem_Icc.mpr h1) (Set.right_mem_Icc.mpr h1) h1

end QOU.Knot.FiveTwoHorn
