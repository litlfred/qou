import QOU.Transcendental.Nuclear.CoulombBarrierReal.EnergyStrictAnti

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 halfLife_strictAntiOn
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- The radius-dependent part of the half-life: assault time `∝ R`, times `exp(c·barrier)`. -/
noncomputable def halfLife (c b R : ℝ) : ℝ := R * exp (c * barrier b R)

theorem halfLife_strictAntiOn {c b lo hi : ℝ} (hlo : 0 < lo) (hhi : hi < b)
    (hthick : ∀ R ∈ Ioo lo hi, 1 < c * R * √(b / R - 1)) :
    StrictAntiOn (halfLife c b) (Icc lo hi) := by
  refine strictAntiOn_of_deriv_neg (convex_Icc lo hi) ?_ ?_
  · unfold halfLife
    exact (continuous_id.mul (continuous_const.mul (barrier_continuous b)).rexp).continuousOn
  · intro R hR
    rw [interior_Icc] at hR
    have hd := (hasDerivAt_id R).mul
      ((hasDerivAt_barrier (hlo.trans hR.1) (hR.2.trans hhi)).const_mul c).exp
    have hd' : HasDerivAt (halfLife c b) _ R := hd
    rw [hd'.deriv]
    have := hthick R hR
    have he := exp_pos (c * barrier b R)
    simp only [id]
    nlinarith

end QOU.Transcendental.Nuclear.CoulombBarrierReal
