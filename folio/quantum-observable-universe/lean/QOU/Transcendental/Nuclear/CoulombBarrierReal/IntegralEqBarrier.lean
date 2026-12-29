import QOU.Transcendental.Nuclear.CoulombBarrierReal.BarrierNonneg

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 integral_eq_barrier
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- **The barrier integral in closed form**, for `0 ≤ R ≤ b`. -/
theorem integral_eq_barrier {b R : ℝ} (hb : 0 < b) (hR : R ∈ Icc 0 b) :
    ∫ r in R..b, √(b / r - 1) = barrier b R := by
  have hd : ∀ r ∈ Ioo R b, HasDerivAt (fun x => -barrier b x) (√(b / r - 1)) r := fun r hr => by
    simpa [Pi.neg_def] using (hasDerivAt_barrier (hR.1.trans_lt hr.1) hr.2).neg
  have hc : ContinuousOn (fun x => -barrier b x) (Icc R b) := (barrier_continuous b).neg.continuousOn
  have hi : IntervalIntegrable (fun r => √(b / r - 1)) volume R b :=
    (intervalIntegrable_iff_integrableOn_Ioc_of_le hR.2).mpr
      (integrableOn_deriv_of_nonneg hc hd fun _ _ => sqrt_nonneg _)
  rw [integral_eq_sub_of_hasDerivAt_of_le hR.2 hc hd hi, barrier_self hb]
  ring

end QOU.Transcendental.Nuclear.CoulombBarrierReal
