import QOU.Transcendental.MathlibExt.StokesLie.Germ.ContinuousBack

/-!
# Germs of solutions extend to the full preimage of the horizon: `holoAt_transport`

A step of `Germ`.

Archimedean step: T2 holoAt_transport
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

theorem holoAt_transport (q : ℂˣ) (d : ℤ) (B : E ≃L[ℂ] E) {U : Set ℂˣ} {X : ℂˣ → E}
    (hX : HoloOn U X) (m : ℕ) {z : ℂˣ} (hz : back q m z ∈ U) :
    ∃ Y : ℂ → E, DifferentiableAt ℂ Y z ∧ ∀ᶠ w : ℂˣ in 𝓝 z,
      transport q d B.toLinearEquiv X m w = Y w := by
  obtain ⟨Y, h1, h2⟩ := hX _ hz
  have hb : ∀ l : ℕ, ∀ w : ℂˣ, ((back q l w : ℂˣ) : ℂ) = ((q : ℂ)⁻¹) ^ l * w := by
    intro l w; simp [back]
  refine ⟨fun w => (∏ l ∈ Finset.range m, (((q : ℂ)⁻¹) ^ (l + 1) * w)) ^ (-d) •
    ((B ^ m : E ≃L[ℂ] E) : E →L[ℂ] E) (Y (((q : ℂ)⁻¹) ^ m * w)), ?_, ?_⟩
  · refine DifferentiableAt.smul ?_ ?_
    · refine DifferentiableAt.zpow ?_ (Or.inl ?_)
      · exact DifferentiableAt.fun_finset_prod fun l _ => (differentiableAt_id.const_mul _)
      · exact Finset.prod_ne_zero_iff.2 fun l _ =>
          mul_ne_zero (pow_ne_zero _ (inv_ne_zero q.ne_zero)) z.ne_zero
    · refine (ContinuousLinearMap.differentiableAt _).comp _ ?_
      refine DifferentiableAt.comp (z : ℂ) ?_ (differentiableAt_id.const_mul _)
      rw [hb] at h1
      exact h1
  · filter_upwards [(continuous_back q m).continuousAt.eventually h2] with w hw
    rw [transport, toLinearEquiv_pow, hw, hb, spiralUnit, Units.val_zpow_eq_zpow_val,
      Units.coe_prod]
    simp only [hb]
    rfl

end MathlibExt.StokesLie
