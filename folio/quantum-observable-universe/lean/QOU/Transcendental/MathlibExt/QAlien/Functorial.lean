import QOU.Transcendental.MathlibExt.QAlien.Morphism


/-!
# The summation is functorial

Archimedean step: T1 summation_functorial
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- `F_B(z) f₀(z) = f(z) F_A(z)` for a morphism `f` with graded part `f₀`, if `c` is not resonant
for `(A, B)`. This is part (ii) of Lemma 3.1 of Ramis and Sauloy. -/
theorem summation_functorial {q : ℂ} (hq : 1 < ‖q‖) {Θ : ℂ → ℂ} (h : IsTheta q Θ) {c : ℂ}
    (hc : c ≠ 0) (hr : NonResonant q c A B) {f : ℂ → A.E →L[ℂ] B.E} (hf : IsMorphism q A B f)
    {FA : ℂ → A.E →L[ℂ] A.E} {FB : ℂ → B.E →L[ℂ] B.E} (hA : A.IsSummation q c FA)
    (hB : B.IsSummation q c FB) {z : ℂ} (hz : z ≠ 0) (ho : OffSpiral q c z) :
    (FB z).comp (deg A.σ B.σ 0 (f z)) = (f z).comp (FA z) := by
  obtain ⟨XA, hXA, hXAe⟩ := hA.rescaled h hc
  obtain ⟨XB, hXB, hXBe⟩ := hB.rescaled h hc
  have hup := hf.up hq
  let f₀ : ℂ → A.E →L[ℂ] B.E := fun z => deg A.σ B.σ 0 (f z)
  let g : ℂ → A.E →L[ℂ] B.E := fun z => A.σ.low B.σ (Θ (z / c)) (f z)
  have hf₀ : DifferentiableOn ℂ f₀ {0}ᶜ := holo_deg hf.holo 0
  have hg : DifferentiableOn ℂ g {0}ᶜ :=
    (Joint.low (D := {c}) A.σ B.σ (Joint.ofRight (h.comp_holo hc))
      (Joint.ofRight hf.holo)).right c rfl
  have hge : ∀ z, z ≠ 0 → OffSpiral q c z →
      g z = (B.σ.w (Θ (z / c))⁻¹).comp ((f z).comp (A.σ.w (Θ (z / c)))) := fun z hz ho =>
    (hup z hz).low_eq ((h.ne_iff hc hz).2 ho)
  have hq0 := h.q_ne
  have hoq : ∀ z, z ≠ 0 → OffSpiral q c z → OffSpiral q c (q * z) := fun z hz ho =>
    (h.ne_iff hc (mul_ne_zero hq0 hz)).1 (by
      rw [mul_div_assoc, h.shift _ (div_ne_zero hz hc)]
      exact mul_ne_zero (div_ne_zero hz hc) ((h.ne_iff hc hz).2 ho))
  have hWh : ∀ C : QModule, DifferentiableOn ℂ (C.W Θ c) {0}ᶜ := fun C =>
    (C.W_joint h.holo (D := {c}) fun h => hc h.symm).right c rfl
  -- the rescaled morphism
  have hgi : ∀ z, z ≠ 0 → (g (q * z)).comp (A.gr c + A.W Θ c z) =
      (B.gr c + B.W Θ c z).comp (g z) := fun z hz => by
    refine sub_eq_zero.1 (h.eq_zero_of_offSpiral hc (f := fun z => (g (q * z)).comp
      (A.gr c + A.W Θ c z) - (B.gr c + B.W Θ c z).comp (g z)) ?_
      (fun z hz ho => sub_eq_zero.2 ?_) hz)
    · exact (((hg.comp (by fun_prop) fun z hz => mul_ne_zero hq0 hz).clm_comp
        ((hWh A).const_add _)).sub (((hWh B).const_add _).clm_comp hg)).continuousOn
    · have h1 := conj_intertwine h hc hz ho (hf.intertwine z hz)
      rwa [← hge z hz ho, ← hge _ (mul_ne_zero hq0 hz) (hoq z hz ho),
        mat_conj h hc hz ho, mat_conj h hc hz ho] at h1
  -- the graded part of the morphism
  have hf₀i : ∀ z, z ≠ 0 → (f₀ (q * z)).comp (A.gr c) = (B.gr c).comp (f₀ z) := fun z hz => by
    have h1 := hf.deg_eq hq0 hup hz
    rw [zpow_zero, one_smul] at h1
    have h2 := w_deg_rect c hc 0 (f (q * z))
    rw [zpow_zero, one_smul] at h2
    have h3 := congrArg (fun X => X.comp A.G.1) h2
    exact h3.trans (congrArg (B.σ.w c).comp h1)
  have hT : ∀ z, z ≠ 0 → (g z).comp (XA z) - (XB z).comp (f₀ z) = 0 := fun z hz => by
    refine rigid_triangular (K := B.W Θ c) hq0 hc hr
      (T := fun z => (g z).comp (XA z) - (XB z).comp (f₀ z))
      ((hg.clm_comp hXA.holo).sub (hXB.holo.clm_comp hf₀)) (fun z hz => ?_)
      (fun z => ((Up.dg _).comp ((B.U_up z).low _)).mono (by norm_num))
      (fun z hz => ?_) hz
    · have e1 : (g z).comp (XA z) - (XB z).comp (f₀ z) =
          (g z).comp (XA z - 1) + (g z - f₀ z) - (XB z - 1).comp (f₀ z) := by
        ext x
        simp only [ContinuousLinearMap.sub_apply, ContinuousLinearMap.add_apply,
          ContinuousLinearMap.comp_apply, ContinuousLinearMap.one_apply, map_sub]
        abel
      have h0 : deg A.σ B.σ 0 (g z) = f₀ z := ext_blk A.σ B.σ fun μ ν x => by
        simp only [f₀, g, blk_deg, blk_low]
        split_ifs with h
        · rw [h, add_zero, sub_self, Int.toNat_zero, pow_zero, one_smul]
        · rfl
      have h1 : Up A.σ B.σ 0 (g z) := (hup z hz).low _
      have h2 := h1.sub_deg
      rw [h0] at h2
      change Up A.σ B.σ 1 ((g z).comp (XA z) - (XB z).comp (f₀ z))
      rw [e1]
      exact ((h1.comp (hXA.unipotent z)).add h2).sub ((hXB.unipotent z).comp (Up.deg 0 (f z)))
    · have h1 : (XA (q * z)).comp (A.gr c) = (A.gr c + A.W Θ c z).comp (XA z) := hXA.gauge z hz
      have h2 : (XB (q * z)).comp (B.gr c) = (B.gr c + B.W Θ c z).comp (XB z) := hXB.gauge z hz
      simp only [ContinuousLinearMap.sub_comp, ContinuousLinearMap.comp_sub]
      rw [ContinuousLinearMap.comp_assoc, h1, ← ContinuousLinearMap.comp_assoc, hgi z hz,
        ContinuousLinearMap.comp_assoc _ (f₀ (q * z)), hf₀i z hz,
        ← ContinuousLinearMap.comp_assoc (XB (q * z)), h2]
      rfl
  have h1 := sub_eq_zero.1 (hT z hz)
  rw [hge z hz ho, hXAe z hz ho, hXBe z hz ho] at h1
  have ht := (h.ne_iff hc hz).2 ho
  have h3 := w_deg_rect (Θ (z / c)) ht 0 (f z)
  rw [zpow_zero, one_smul] at h3
  ext x
  have h2 := congrArg (B.σ.w (Θ (z / c))) (DFunLike.congr_fun h1 (A.σ.w (Θ (z / c))⁻¹ x))
  have h4 := DFunLike.congr_fun h3 (A.σ.w (Θ (z / c))⁻¹ x)
  simp only [ContinuousLinearMap.comp_apply, dg_dg _ (zpow_mul_inv_zpow ht), f₀] at h2 h4 ⊢
  rw [← h4] at h2
  exact h2.symm

end QModule

end MathlibExt.QAlien
