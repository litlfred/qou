import QOU.Transcendental.MathlibExt.MedianSum.QSeries

/-!
# Decay of a cusp form in a cone at a cusp: `QCoeff.decay`

A step of `CuspDecay`.

Archimedean step: T2 QCoeff.decay
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- A `q`-series without constant term decays at `i∞`. -/
theorem QCoeff.decay {a : ℕ → ℂ} (ha : QCoeff a) {f : ℂ → ℂ}
    (hf : ∀ z : ℂ, 0 < z.im → HasSum (fun n : ℕ => a n * exp (2 * Real.pi * I * n * z)) (f z)) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ z : ℂ, 1 ≤ z.im → ‖f z‖ ≤ C * Real.exp (-(2 * Real.pi * z.im)) := by
  have hs := ha.summable 1 one_pos
  refine ⟨Real.exp (2 * Real.pi) * ∑' n : ℕ, ‖a n‖ * Real.exp (-(2 * Real.pi * 1 * n)),
    mul_nonneg (Real.exp_pos _).le (tsum_nonneg fun n => by positivity), fun z hz => ?_⟩
  have he : Real.exp (2 * Real.pi) * (∑' n : ℕ, ‖a n‖ * Real.exp (-(2 * Real.pi * 1 * n))) *
      Real.exp (-(2 * Real.pi * z.im)) = ∑' n : ℕ, Real.exp (2 * Real.pi) *
        Real.exp (-(2 * Real.pi * z.im)) * (‖a n‖ * Real.exp (-(2 * Real.pi * 1 * n))) := by
    rw [tsum_mul_left]; ring
  rw [← (hf z (by linarith)).tsum_eq, he]
  refine tsum_of_norm_bounded (hs.mul_left _).hasSum fun n => ?_
  rw [norm_mul, norm_qexp]
  rcases Nat.eq_zero_or_pos n with rfl | h0
  · simp [ha.zero]
  have hn : (1 : ℝ) ≤ n := by exact_mod_cast h0
  have h1 : Real.exp (-(2 * Real.pi * z.im * n)) ≤ Real.exp (2 * Real.pi) *
      Real.exp (-(2 * Real.pi * z.im)) * Real.exp (-(2 * Real.pi * 1 * n)) := by
    rw [← Real.exp_add, ← Real.exp_add]
    refine Real.exp_le_exp.2 ?_
    nlinarith [Real.pi_pos, mul_nonneg Real.pi_pos.le (mul_nonneg (sub_nonneg.2 hz)
      (sub_nonneg.2 hn))]
  calc _ ≤ ‖a n‖ * _ := mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
    _ = _ := by ring

end MathlibExt.MedianSum
