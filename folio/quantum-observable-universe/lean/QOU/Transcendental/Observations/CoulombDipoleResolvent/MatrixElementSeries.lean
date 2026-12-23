import QOU.Transcendental.Observations.CoulombDipoleResolvent.Pairing
import QOU.Transcendental.Observations.CoulombDipoleResolvent.PowerSeries

/-!
# The Coulomb dipole resolvent: `matS_hasSum`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 matS_hasSum
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The matrix element of the resolvent on the 1s dipole, as a series over the levels `k = n + 2`. -/
theorem matS_hasSum {p κ : ℝ} (hp : 0 < p) (hκ : p < 2 * κ) :
    HasSum (fun n : ℕ => 6 * (2 * κ) ^ 3 / (p + κ) ^ 8 *
      (((n + 3).choose 3 : ℝ) * (tS p κ ^ 2) ^ n / (n + (2 - p / κ)))) (matS p κ) := by
  have hκ0 : 0 < κ := by linarith
  have ht : |tS p κ| < 1 := by
    have h := chart_abs (t := tS p κ) hp hκ0 (div_mul_cancel₀ _ (by positivity))
    exact abs_lt.2 h
  have hsc : κ * (1 + tS p κ) / (1 - tS p κ) = p := by
    have h2 : 1 - tS p κ ≠ 0 := by
      have := (abs_lt.1 ht).2; linarith
    rw [div_eq_iff h2]
    exact chart_scale (div_mul_cancel₀ _ (by positivity))
  have h1 : 0 < 1 - tS p κ := by have := (abs_lt.1 ht).2; linarith
  have hβ : p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  have hq : |tS p κ ^ 2| < 1 := by rw [abs_pow]; exact pow_lt_one₀ (abs_nonneg _) ht two_ne_zero
  have hs := (power_series (by linarith : 0 < 2 - p / κ) hq 3).mul_left
    (6 * (2 * κ) ^ 3 / (p + κ) ^ 8)
  convert hs using 1
  have hpair := pairing (ν := 2) (by norm_num) hκ0 ht hβ hp
  have e0 : matS p κ = (1 - tS p κ) ^ 4 / (2 * κ) *
      ∫ r in Ioi (0:ℝ), r ^ ((2:ℝ) - 1) * exp (-(p * r)) * chi 2 (p / κ) κ (tS p κ) r := by
    rw [matS, ← MeasureTheory.integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Ioi fun r _ => ?_
    simp only [dip, resS, show (2:ℝ) - 1 = 1 by norm_num, rpow_one]; ring
  have hG : Gamma (2 * 2) = 6 := by
    rw [show (2 * 2 : ℝ) = ((3:ℕ):ℝ) + 1 by norm_num, Gamma_nat_eq_factorial]; norm_num [Nat.factorial]
  rw [e0, hpair, hG, ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul,
    ← intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_of_le zero_le_one, intervalIntegral.integral_of_le zero_le_one]
  refine setIntegral_congr_fun measurableSet_Ioc fun s hs => ?_
  have hsI : s ∈ Icc (0:ℝ) 1 := ⟨hs.1.le, hs.2⟩
  have h2 := one_sub_pos ht hsI
  have h3 : 0 < 1 - tS p κ ^ 2 * s := one_sub_pos hq hsI
  have hlam : p + lam κ (tS p κ) s
      = 2 * κ * (1 - tS p κ ^ 2 * s) / ((1 - tS p κ) * (1 - tS p κ * s)) := by
    nth_rewrite 1 [← hsc]
    unfold lam
    field_simp
    ring
  have hc : 1 - tS p κ = 2 * κ / (p + κ) := by
    have : p + κ ≠ 0 := by positivity
    unfold tS; field_simp; ring
  simp only [wt]
  rw [hlam, show -(2 * 2 : ℝ) = -((4:ℕ):ℝ) by norm_num, show (2 * 2 : ℝ) = ((4:ℕ):ℝ) by norm_num,
    rpow_neg h2.le, rpow_natCast, rpow_natCast,
    show (2:ℝ) - p / κ - 1 = 2 - p / κ - 1 from rfl]
  generalize s ^ (2 - p / κ - 1) = S
  have hpk : p + κ ≠ 0 := by positivity
  have h2' := h2.ne'
  have h3' := h3.ne'
  generalize hD : 1 - tS p κ ^ 2 * s = D at *
  generalize hE : 1 - tS p κ * s = E at *
  rw [hc]
  field_simp

end QOU.Observations.CoulombDipoleResolvent
