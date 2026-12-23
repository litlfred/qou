import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.ExistsConjUpper

/-!
# Quotients of H³ by one Möbius map: `vol_eq_top_of_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CyclicQuotient`.

Archimedean step: T3 `vol_eq_top_of_smulH`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **Möbius maps.** A measurable set that meets every orbit of a fixed-point free `g ∈ SL₂(ℂ)` has infinite volume. -/
theorem vol_eq_top_of_smulH (g : SL2) (hfix : ∀ p, smulH g p ≠ p) {F : Set H3} (hF : MeasurableSet F)
    (hc : ∀ p, ∃ n : ℤ, (isom g ^ n) p ∈ F) : H3.vol F = ⊤ := by
  obtain ⟨h, hh⟩ := exists_conj_upper g
  set k := h * g * h⁻¹ with hk
  have hα : e00 (ent k) ≠ 0 := fun h0 => by
    have := det_SL k; rw [h0, hh] at this; simp at this
  have hact : ∀ p, smulH k p = ⟨(e00 (ent k)) ^ 2 * (p.z + e01 (ent k) * (e00 (ent k))⁻¹),
      ‖e00 (ent k)‖ ^ 2 * p.t, mul_pos (pow_pos (norm_pos_iff.2 hα) 2) p.pos⟩ := fun p => by
    conv_lhs => rw [factor_upper k hh hα, smulH_mul, smulH_Tm, smulH_Dm]
    rfl
  have hik : isom k = isom h * isom g * (isom h)⁻¹ := by
    rw [hk, isom_mul, isom_mul]
    rw [eq_inv_of_mul_eq_one_left (show isom h⁻¹ * isom h = 1 by rw [← isom_mul, inv_mul_cancel, isom_one])]
  have hpow : ∀ n : ℤ, isom k ^ n = isom h * isom g ^ n * (isom h)⁻¹ := fun n => by rw [hik, conj_zpow]
  rw [← vol_image_smulH h F]
  refine vol_eq_top_of_similarity (k := isom k) (vol_image_smulH k) (pow_ne_zero 2 hα)
    (c := (e00 (ent k)) ^ 2 * (e01 (ent k) * (e00 (ent k))⁻¹)) (fun p => ?_) (fun p => ?_) (fun p hp => ?_)
    ((isom h).toHomeomorph.measurableEmbedding.measurableSet_image.2 hF) (fun p => ?_)
  · rw [isom_apply, hact]; ring
  · rw [isom_apply, hact, norm_pow]
  · refine hfix ((isom h)⁻¹ p) ?_
    have h1 : isom h (isom g ((isom h)⁻¹ p)) = p := by
      have := hp; rw [hik] at this; exact this
    have h2 := congrArg (⇑(isom h)⁻¹) h1
    rw [show (isom h)⁻¹ (isom h (isom g ((isom h)⁻¹ p))) = isom g ((isom h)⁻¹ p) from
      (isom h).symm_apply_apply _] at h2
    exact h2
  · obtain ⟨n, hn⟩ := hc ((isom h)⁻¹ p)
    exact ⟨n, (isom g ^ n) ((isom h)⁻¹ p), hn, by rw [hpow]; rfl⟩

end QOU.HyperbolicVolume
