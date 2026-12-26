import QOU.Transcendental.Nuclear.CoulombBarrierReal.IntegralEqBarrier

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 energy_integral
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- The integral in terms of the Coulomb strength `κ` and the decay energy `Q`. -/
theorem energy_integral {κ Q R : ℝ} (hκ : 0 < κ) (hQ : 0 < Q) (hR : R ∈ Icc 0 (κ / Q)) :
    ∫ r in R..κ / Q, √(κ / r - Q) = √Q * barrier (κ / Q) R := by
  rw [← integral_eq_barrier (div_pos hκ hQ) hR, ← intervalIntegral.integral_const_mul]
  refine integral_congr fun r _ => ?_
  show √(κ / r - Q) = √Q * √(κ / Q / r - 1)
  rw [← sqrt_mul hQ.le]
  congr 1
  rw [mul_sub, mul_one, div_right_comm, mul_div_cancel₀ _ hQ.ne']

end QOU.Transcendental.Nuclear.CoulombBarrierReal
