import QOU.Transcendental.MathlibExt.Polylog.Sign.ImPolylogPos

/-!
# `Sign`, step 4 of 23: `im_polylog_pos_of_norm_le`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 im_polylog_pos_of_norm_le
-/

namespace Polylog
open Complex

/-- On the closed upper half disc for weight `≥ 2`. -/
theorem im_polylog_pos_of_norm_le {s : ℕ} (hs : 2 ≤ s) {z : ℂ} (hz : ‖z‖ ≤ 1)
    (him : 0 < z.im) : 0 < (polylog s z).im := by
  obtain ⟨t, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
  have hz0 : z ≠ 0 := by rintro rfl; simp at him
  have hu : ∀ u : ℝ, 0 ≤ u → ‖(u : ℂ) * z‖ ≤ u := fun u hu => by
    rw [norm_mul, norm_real, Real.norm_of_nonneg hu]; nlinarith
  refine im_polylog_pos_of_step t hz0 ?_ hz fun u h0 h1 =>
    im_polylog_pos t ((hu u h0.le).trans_lt h1) (by simpa using mul_pos h0 him)
  refine Complex.continuous_im.comp_continuousOn
    ((continuousOn_polylog_closedBall hs).comp (by fun_prop) fun u h => ?_)
  simpa using (hu u h.1).trans h.2

end Polylog
