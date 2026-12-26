import QOU.Transcendental.QCalculus.ExtendedBloch.AltSumOfReal

/-!
# The five-term relation over the upper half plane, and its lifts: `FTplus.triangle`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-! ### The upper half plane -/

/-- Neumann's Lemma 2.1, first direction: `x` lies inside the triangle `0, 1, y`. -/
theorem FTplus.triangle {x y : ℂ} (h : FTplus x y) :
    0 < y.im ∧ ∃ α β : ℝ, 0 < α ∧ 0 < β ∧ α + β < 1 ∧ x = α + β * y := by
  obtain ⟨hg, hi⟩ := h
  obtain ⟨hx, -, -, hy1, -⟩ := hg.ne
  have hxi : 0 < x.im := hi 0
  have hyi : 0 < y.im := hi 1
  have h2 : 0 < y.im * x.re - y.re * x.im := (div_im_pos_iff hx).mp (hi 2)
  have h4 := (div_im_pos_iff hy1).mp (hi 4)
  simp only [sub_im, one_im, sub_re, one_re] at h4
  have hyn := hyi.ne'
  refine ⟨hyi, x.re - x.im / y.im * y.re, x.im / y.im, ?_, div_pos hxi hyi, ?_, ?_⟩
  · have : x.re - x.im / y.im * y.re = (y.im * x.re - y.re * x.im) / y.im := by
      field_simp
    rw [this]
    exact div_pos h2 hyi
  · have : 1 - (x.re - x.im / y.im * y.re + x.im / y.im)
        = (y.im - y.im * x.re + y.re * x.im - x.im) / y.im := by
      field_simp
      ring
    have h5 : 0 < 1 - (x.re - x.im / y.im * y.re + x.im / y.im) := by
      rw [this]
      refine div_pos ?_ hyi
      linarith
    linarith
  · apply Complex.ext
    · simp
    · simp [hyn]

end ExtendedBloch
