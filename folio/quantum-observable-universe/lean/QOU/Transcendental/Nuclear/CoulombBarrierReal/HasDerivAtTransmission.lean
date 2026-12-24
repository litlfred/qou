import QOU.Transcendental.Nuclear.CoulombBarrierReal.TransmissionContinuous

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 hasDerivAt_transmission
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- The slope of the transmission with respect to the volume `ρ³` (without the constant `c/3`). -/
noncomputable def volumeSlope (c b a ρ : ℝ) : ℝ :=
  transmission c b a ρ * √(b / (ρ + a) - 1) / ρ ^ 2

theorem hasDerivAt_transmission {c b a ρ : ℝ} (h0 : 0 < ρ + a) (h1 : ρ + a < b) :
    HasDerivAt (transmission c b a) (c * (transmission c b a ρ * √(b / (ρ + a) - 1))) ρ := by
  have h := (((hasDerivAt_barrier h0 h1).comp_add_const ρ a).const_mul c).neg.exp
  refine h.congr_deriv ?_
  simp only [transmission, Pi.neg_apply]
  ring

end QOU.Transcendental.Nuclear.CoulombBarrierReal
