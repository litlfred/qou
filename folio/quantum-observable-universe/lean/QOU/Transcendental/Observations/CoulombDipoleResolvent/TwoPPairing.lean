import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledState
import QOU.Transcendental.Observations.CoulombDipoleResolvent.PairingPower

/-!
# The Coulomb dipole resolvent: `twoP_pairing`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 twoP_pairing
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `⟨r² e^{−pr}, (H − E + k)⁻¹ r e^{−pr}⟩ = 3/(8p⁴ k)`, `k = κ² − p²`: the 2p state is an eigenvector, so the resolvent moves across the pairing as a number. -/
theorem twoP_pairing {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) :
    ∫ r in Ioi (0:ℝ), r ^ 2 * exp (-(p * r)) * resC (2 * p / κ) p κ r
      = 3 / (8 * p ^ 4 * (κ ^ 2 - p ^ 2)) := by
  have hκ0 : 0 < κ := hp.trans hκ
  set β := 2 * p / κ with hβd
  have hβ : β < 2 := by rw [hβd, div_lt_iff₀ hκ0]; linarith
  have ht : |tS p κ| < 1 := by
    have h := chart_abs (t := tS p κ) hp hκ0 (div_mul_cancel₀ _ (by positivity))
    exact abs_lt.2 h
  have hsc : κ * (1 + tS p κ) / (1 - tS p κ) = p := by
    have h2 : 1 - tS p κ ≠ 0 := by
      have := (abs_lt.1 ht).2; linarith
    rw [div_eq_iff h2]
    exact chart_scale (div_mul_cancel₀ _ (by positivity))
  have h1 : 0 < 1 - tS p κ := by have := (abs_lt.1 ht).2; linarith
  have hq : |tS p κ ^ 2| < 1 := by rw [abs_pow]; exact pow_lt_one₀ (abs_nonneg _) ht two_ne_zero
  have hpκ : p + κ ≠ 0 := by positivity
  have hrel : (2 + β) * tS p κ = -(2 - β) := by
    simp only [hβd, tS]; field_simp; ring
  have hc : 1 - tS p κ = 2 * κ / (p + κ) := by unfold tS; field_simp; ring
  have hc' : 1 - tS p κ ^ 2 = 4 * κ * p / (p + κ) ^ 2 := by unfold tS; field_simp; ring
  have hβ2 : 2 - β = 2 * (κ - p) / κ := by rw [hβd]; field_simp
  have hpair := pairing_power (ν := 2) (μ := 3) (by norm_num) hκ0 ht hβ hp
  have e0 : ∫ r in Ioi (0:ℝ), r ^ 2 * exp (-(p * r)) * resC β p κ r = (1 - tS p κ) ^ 4 / (2 * κ) *
      ∫ r in Ioi (0:ℝ), r ^ ((3:ℝ) - 1) * exp (-(p * r)) * chi 2 β κ (tS p κ) r := by
    rw [← MeasureTheory.integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Ioi fun r _ => ?_
    simp only [resC, show (3:ℝ) - 1 = 2 by norm_num, rpow_two]; ring
  have hG : Gamma (2 + 3) = 24 := by
    rw [show (2 + 3 : ℝ) = ((4:ℕ):ℝ) + 1 by norm_num, Gamma_nat_eq_factorial]
    norm_num [Nat.factorial]
  have hQ : ∀ s ∈ Icc (0:ℝ) 1, 0 < 1 - tS p κ ^ 2 * s := fun s hs => one_sub_pos hq hs
  have hF : ∫ s in (0:ℝ)..1, s ^ (1 - β) * ((2 - β) * (1 - tS p κ * s) / (1 - tS p κ ^ 2 * s) ^ 5)
      = 1 / (1 - tS p κ ^ 2) ^ 4 := by
    have := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le
      (f := fun s => s ^ (2 - β) * ((1 - tS p κ ^ 2 * s) ^ 4)⁻¹)
      (f' := fun s => s ^ (1 - β) * ((2 - β) * (1 - tS p κ * s) / (1 - tS p κ ^ 2 * s) ^ 5))
      (zero_le_one' ℝ) ?_ ?_ ?_
    · rw [this]; (try simp only []); rw [one_rpow, zero_rpow (by linarith)]; simp
    · refine ContinuousOn.mul (continuousOn_id.rpow_const fun s _ => Or.inr (by linarith)) ?_
      exact ContinuousOn.inv₀ (by fun_prop) fun s hs => (pow_pos (hQ s hs) 4).ne'
    · intro s hs
      have hs0 : 0 < s := hs.1
      have hD := hQ s ⟨hs.1.le, hs.2.le⟩
      have d1 := Real.hasDerivAt_rpow_const (p := 2 - β) (Or.inl hs0.ne')
      have d2 : HasDerivAt (fun s => 1 - tS p κ ^ 2 * s) (-(tS p κ ^ 2)) s := by
        simpa using ((hasDerivAt_id s).const_mul (tS p κ ^ 2)).const_sub 1
      refine (d1.mul ((d2.pow 4).inv (pow_pos hD 4).ne')).congr_deriv ?_
      have e1 : s ^ (2 - β) = s ^ (1 - β) * s := by
        rw [← rpow_add_one hs0.ne']; ring_nf
      rw [show 2 - β - 1 = 1 - β by ring, e1]
      simp only [Pi.pow_apply, Pi.inv_apply]
      generalize s ^ (1 - β) = S
      have hD' := hD.ne'
      field_simp
      push_cast
      linear_combination (S * tS p κ * s * (1 - tS p κ ^ 2 * s) ^ 3) * hrel
    · refine (intervalIntegral.intervalIntegrable_rpow' (by linarith)).mul_continuousOn ?_
      rw [uIcc_of_le zero_le_one]
      exact ContinuousOn.div (by fun_prop) (by fun_prop) fun s hs => (pow_pos (hQ s hs) 5).ne'
  have hI : ∫ s in (0:ℝ)..1, wt 2 β (tS p κ) s / (p + lam κ (tS p κ) s) ^ ((2:ℝ) + 3)
      = (1 - tS p κ) ^ 5 / ((2 * κ) ^ 5 * (2 - β)) * (1 / (1 - tS p κ ^ 2) ^ 4) := by
    rw [← hF, ← intervalIntegral.integral_const_mul, intervalIntegral.integral_of_le zero_le_one,
      intervalIntegral.integral_of_le zero_le_one]
    refine setIntegral_congr_fun measurableSet_Ioc fun s hs => ?_
    have hsI : s ∈ Icc (0:ℝ) 1 := ⟨hs.1.le, hs.2⟩
    have h2 := one_sub_pos ht hsI
    have h3 := hQ s hsI
    have hlam : p + lam κ (tS p κ) s
        = 2 * κ * (1 - tS p κ ^ 2 * s) / ((1 - tS p κ) * (1 - tS p κ * s)) := by
      nth_rewrite 1 [← hsc]
      unfold lam
      field_simp
      ring
    have h5 : 2 - β ≠ 0 := by linarith
    simp only [wt]
    rw [hlam, show -(2 * 2 : ℝ) = -((4:ℕ):ℝ) by norm_num, show (2 + 3 : ℝ) = ((5:ℕ):ℝ) by norm_num,
      rpow_neg h2.le, rpow_natCast, rpow_natCast, show (2:ℝ) - β - 1 = 1 - β by ring]
    generalize s ^ (1 - β) = S
    have h2' := h2.ne'
    have h3' := h3.ne'
    have h1' := h1.ne'
    field_simp
  rw [e0, hpair, hG, hI, hc, hc', hβ2]
  have h6 : κ - p ≠ 0 := by linarith
  have h7 : κ ^ 2 - p ^ 2 = (κ - p) * (p + κ) := by ring
  rw [h7]
  field_simp
  norm_num

end QOU.Observations.CoulombDipoleResolvent
