import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPIntegrand
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPInterchange
import QOU.Transcendental.Observations.CoulombDipoleResolvent.EnergyChange

/-!
# The Coulomb dipole resolvent: `sumTwoP_integral`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 sumTwoP_integral
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- The integral over the photon energy, in the variable `z = p/κ`. -/
theorem sumTwoP_integral {p ε : ℝ} (hp : 0 < p) (hε : 0 < ε) (hε1 : ε < 1) :
    p / 2 * ∫ k in (0:ℝ)..p ^ 2 * (1 / ε ^ 2 - 1), sumTwoP p (√(p ^ 2 + k))
      = (∫ z in ε..1, ratP z) - ∫ z in ε..1, ∑' n, gTwoP n z := by
  have hK : 0 ≤ p ^ 2 * (1 / ε ^ 2 - 1) := by
    have : 1 ≤ 1 / ε ^ 2 := by rw [le_div_iff₀ (by positivity)]; nlinarith
    exact mul_nonneg (by positivity) (by linarith)
  have hc := energy_cov 0 (fun κ => -(sumTwoP p κ / (κ ^ 2 - p ^ 2))) hp hε hε1
  have hl : ∫ k in (0:ℝ)..p ^ 2 * (1 / ε ^ 2 - 1), sumTwoP p (√(p ^ 2 + k))
      = ∫ k in (0:ℝ)..p ^ 2 * (1 / ε ^ 2 - 1), (0 - k * -(sumTwoP p (√(p ^ 2 + k))
        / ((√(p ^ 2 + k)) ^ 2 - p ^ 2))) := by
    rw [intervalIntegral.integral_of_le hK, intervalIntegral.integral_of_le hK]
    refine setIntegral_congr_fun measurableSet_Ioc fun k hk => ?_
    have hk0 : 0 < k := hk.1
    rw [Real.sq_sqrt (by positivity), add_sub_cancel_left]
    generalize sumTwoP p (√(p ^ 2 + k)) = S
    field_simp
    ring
  have hII : IntervalIntegrable (fun z => ∑' n, gTwoP n z) volume ε 1 :=
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).2 integral_gTwoP.1).mono_set (by
      rw [uIcc_of_le hε1.le, uIcc_of_le zero_le_one]; exact Icc_subset_Icc_left hε.le)
  have hr : IntervalIntegrable ratP volume ε 1 := by
    refine ContinuousOn.intervalIntegrable ?_
    unfold ratP
    refine ContinuousOn.div (by fun_prop) (by fun_prop) fun z hz => ?_
    rw [uIcc_of_le hε1.le] at hz
    have := hε.trans_le hz.1
    positivity
  rw [show p / 2 = 1 / 2 * p by ring, mul_assoc, hl, hc, ← intervalIntegral.integral_sub hr hII,
    ← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr_ae ?_
  have h12 : ∀ᵐ z : ℝ, z ≠ 1 / 2 := by simp [ae_iff, measure_singleton]
  have h11 : ∀ᵐ z : ℝ, z ≠ 1 := by simp [ae_iff, measure_singleton]
  filter_upwards [h12, h11] with z h2 h3 hz
  rw [uIoc_of_le hε1.le] at hz
  have h0 : 0 < z := hε.trans hz.1
  have h1 : z < 1 := lt_of_le_of_ne hz.2 h3
  rw [(integrand_twoP hp h0 h1 h2).tsum_eq]
  have hd : (p / z) ^ 2 - p ^ 2 ≠ 0 := by
    have : p < p / z := by rw [lt_div_iff₀ h0]; nlinarith
    nlinarith
  generalize sumTwoP p (p / z) = S
  generalize (p / z) ^ 2 - p ^ 2 = d at *
  field_simp
  ring

end QOU.Observations.CoulombDipoleResolvent
