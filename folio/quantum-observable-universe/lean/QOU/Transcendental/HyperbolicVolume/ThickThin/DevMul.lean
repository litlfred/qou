import QOU.Transcendental.HyperbolicVolume.ThickThin.Shimizu
import QOU.Transcendental.HyperbolicVolume.ThickThin.DevEq

/-!
# A parabolic element and an element that moves its ideal point

Archimedean step: T3 Kleinian.one_le_dev_mul
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **They are not both near the identity at the same point.** -/
theorem Kleinian.one_le_dev_mul {Γ : Type*} [Group Γ] {φ : Γ →* SL2} (h : Kleinian φ) {γ γ' : Γ} {k : SL2}
    {β : ℂ} (hb : β ≠ 0) (e : k⁻¹ * φ γ * k = Tm β) (hc : e10 (ent (k⁻¹ * φ γ' * k)) ≠ 0) (y : H3) :
    1 ≤ dev (φ γ) y * dev (φ γ') y := by
  have hy : ∀ g : SL2, dev g y = dev (k⁻¹ * g * k) (smulH k⁻¹ y) := fun g => by
    have := dev_smulH k⁻¹ g y
    rw [inv_inv] at this; exact this.symm
  set x := smulH k⁻¹ y
  have ht := x.pos
  have h1 : dev (φ γ) y = ‖β‖ ^ 2 / x.t ^ 2 := by
    rw [hy, e, dev_eq]; simp [Tm, ent_mkSL]
  have h2 : ‖e10 (ent (k⁻¹ * φ γ' * k))‖ ^ 2 * x.t ^ 2 ≤ dev (φ γ') y := by
    rw [hy, dev_eq]
    have p1 := sq_nonneg ‖e00 (ent (k⁻¹ * φ γ' * k)) - x.z * e10 (ent (k⁻¹ * φ γ' * k)) - 1‖
    have p2 := sq_nonneg ‖e10 (ent (k⁻¹ * φ γ' * k)) * x.z + e11 (ent (k⁻¹ * φ γ' * k)) - 1‖
    have p3 : 0 ≤ ‖e01 (ent (k⁻¹ * φ γ' * k)) + (e00 (ent (k⁻¹ * φ γ' * k)) - e11 (ent (k⁻¹ * φ γ' * k))) * x.z -
      e10 (ent (k⁻¹ * φ γ' * k)) * x.z ^ 2‖ ^ 2 / x.t ^ 2 := by positivity
    linarith
  rw [h1]
  calc (1 : ℝ) ≤ (‖β‖ * ‖e10 (ent (k⁻¹ * φ γ' * k))‖) ^ 2 := one_le_pow₀ (h.one_le_mul hb e hc)
    _ = ‖β‖ ^ 2 / x.t ^ 2 * (‖e10 (ent (k⁻¹ * φ γ' * k))‖ ^ 2 * x.t ^ 2) := by field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left h2 (by positivity)

end QOU.HyperbolicVolume
