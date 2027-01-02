import QOU.Transcendental.MathlibExt.Polylog.Sign.ExistsRePolylogCircleZero

/-!
# `Sign`, step 22 of 23: `re_polylog_neg_of_re_nonpos`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 re_polylog_neg_of_re_nonpos
-/

namespace Polylog
open Complex

/-- On the unit circle the value is negative wherever `Re z ≤ 0`. -/
theorem re_polylog_neg_of_re_nonpos {m : ℕ} (hm : 3 ≤ m) {z : ℂ} (hz : ‖z‖ = 1)
    (h : z.re ≤ 0) : (polylog m z).re < 0 := by
  obtain ⟨θ, hθ, H⟩ := exists_re_polylog_circle_zero hm
  have hpi := Real.pi_pos
  have key : ∀ t ∈ Set.Icc 0 Real.pi, Real.cos t ≤ 0 → (polylog m (exp (t * I))).re < 0 :=
    fun t ht hc => by
      have h2 : Real.pi / 2 ≤ t := by
        by_contra hlt
        exact absurd (Real.cos_pos_of_mem_Ioo ⟨by linarith [ht.1], not_le.mp hlt⟩) hc.not_gt
      have h3 := (H t ht).1.not.mpr (by linarith [hθ.2])
      have h4 := (H t ht).2.not.mpr (by linarith [hθ.2] : θ < t).ne'
      exact lt_of_le_of_ne (not_lt.mp h3) h4
  have he : exp ((arg z : ℝ) * I) = z := by simpa [hz] using norm_mul_exp_arg_mul_I z
  have hc : Real.cos (arg z) = z.re := by rw [← exp_ofReal_mul_I_re, he]
  rcases le_total 0 (arg z) with h0 | h0
  · rw [← he]; exact key _ ⟨h0, arg_le_pi z⟩ (hc.le.trans h)
  · have := key (-arg z) ⟨by linarith, by linarith [neg_pi_lt_arg z]⟩ (by
      rw [Real.cos_neg]; exact hc.le.trans h)
    have hw : exp (((-arg z : ℝ) : ℂ) * I) = starRingEnd ℂ z := by
      conv_rhs => rw [← he]
      rw [← exp_conj]; simp
    rwa [hw, polylog_conj, conj_re] at this

end Polylog
