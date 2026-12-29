import QOU.Transcendental.MathlibExt.QAlien.Tensor.Up

/-!
# The summation is compatible with tensor products

Archimedean step: T1 summation_tensor
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable {A B C : QModule} {b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E}

/-- `F_{A ⊗ B} = F_A ⊗ F_B`. This is part (i) of Lemma 3.1 of Ramis and Sauloy. -/
theorem summation_tensor (hb : IsTensor A B C b) {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ) {c : ℂ}
    (hc : c ≠ 0) (hr : NonResonant q c C C) {FA : ℂ → A.E →L[ℂ] A.E} {FB : ℂ → B.E →L[ℂ] B.E}
    {FC : ℂ → C.E →L[ℂ] C.E} (hA : A.IsSummation q c FA) (hB : B.IsSummation q c FB)
    (hC : C.IsSummation q c FC) {z : ℂ} (hz : z ≠ 0) (ho : OffSpiral q c z) (x : A.E) (y : B.E) :
    FC z (b x y) = b (FA z x) (FB z y) := by
  obtain ⟨XA, hXA, hXAe⟩ := hA.rescaled h hc
  obtain ⟨XB, hXB, hXBe⟩ := hB.rescaled h hc
  obtain ⟨XC, hXC, hXCe⟩ := hC.rescaled h hc
  obtain ⟨L, hL, hLd, -⟩ := hb.exists_map
  have hWh : ∀ C : QModule, DifferentiableOn ℂ (C.W Θ c) {0}ᶜ := fun C =>
    (C.W_joint h.holo (D := {c}) fun h => hc h.symm).right c rfl
  have hWt : ∀ z, z ≠ 0 → C.gr c + C.W Θ c z = L (A.gr c + A.W Θ c z) (B.gr c + B.W Θ c z) :=
    fun z hz => by
    refine sub_eq_zero.1 (h.eq_zero_of_offSpiral hc (f := fun z => C.gr c + C.W Θ c z -
      L (A.gr c + A.W Θ c z) (B.gr c + B.W Θ c z)) ?_ (fun z hz ho => sub_eq_zero.2 ?_) hz)
    · exact (((hWh C).const_add _).sub (hLd _ _ _
        ((hWh A).const_add _) ((hWh B).const_add _))).continuousOn
    · have ht := (h.ne_iff hc hz).2 ho
      have hst : z / c * Θ (z / c) ≠ 0 := mul_ne_zero (div_ne_zero hz hc) ht
      rw [← mat_conj h hc hz ho, ← mat_conj h hc hz ho, ← mat_conj h hc hz ho]
      refine hb.ext fun x y => ?_
      rw [hL]
      simp only [ContinuousLinearMap.mul_apply]
      rw [dg_bilinear b hb.slope (zpow_add₀ ht), hb.mat z hz,
        dg_bilinear b hb.slope (zpow_add₀ (inv_ne_zero hst))]
  have hR : C.IsRescaled q Θ c fun z => L (XA z) (XB z) := by
    refine ⟨hLd _ _ _ hXA.holo hXB.holo, fun z => ?_,
      fun z hz => ?_⟩
    · have e1 : L (XA z) (XB z) - 1 = L (XA z - 1) (XB z) + L 1 (XB z - 1) := by
        refine hb.ext fun x y => ?_
        simp only [ContinuousLinearMap.sub_apply, ContinuousLinearMap.add_apply, hL,
          ContinuousLinearMap.one_apply, map_sub, LinearMap.sub_apply]
        abel
      have h0 : Up B.σ B.σ 0 (XB z) := by
        have h2 := ((hXB.unipotent z).mono (by norm_num)).add (Up.one (σ := B.σ))
        rwa [sub_add_cancel] at h2
      have h1 := hb.up (hL _ _) (hXA.unipotent z) h0
      have h2 := hb.up (hL _ _) (Up.one (σ := A.σ)) (hXB.unipotent z)
      rw [add_zero] at h1
      rw [zero_add] at h2
      rw [e1]
      exact h1.add h2
    · rw [hWt z hz]
      refine hb.ext fun x y => ?_
      simp only [ContinuousLinearMap.mul_apply]
      rw [hb.gr_apply c hc, hL, hL, hL]
      exact congrArg₂ (fun u v => b u v) (DFunLike.congr_fun (hXA.gauge z hz) x)
        (DFunLike.congr_fun (hXB.gauge z hz) y)
  have h1 := hXC.unique h.q_ne hc hr hR hz
  have ht := (h.ne_iff hc hz).2 ho
  rw [hXAe z hz ho, hXBe z hz ho, hXCe z hz ho] at h1
  have h2 := congrArg (C.σ.w (Θ (z / c)))
    (DFunLike.congr_fun h1 (b (A.σ.w (Θ (z / c))⁻¹ x) (B.σ.w (Θ (z / c))⁻¹ y)))
  rw [hL] at h2
  simpa only [ContinuousLinearMap.comp_apply, dg_bilinear b hb.slope (zpow_add₀ ht),
    dg_dg _ (zpow_mul_inv_zpow ht)] using h2

end QModule

end MathlibExt.QAlien
