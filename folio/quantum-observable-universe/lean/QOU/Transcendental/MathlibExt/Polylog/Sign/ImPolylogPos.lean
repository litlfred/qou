import QOU.Transcendental.MathlibExt.Polylog.Sign.ImPolylogPosOfStep

/-!
# `Sign`, step 3 of 23: `im_polylog_pos`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 im_polylog_pos
-/

namespace Polylog
open Complex

/-- `Im Li_s(z) > 0` on the open upper half disc, every weight `s`. -/
theorem im_polylog_pos (s : ℕ) {z : ℂ} (hz : ‖z‖ < 1) (him : 0 < z.im) :
    0 < (polylog s z).im := by
  induction s generalizing z with
  | zero =>
    have hne : (1 : ℂ) - z ≠ 0 := by
      intro h; rw [sub_eq_zero] at h; rw [← h] at him; simp at him
    have hN : 0 < normSq (1 - z) := normSq_pos.mpr hne
    rw [polylog_zero hz, div_im]
    have : z.im * (1 - z).re / normSq (1 - z) - z.re * (1 - z).im / normSq (1 - z)
        = z.im / normSq (1 - z) := by
      simp only [sub_re, sub_im, one_re, one_im]; ring
    rw [this]; exact div_pos him hN
  | succ s ih =>
    have hz0 : z ≠ 0 := by rintro rfl; simp at him
    have hu : ∀ u : ℝ, u ∈ Set.Icc (0 : ℝ) 1 → ‖(u : ℂ) * z‖ < 1 := fun u hu => by
      rw [norm_mul, norm_real, Real.norm_of_nonneg hu.1]
      nlinarith [hu.1, hu.2, norm_nonneg z]
    refine im_polylog_pos_of_step s hz0 (fun u hu' => ?_) hz.le fun u h0 h1 =>
      ih (hu u ⟨h0.le, h1.le⟩) (by simpa using mul_pos h0 him)
    have h := (hasDerivAt_polylog_tsum (s + 1) (hu u hu')).continuousAt
    exact (Complex.continuous_im.continuousAt.comp
      (h.comp (f := fun v : ℝ => (v : ℂ) * z) (by fun_prop))).continuousWithinAt

end Polylog
