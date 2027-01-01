import QOU.Transcendental.MathlibExt.QAlien.Rescale.IsRescaledIsSummation

/-!
# The summation and the rescaled holomorphic gauge transformation

With `t = θ_c(z)`, a summation is `F = t^μ F' (t^μ)⁻¹`, where `F'` is holomorphic on `ℂ \ {0}` and
satisfies an equation whose graded part `A₀(c)` is constant.

Archimedean step: T1 IsSummation.rescaled
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable (A : QModule)

variable {A}

/-- **Uniqueness form.** Off the spiral a summation is the conjugate of a rescaled solution. -/
theorem IsSummation.rescaled {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ) {c : ℂ} (hc : c ≠ 0)
    {F : ℂ → A.E →L[ℂ] A.E} (hF : A.IsSummation q c F) :
    ∃ F', A.IsRescaled q Θ c F' ∧ ∀ z, z ≠ 0 → OffSpiral q c z →
      F' z = (A.σ.w (Θ (z / c))⁻¹).comp ((F z).comp (A.σ.w (Θ (z / c)))) := by
  haveI : CompleteSpace (A.E →L[ℂ] A.E) := FiniteDimensional.complete ℂ _
  have hex : ∀ μ ν : ℤ, ∃ G : ℂ → A.E →L[ℂ] A.E, DifferentiableOn ℂ G {0}ᶜ ∧
      ∀ z, z ≠ 0 → OffSpiral q c z → μ < ν →
        G z = Θ (z / c) ^ (ν - μ) • (A.σ.P μ).comp ((F z).comp (A.σ.P ν)) := fun μ ν => by
    by_cases hμν : μ < ν
    · obtain ⟨G, h1, h2⟩ := (hF.pole μ ν hμν).exists_holomorphic (h.comp_holo hc)
        (fun z hz => (h.ne_iff hc hz).2) (h.comp_zero hc)
      exact ⟨G, h1, fun z hz ho _ => h2 z hz ho⟩
    · exact ⟨fun _ => 0, differentiableOn_const _, fun _ _ _ h => (hμν h).elim⟩
  choose G hG1 hG2 using hex
  let X : ℂ → A.E →L[ℂ] A.E := fun z => ∑ μ ∈ A.σ.s, ∑ ν ∈ A.σ.s,
    if μ < ν then (A.σ.P μ).comp ((G μ ν z).comp (A.σ.P ν)) else 0
  have hXup : ∀ z, Up A.σ A.σ 1 (X z) := fun z => Up.sum fun μ _ => Up.sum fun ν _ => by
    split_ifs with hμν
    · intro κ l hl x
      simp only [ContinuousLinearMap.comp_apply, P_apply]
      by_cases h1 : κ = μ
      · rw [if_pos h1, if_neg (by omega), map_zero, map_zero]
      · rw [if_neg h1]
    · exact Up.zero _
  have hXh : DifferentiableOn ℂ X {0}ᶜ := DifferentiableOn.fun_sum fun μ _ =>
    DifferentiableOn.fun_sum fun ν _ => by
      by_cases hμν : μ < ν
      · simp only [if_pos hμν]
        exact (differentiableOn_const _).clm_comp ((hG1 μ ν).clm_comp (differentiableOn_const _))
      · simp only [if_neg hμν]
        exact differentiableOn_const _
  have hoff : ∀ z, z ≠ 0 → OffSpiral q c z →
      1 + X z = (A.σ.w (Θ (z / c))⁻¹).comp ((F z).comp (A.σ.w (Θ (z / c)))) := fun z hz ho => by
    have ht := (h.ne_iff hc hz).2 ho
    have hFz : F z = 1 + (F z - 1) := by abel
    have h1 : X z = (A.σ.w (Θ (z / c))⁻¹).comp ((F z - 1).comp (A.σ.w (Θ (z / c)))) := by
      rw [← ((hF.unipotent z).mono (by norm_num)).low_eq ht]
      refine Finset.sum_congr rfl fun μ _ => Finset.sum_congr rfl fun ν _ => ?_
      ext x
      split_ifs with hμν
      · rw [hG2 μ ν z hz ho hμν]
        simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.smul_apply, map_smul,
          P_apply, if_true, ContinuousLinearMap.sub_apply, ContinuousLinearMap.one_apply, map_sub,
          if_neg hμν.ne, sub_zero]
        rw [← zpow_natCast, Int.toNat_of_nonneg (by linarith)]
      · rw [ContinuousLinearMap.smul_apply, ContinuousLinearMap.comp_apply,
          ContinuousLinearMap.comp_apply, hF.unipotent z μ ν (by linarith) x, smul_zero,
          ContinuousLinearMap.zero_apply]
    rw [h1]
    ext x
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.sub_apply, ContinuousLinearMap.one_apply, map_sub,
        dg_dg _ (inv_zpow_mul_zpow ht)]
    abel
  refine ⟨fun z => 1 + X z, ⟨hXh.const_add 1, fun z => by rw [add_sub_cancel_left]; exact hXup z,
    fun z hz => ?_⟩, hoff⟩
  have hz' : DifferentiableOn ℂ (fun z => 1 + X z) {0}ᶜ := hXh.const_add 1
  have hW : DifferentiableOn ℂ (A.W Θ c) {0}ᶜ :=
    (A.W_joint h.holo (D := {c}) fun h => hc h.symm).right c rfl
  refine sub_eq_zero.1 (h.eq_zero_of_offSpiral hc (f := fun z => (1 + X (q * z)) * A.gr c -
    (A.gr c + A.W Θ c z) * (1 + X z)) ?_ (fun z hz ho => sub_eq_zero.2 ?_) hz)
  · exact (((hz'.comp (by fun_prop) fun z hz => mul_ne_zero h.q_ne hz).mul_const _).sub
      ((hW.const_add _).mul hz')).continuousOn
  · have ht := (h.ne_iff hc hz).2 ho
    have hs : z / c ≠ 0 := div_ne_zero hz hc
    have hoq : OffSpiral q c (q * z) := (h.ne_iff hc (mul_ne_zero h.q_ne hz)).1 (by
      rw [mul_div_assoc, h.shift _ hs]; exact mul_ne_zero hs ht)
    have h1 := conj_intertwine h hc hz ho (hF.gauge z hz ho)
    rwa [← hoff z hz ho, ← hoff _ (mul_ne_zero h.q_ne hz) hoq, mat_conj h hc hz ho,
      gr_conj h hc hz ho] at h1

end QModule

end MathlibExt.QAlien
