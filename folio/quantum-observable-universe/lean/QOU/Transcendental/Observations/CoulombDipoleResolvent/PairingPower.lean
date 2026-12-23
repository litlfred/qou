import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentIntegrable
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.Prod

/-!
# The Coulomb dipole resolvent: `pairing_power`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 pairing_power
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The matrix element between `r^{μ−1} e^{−p′r}` and `χ`, as one integral over `s`. -/
theorem pairing_power {ν μ β κ t p' : ℝ} (hν : 0 < ν + μ) (hκ : 0 < κ) (ht : |t| < 1) (hβ : β < ν) (hp : 0 < p') :
    ∫ r in Ioi (0:ℝ), r ^ (μ - 1) * exp (-(p' * r)) * chi ν β κ t r
      = Gamma (ν + μ) * ∫ s in (0:ℝ)..1, wt ν β t s / (p' + lam κ t s) ^ (ν + μ) := by
  have lam_pos : ∀ {s : ℝ}, s ∈ Icc (0:ℝ) 1 → 0 < lam κ t s := by
    intro s hs
    have h1 := one_sub_pos ht hs
    have h2 := one_sub_pos (t := -t) (by rwa [abs_neg]) hs
    unfold lam
    exact div_pos (mul_pos hκ (by linarith)) h1
  set F : ℝ → ℝ → ℝ := fun r s => r ^ (ν + μ - 1) * exp (-((p' + lam κ t s) * r)) * wt ν β t s with hF
  have hpos : ∀ s ∈ Ioc (0:ℝ) 1, 0 < p' + lam κ t s := fun s hs =>
    add_pos hp (lam_pos ⟨hs.1.le, hs.2⟩)
  have hw0 : ∀ s ∈ Ioc (0:ℝ) 1, 0 ≤ wt ν β t s := fun s hs =>
    mul_nonneg (rpow_nonneg hs.1.le _) (rpow_nonneg (one_sub_pos ht ⟨hs.1.le, hs.2⟩).le _)
  have hin : ∀ s ∈ Ioc (0:ℝ) 1, ∫ r in Ioi (0:ℝ), F r s
      = Gamma (ν + μ) * (wt ν β t s / (p' + lam κ t s) ^ (ν + μ)) := by
    intro s hs
    simp only [hF]
    rw [MeasureTheory.integral_mul_const, integral_rpow_mul_exp_neg_mul_Ioi (by linarith) (hpos s hs),
      one_div, inv_rpow (hpos s hs).le]
    ring
  have hl := lam_continuousOn (κ := κ) ht
  have hW : IntegrableOn (fun s => wt ν β t s / (p' + lam κ t s) ^ (ν + μ)) (Ioc 0 1) := by
    have h : IntervalIntegrable (fun s => wt ν β t s * ((p' + lam κ t s) ^ (ν + μ))⁻¹) volume 0 1 := by
      refine (wt_integrable ht hβ).mul_continuousOn ?_
      rw [uIcc_of_le zero_le_one]
      have hp0 : ∀ s ∈ Icc (0:ℝ) 1, 0 < p' + lam κ t s := fun s hs => add_pos hp (lam_pos hs)
      refine ContinuousOn.inv₀ (ContinuousOn.rpow_const (continuousOn_const.add hl)
        fun s hs => Or.inl (hp0 s hs).ne') fun s hs => (rpow_pos_of_pos (hp0 s hs) _).ne'
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one] at h
    exact h
  have hmeas : AEStronglyMeasurable (Function.uncurry F)
      ((volume.restrict (Ioi 0)).prod (volume.restrict (Ioc 0 1))) := by
    apply Measurable.aestronglyMeasurable
    unfold Function.uncurry
    simp only [hF]
    unfold wt lam
    fun_prop
  have hint : Integrable (Function.uncurry F)
      ((volume.restrict (Ioi 0)).prod (volume.restrict (Ioc 0 1))) := by
    rw [integrable_prod_iff' hmeas]
    constructor
    · rw [ae_restrict_iff' measurableSet_Ioc]
      refine Eventually.of_forall fun s hs => ?_
      have : IntegrableOn (fun r : ℝ => r ^ (ν + μ - 1) * exp (-((p' + lam κ t s) * r))) (Ioi 0) := by
        by_contra hc
        have h0 := integral_undef hc
        rw [integral_rpow_mul_exp_neg_mul_Ioi (by linarith) (hpos s hs)] at h0
        have := mul_pos (rpow_pos_of_pos (one_div_pos.2 (hpos s hs)) (ν + μ))
          (Gamma_pos_of_pos (by linarith : 0 < ν + μ))
        linarith
      show Integrable (fun r : ℝ => r ^ (ν + μ - 1) * exp (-((p' + lam κ t s) * r)) * wt ν β t s)
        (volume.restrict (Ioi 0))
      exact Integrable.mul_const this (wt ν β t s)
    · refine Integrable.congr (hW.const_mul (Gamma (ν + μ))) ?_
      rw [EventuallyEq, ae_restrict_iff' measurableSet_Ioc]
      refine Eventually.of_forall fun s hs => ?_
      rw [← hin s hs]
      refine setIntegral_congr_fun measurableSet_Ioi fun r hr => ?_
      simp only [Function.uncurry]
      rw [Real.norm_eq_abs, abs_of_nonneg]
      exact mul_nonneg (mul_nonneg (rpow_nonneg (le_of_lt hr) _) (exp_pos _).le) (hw0 s hs)
  have hswap := integral_integral_swap hint
  rw [intervalIntegral.integral_of_le zero_le_one, ← MeasureTheory.integral_const_mul,
    ← setIntegral_congr_fun measurableSet_Ioc hin, ← hswap]
  refine setIntegral_congr_fun measurableSet_Ioi fun r hr => ?_
  have hr' : (0:ℝ) < r := hr
  simp only [chi, moment, hF]
  rw [intervalIntegral.integral_of_le zero_le_one, ← mul_assoc, ← MeasureTheory.integral_const_mul]
  refine integral_congr_ae (Eventually.of_forall fun s => ?_)
  have e : r ^ (ν + μ - 1) = r ^ (μ - 1) * r ^ ν := by
    rw [← rpow_add hr']; ring_nf
  have e2 : exp (-((p' + lam κ t s) * r)) = exp (-(p' * r)) * exp (-(lam κ t s * r)) := by
    rw [← exp_add]; ring_nf
  simp only [e, e2, pow_zero]
  ring

end QOU.Observations.CoulombDipoleResolvent
