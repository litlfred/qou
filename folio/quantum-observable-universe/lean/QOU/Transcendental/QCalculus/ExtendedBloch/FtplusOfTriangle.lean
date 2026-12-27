import QOU.Transcendental.QCalculus.ExtendedBloch.FTplusTriangle

/-!
# The five-term relation over the upper half plane, and its lifts: `ftplus_of_triangle`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- Neumann's Lemma 2.1, second direction. -/
theorem ftplus_of_triangle {α β : ℝ} (hα : 0 < α) (hβ : 0 < β) (hab : α + β < 1) {y : ℂ}
    (hy : 0 < y.im) : FTplus (α + β * y) y := by
  have hre : ((α : ℂ) + β * y).re = α + β * y.re := by simp
  have him : ((α : ℂ) + β * y).im = β * y.im := by simp
  have hxi : 0 < ((α : ℂ) + β * y).im := by rw [him]; positivity
  have hg : Good ((α : ℂ) + β * y) y := by
    refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
    · have := congrArg im h
      rw [him] at this
      nlinarith
    · rw [h] at hxi; simp at hxi
    · rw [h] at hxi; simp at hxi
    · rw [h] at hy; simp at hy
    · rw [h] at hy; simp at hy
  obtain ⟨hx, -, -, hy1, -⟩ := hg.ne
  refine ⟨hg, fun i => ?_⟩
  fin_cases i
  · exact hxi
  · exact hy
  · refine (div_im_pos_iff hx).mpr ?_
    rw [hre, him]
    nlinarith [mul_pos hα hy]
  · change 0 < (five ((α : ℂ) + β * y) y 3).im
    rw [five_three hg]
    refine (div_im_pos_iff (mul_ne_zero hx hy1)).mpr ?_
    simp only [mul_im, mul_re, sub_im, sub_re, one_im, one_re, hre, him]
    have hq : 0 < α * (1 - α) - 2 * α * β * y.re + β * (1 - β) * (y.re ^ 2 + y.im ^ 2) := by
      have hb : 0 < β * (1 - β) := mul_pos hβ (by linarith)
      have h1 : 0 < α * β * (1 - α - β) := mul_pos (mul_pos hα hβ) (by linarith)
      have h2 : β * (1 - β) * (α * (1 - α) - 2 * α * β * y.re
          + β * (1 - β) * (y.re ^ 2 + y.im ^ 2))
          = (β * (1 - β) * y.re - α * β) ^ 2 + α * β * (1 - α - β)
            + (β * (1 - β) * y.im) ^ 2 := by ring
      refine (mul_pos_iff_of_pos_left hb).mp ?_
      rw [h2]
      positivity
    have := mul_pos hy hq
    nlinarith
  · refine (div_im_pos_iff hy1).mpr ?_
    simp only [sub_im, one_im, sub_re, one_re, hre, him]
    nlinarith [mul_pos (show 0 < 1 - α - β by linarith) hy]

end ExtendedBloch
