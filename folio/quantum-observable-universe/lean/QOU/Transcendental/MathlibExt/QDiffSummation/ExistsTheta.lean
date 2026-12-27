import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfShift
import QOU.Transcendental.MathlibExt.QGamma.DifferentiablePochInf
import QOU.Transcendental.MathlibExt.QBorel.PochInfNeZero
import QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville.DerivNeZeroOrbitOfThetaMultiplier

/-!
# A theta function with simple zeros on a `q`-spiral

Let `|q| > 1`, `p = q⁻¹` and `t = -z/c`. The product `Θ(z) = (p t; p)_∞ (t⁻¹; p)_∞` is, up to the
constant `(p; p)_∞`, Jacobi's theta function `∑ q^{-n(n+1)/2} (z/c)ⁿ`.

Archimedean step: T2 exists_theta
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open MathlibExt.QEulerSeries MathlibExt.QGamma MathlibExt.QBorel

theorem exists_theta {q c : ℂ} (hq : 1 < ‖q‖) (hc : c ≠ 0) :
    ∃ Θ : ℂ → ℂ, DifferentiableOn ℂ Θ {0}ᶜ ∧ (∀ z, z ≠ 0 → Θ (q * z) = z / c * Θ z) ∧
      (∀ z, z ≠ 0 → (∀ n : ℤ, z ≠ -c * q ^ n) → Θ z ≠ 0) ∧
      ∀ n : ℤ, Θ (-c * q ^ n) = 0 ∧ deriv Θ (-c * q ^ n) ≠ 0 := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (one_pos.trans hq)
  have hp : ‖q⁻¹‖ < 1 := by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hq
  have hd := differentiable_pochInf hp
  let Θ : ℂ → ℂ := fun z => pochInf q⁻¹ (q⁻¹ * (-z / c)) * pochInf q⁻¹ (-z / c)⁻¹
  have ht : ∀ z : ℂ, z ≠ 0 → -z / c ≠ 0 := fun z hz => div_ne_zero (neg_ne_zero.2 hz) hc
  have hΘ : DifferentiableOn ℂ Θ {0}ᶜ := fun z hz => by
    refine DifferentiableAt.differentiableWithinAt (DifferentiableAt.mul ?_ ?_)
    · exact hd.differentiableAt.comp z (by fun_prop)
    · exact hd.differentiableAt.comp z (DifferentiableAt.inv (by fun_prop) (ht z hz))
  have hmul : ∀ z, z ≠ 0 → Θ (q * z) = z / c * Θ z := fun z hz => by
    have h1 := pochInf_shift hp (-z / c)
    have h2 := pochInf_shift hp (-z / c)⁻¹
    have e1 : q⁻¹ * (-(q * z) / c) = -z / c := by field_simp
    have e2 : (-(q * z) / c)⁻¹ = (-z / c)⁻¹ * q⁻¹ := by
      rw [← mul_inv]; congr 1; ring
    have e3 : z / c = -(-z / c) := by ring
    have ht' := mul_inv_cancel₀ (ht z hz)
    change pochInf q⁻¹ _ * pochInf q⁻¹ _ = z / c * (pochInf q⁻¹ _ * pochInf q⁻¹ _)
    rw [e1, e2, h1, h2, mul_comm q⁻¹ (-z / c), e3]
    linear_combination (-(pochInf q⁻¹ (-z / c * q⁻¹) * pochInf q⁻¹ ((-z / c)⁻¹ * q⁻¹))) * ht'
  have h0 : Θ (-c) = 0 ∧ deriv Θ (-c) ≠ 0 := by
    have hc' : -c ≠ 0 := neg_ne_zero.2 hc
    let h : ℂ → ℂ := fun z => pochInf q⁻¹ (q⁻¹ * (-z / c)) * pochInf q⁻¹ ((-z / c)⁻¹ * q⁻¹)
    have hl : Differentiable ℂ fun z : ℂ => -z / c := differentiable_neg.div_const c
    have hh : DifferentiableAt ℂ h (-c) := by
      refine DifferentiableAt.mul ?_ ?_
      · exact hd.differentiableAt.comp _ (hl.const_mul _).differentiableAt
      · exact hd.differentiableAt.comp _
          ((hl.differentiableAt.inv (ht _ hc')).mul_const _)
    have hf : Θ = fun z => (1 - (-z / c)⁻¹) * h z := funext fun z => by
      change _ * pochInf q⁻¹ (-z / c)⁻¹ = _ * (_ * _)
      rw [pochInf_shift hp (-z / c)⁻¹]; ring
    have hone : -(-c) / c = 1 := by rw [neg_neg, div_self hc]
    have hh0 : h (-c) ≠ 0 := by
      change pochInf q⁻¹ _ * pochInf q⁻¹ _ ≠ 0
      rw [hone, inv_one, mul_one, one_mul]
      exact mul_ne_zero (pochInf_ne_zero hp hp) (pochInf_ne_zero hp hp)
    have hu : HasDerivAt (fun z : ℂ => 1 - (-z / c)⁻¹) (-c⁻¹) (-c) := by
      have h1 : HasDerivAt (fun z : ℂ => -z / c) (-1 / c) (-c) :=
        (hasDerivAt_neg (-c)).div_const c
      refine ((h1.inv (by rw [hone]; exact one_ne_zero)).const_sub 1).congr_deriv ?_
      rw [hone]; ring
    have hD := hu.mul hh.hasDerivAt
    rw [hone, inv_one, sub_self, zero_mul, add_zero] at hD
    rw [hf]
    refine ⟨by simp only [hone, inv_one, sub_self, zero_mul], ?_⟩
    erw [hD.deriv]
    exact mul_ne_zero (neg_ne_zero.2 (inv_ne_zero hc)) hh0
  refine ⟨Θ, hΘ, hmul, fun z hz h => mul_ne_zero ?_ ?_, fun n => ?_⟩
  · refine pochInf_ne_zero_of_forall hp fun n hn => h (n + 1) ?_
    rw [zpow_add_one₀ hq0, zpow_natCast]
    have hqn := pow_ne_zero n hq0
    rw [inv_pow] at hn
    field_simp at hn
    linear_combination -hn
  · refine pochInf_ne_zero_of_forall hp fun n hn => h (-n) ?_
    rw [zpow_neg, zpow_natCast]
    have hqn := pow_ne_zero n hq0
    rw [inv_pow] at hn
    field_simp at hn ⊢
    linear_combination -hn
  · have := MultiplicativeEllipticLiouville.deriv_ne_zero_orbit_of_theta_multiplier hq0
      (inv_ne_zero hc) (neg_ne_zero.2 hc) hΘ (fun z hz => by rw [hmul z hz]; ring) h0.1 h0.2 n
    rwa [mul_comm]

end MathlibExt.QDiffSummation
