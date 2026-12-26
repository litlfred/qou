import QOU.Transcendental.Nuclear.CoulombBarrierReal.HasDerivAtTransmission

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 volumeSlope_monotoneOn
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

theorem volumeSlope_monotoneOn {c b a lo hi : ℝ} (hlo : 0 < lo) (ha : 0 ≤ a) (hhi : hi + a < b)
    (hthick : ∀ ρ ∈ Ioo lo hi,
      2 / ρ + b / (2 * (ρ + a) * (b - (ρ + a))) ≤ c * √(b / (ρ + a) - 1)) :
    MonotoneOn (volumeSlope c b a) (Icc lo hi) := by
  have hc : ContinuousOn (volumeSlope c b a) (Icc lo hi) := by
    refine ((transmission_continuous c b a).continuousOn.mul (ContinuousOn.sqrt
      ((continuousOn_const.div (by fun_prop) ?_).sub continuousOn_const))).div (by fun_prop) ?_
    · intro ρ hρ
      have : 0 < ρ := hlo.trans_le hρ.1
      positivity
    · intro ρ hρ
      have : 0 < ρ := hlo.trans_le hρ.1
      positivity
  have hd : ∀ ρ ∈ Ioo lo hi, HasDerivAt (volumeSlope c b a)
      (volumeSlope c b a ρ * (c * √(b / (ρ + a) - 1)
        - (2 / ρ + b / (2 * (ρ + a) * (b - (ρ + a)))))) ρ := by
    intro ρ hρ
    have hρ0 : 0 < ρ := hlo.trans hρ.1
    have hR0 : 0 < ρ + a := by linarith
    have hRb : ρ + a < b := by linarith [hρ.2]
    have hy2 : 0 < b / (ρ + a) - 1 := by rw [sub_pos, one_lt_div hR0]; exact hRb
    have hin : HasDerivAt (fun x => b / (x + a) - 1) (-b / (ρ + a) ^ 2) ρ := by
      have := ((hasDerivAt_const ρ b).div ((hasDerivAt_id ρ).add_const a) hR0.ne').sub_const 1
      refine this.congr_deriv ?_
      simp
    have h := ((hasDerivAt_transmission (c := c) hR0 hRb).mul (hin.sqrt hy2.ne')).div
      (hasDerivAt_pow 2 ρ) (by positivity)
    refine h.congr_deriv ?_
    obtain ⟨y, hy⟩ : ∃ y, y = √(b / (ρ + a) - 1) := ⟨_, rfl⟩
    have hy0 : 0 < y := hy ▸ sqrt_pos.mpr hy2
    have hysq : y ^ 2 * (ρ + a) = b - (ρ + a) := by
      rw [hy, sq_sqrt hy2.le]; field_simp
    simp only [volumeSlope, Pi.mul_apply, ← hy, ← hysq]
    field_simp
    ring
  refine monotoneOn_of_deriv_nonneg (convex_Icc lo hi) hc ?_ ?_
  · rw [interior_Icc]; exact fun ρ hρ => (hd ρ hρ).differentiableAt.differentiableWithinAt
  · rw [interior_Icc]
    intro ρ hρ
    rw [(hd ρ hρ).deriv]
    refine mul_nonneg ?_ (sub_nonneg.mpr (hthick ρ hρ))
    unfold volumeSlope transmission
    positivity

end QOU.Transcendental.Nuclear.CoulombBarrierReal
