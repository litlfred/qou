import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.ChInvLe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.HasFlowKl
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.IntegralDir
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.KerSubLe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.SumKl

/-!
# The Biot–Savart field of a field without divergence has finite energy: `BS_decay`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `BS_decay`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- **Decay of the Biot–Savart field.** -/
theorem BS_decay (h : CDiff 1 V) (hs : HasCompactSupport V) (hd : ∀ x, div V x = 0) : ∃ K, ∀ y, ‖BS V y‖ ≤ K / ch y ^ 2 := by
  obtain ⟨M, hM⟩ := hs.exists_bound_of_continuousOn continuous_ch.continuousOn
  obtain ⟨A, hA⟩ := hs.exists_bound_of_continuous h.continuous
  have hA0 : 0 ≤ A := (norm_nonneg _).trans (hA 1)
  set M' := max M 1 with hM'
  have hM1 : 1 ≤ M' := le_max_right _ _
  have hMx : ∀ x, V x ≠ 0 → ch x ≤ M' := fun x hx => (le_abs_self _).trans ((hM x (subset_tsupport V hx)).trans (le_max_left _ _))
  set K₁ := (1 / (4 * π)) * (28 * M' ^ 2 * A * (4 * M' ^ 2) * vol.real (tsupport V)) with hK₁
  have inv_ch : ∀ y : H3, ch y⁻¹ = ch y := fun y => by
    rw [ch, ch, ← dist_mul y y⁻¹, mul_inv_cancel, dist_comm]
  have far : ∀ y, 4 * M' ≤ ch y → ‖BS V y‖ ≤ K₁ / ch y ^ 2 := fun y hyc => by
    have hcy := ch_pos y
    have i1 := integrable_apply locallyIntegrable_kerL (h.hasFlow y).cont (isCompact_tsupport_mul hs y)
    have e0 : ∫ x, dkl x (V (y * x)) ∂vol = 0 := by
      rw [← integral_dir h hs hd y hasFlow_kl]; simp only [sum_kl]
    have i2 : Integrable (fun x => dkl x (V (y * x))) vol := by
      refine Continuous.integrable_of_hasCompactSupport ?_ (supp_of (isCompact_tsupport_mul hs y) fun x hx => by
        rw [hx]; simp [dkl, dhy])
      have c1 := (h.hasFlow y).cont
      have c2 := continuous_ch
      have hne : ∀ x : H3, ch x ≠ 0 := fun x => (ch_pos x).ne'
      exact ((c2.inv₀ hne).smul (continuous_dhy c1)).sub
        (((continuous_gch.inner c1).div (c2.pow 2) fun x => pow_ne_zero 2 (hne x)).smul continuous_hy)
    have i3 : Integrable (fun x => (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x (V (y * x)))) vol :=
      ((crossL (hy y⁻¹)).integrable_comp i2).smul (ch y⁻¹)⁻¹
    have e1 : ∫ x, (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x (V (y * x))) ∂vol = 0 := by
      rw [integral_smul, show ∫ x, cross (hy y⁻¹) (dkl x (V (y * x))) ∂vol = crossL (hy y⁻¹) (∫ x, dkl x (V (y * x)) ∂vol) from
        (crossL (hy y⁻¹)).integral_comp_comm i2, e0, map_zero, smul_zero]
    have e2 : BS V y = (1 / (4 * π)) • ∫ x, (kerL x (V (y * x)) - (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x (V (y * x)))) ∂vol := by
      rw [integral_sub i1 i3, e1, sub_zero, BS_eq]; rfl
    have b : ∀ x, ‖kerL x (V (y * x)) - (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x (V (y * x)))‖ ≤
        ((fun x => y * x) ⁻¹' tsupport V).indicator (fun _ => 28 * M' ^ 2 * A * (4 * M' ^ 2) / ch y ^ 2) x := fun x => by
      by_cases hx : V (y * x) = 0
      · rw [hx, map_zero, show dkl x 0 = 0 by simp [dkl, dhy], ← crossL_apply, map_zero, smul_zero, sub_zero, norm_zero]
        exact indicator_nonneg (fun _ _ => by positivity) _
      · rw [indicator_of_mem (show x ∈ (fun x => y * x) ⁻¹' tsupport V from subset_tsupport V hx), kerL_apply]
        have k1 := hMx _ hx
        have k2 := ch_inv_le y x
        have k0 := ch_pos x
        have k3 := one_le_ch (y * x)
        rw [inv_ch] at k2
        have k4 : ch y ≤ 2 * M' * ch x := k2.trans (by gcongr)
        have k5 : 2 ≤ ch x := by nlinarith [hyc]
        refine (ker_sub_le y x _ k5).trans ?_
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have k6 : ch y ^ 2 ≤ 4 * M' ^ 2 * ch x ^ 2 := by
          calc ch y ^ 2 ≤ (2 * M' * ch x) ^ 2 := by gcongr
            _ = _ := by ring
        calc _ ≤ 28 * M' ^ 2 * A * (4 * M' ^ 2 * ch x ^ 2) := by gcongr; exact hA _
          _ = _ := by ring
    have hms : MeasurableSet ((fun x => y * x) ⁻¹' tsupport V) :=
      ((isClosed_tsupport V).preimage (continuous_const.mul continuous_id)).measurableSet
    have hv : vol.real ((fun x => y * x) ⁻¹' tsupport V) = vol.real (tsupport V) := by
      rw [Measure.real, measure_preimage_mul, Measure.real]
    have hfin : vol ((fun x => y * x) ⁻¹' tsupport V) ≠ ⊤ := by rw [measure_preimage_mul]; exact hs.measure_lt_top.ne
    rw [e2, norm_smul, Real.norm_of_nonneg (by positivity)]
    refine (mul_le_mul_of_nonneg_left (norm_integral_le_of_norm_le ((integrable_indicator_iff hms).2 (integrableOn_const hfin))
      (Eventually.of_forall b)) (by positivity)).trans (le_of_eq ?_)
    rw [integral_indicator hms, setIntegral_const, hv, smul_eq_mul, hK₁]; ring
  obtain ⟨K₂, hK₂⟩ := (isCompact_ch_le (4 * M')).exists_bound_of_continuousOn (h.BS hs).continuous.continuousOn
  refine ⟨max K₁ (K₂ * (4 * M') ^ 2), fun y => ?_⟩
  have hcy := ch_pos y
  rcases le_total (4 * M') (ch y) with hy | hy
  · exact (far y hy).trans (by gcongr; exact le_max_left _ _)
  · rw [le_div_iff₀ (by positivity)]
    refine le_trans ?_ (le_max_right _ _)
    have := hK₂ y hy
    have h0 := (norm_nonneg _).trans this
    gcongr

end QOU.FluidDynamics.H3
