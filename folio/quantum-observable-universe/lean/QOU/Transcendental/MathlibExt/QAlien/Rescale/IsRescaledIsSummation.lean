import QOU.Transcendental.MathlibExt.QAlien.Rescale.ConjIntertwine

/-!
# The summation and the rescaled holomorphic gauge transformation: `IsRescaled.isSummation`

A step of `Rescale`.

Archimedean step: T1 IsRescaled.isSummation
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable (A : QModule)

variable {A}

/-- **Existence form.** A rescaled solution gives a summation. -/
theorem IsRescaled.isSummation {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ) {c : ℂ} (hc : c ≠ 0)
    {F : ℂ → A.E →L[ℂ] A.E} (hF : A.IsRescaled q Θ c F) :
    A.IsSummation q c fun z =>
      1 + A.σ.w (Θ (z / c)) * (F z - 1) * A.σ.w (Θ (z / c))⁻¹ := by
  haveI : CompleteSpace (A.E →L[ℂ] A.E) := FiniteDimensional.complete ℂ _
  have hup : ∀ z t u, Up A.σ A.σ 1 (A.σ.w t * (F z - 1) * A.σ.w u) := fun z t u =>
    (((Up.dg _).comp (hF.unipotent z)).comp (Up.dg _)).mono (by norm_num)
  have hoff : ∀ z, z ≠ 0 → OffSpiral q c z →
      1 + A.σ.w (Θ (z / c)) * (F z - 1) * A.σ.w (Θ (z / c))⁻¹ =
        A.σ.w (Θ (z / c)) * F z * A.σ.w (Θ (z / c))⁻¹ := fun z hz ho => by
    rw [mul_sub, sub_mul, mul_one, A.σ.dg_mul_dg (zpow_mul_inv_zpow ((h.ne_iff hc hz).2 ho))]; abel
  refine ⟨fun z => by rw [add_sub_cancel_left]; exact hup _ _ _, fun μ ν hμν => ?_,
    fun z hz ho => ?_⟩
  · have hG : DifferentiableOn ℂ (fun z => (A.σ.P μ).comp ((F z).comp (A.σ.P ν))) {0}ᶜ :=
      (differentiableOn_const _).clm_comp (hF.holo.clm_comp (differentiableOn_const _))
    have h1 := poleBound_of_holomorphic h.q_ne hc (ν - μ) hG (h.comp_holo hc)
      (fun z hz => (h.ne_iff hc hz).2) (h.comp_zero hc)
    convert h1 using 1
    funext z
    ext x
    have hne : μ ≠ ν := hμν.ne
    simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.add_apply,
      ContinuousLinearMap.one_apply, ContinuousLinearMap.mul_apply, map_add, P_dg, dg_P, P_apply,
      if_neg hne, zero_add, map_smul, ContinuousLinearMap.sub_apply, map_sub, sub_zero,
      ContinuousLinearMap.smul_apply, smul_zero, smul_smul]
    by_cases ht : Θ (z / c) = 0
    · rcases eq_or_ne μ 0 with rfl | hμ0
      · rw [ht, inv_zero, zero_zpow ν hμν.ne', zero_mul, zero_zpow _ (by omega)]
      · rw [ht, zero_zpow μ hμ0, mul_zero, zero_zpow _ (by omega)]
    · rw [inv_zpow, ← zpow_neg, ← zpow_add₀ ht]
      congr 2; ring
  · have hqz : q * z ≠ 0 := mul_ne_zero h.q_ne hz
    have hs : z / c ≠ 0 := div_ne_zero hz hc
    have ht := (h.ne_iff hc hz).2 ho
    have hst : z / c * Θ (z / c) ≠ 0 := mul_ne_zero hs ht
    have htq : Θ (q * z / c) = z / c * Θ (z / c) := by rw [mul_div_assoc, h.shift _ hs]
    have hoq : OffSpiral q c (q * z) := (h.ne_iff hc hqz).1 (htq ▸ hst)
    rw [hoff z hz ho, hoff _ hqz hoq, htq]
    have h1 := hF.gauge z hz
    rw [← mat_conj h hc hz ho, ← gr_conj h hc hz ho] at h1
    have h2 := congrArg (fun X => A.σ.w (z / c * Θ (z / c)) * X * A.σ.w (Θ (z / c))⁻¹) h1
    ext x
    have h3 := DFunLike.congr_fun h2 x
    simp only [ContinuousLinearMap.mul_apply, dg_dg _ (zpow_mul_inv_zpow hst),
      dg_dg _ (zpow_mul_inv_zpow ht)] at h3 ⊢
    exact h3

end QModule

end MathlibExt.QAlien
