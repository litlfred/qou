import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspGrowth.LeAutNorm

/-!
# Growth of a function which vanishes at the cusps: `slashNorm_bounded`

A step of `CuspGrowth`.

Archimedean step: T2 slashNorm_bounded
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set UpperHalfPlane
open scoped Real

/-- `|cz + d|^{-k} |f(σz)|`. -/
noncomputable def slashNorm (f : ℂ → ℂ) (k : ℝ) (σ : SL2Z) (z : ℂ) : ℝ :=
  autNorm σ z ^ (-k) * ‖f (moebius σ z)‖

/-- Bounded on the fundamental domain, for one `σ`. -/
theorem slashNorm_bounded {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f upperHalf) (k : ℝ) (σ : SL2Z)
    (h : ∃ A C : ℝ, ∀ z : ℂ, A ≤ z.im → 0 < z.im → slashNorm f k σ z ≤ C) :
    ∃ C : ℝ, ∀ z : ℍ, z ∈ ModularGroup.fd → slashNorm f k σ z ≤ C := by
  obtain ⟨A, C, h⟩ := h
  have hK : IsCompact (Icc (-1 / 2 : ℝ) (1 / 2) ×ℂ Icc (1 / 2 : ℝ) (max A 1)) :=
    isCompact_Icc.reProdIm isCompact_Icc
  have hpos : ∀ z ∈ Icc (-1 / 2 : ℝ) (1 / 2) ×ℂ Icc (1 / 2 : ℝ) (max A 1), 0 < z.im := fun z hz =>
      by
    have := hz.2.1; linarith
  have hcont : ContinuousOn (slashNorm f k σ) (Icc (-1 / 2 : ℝ) (1 / 2) ×ℂ
      Icc (1 / 2 : ℝ) (max A 1)) := fun z hz => by
    have hz0 := hpos z hz
    have hne : (σ.c : ℂ) * z + σ.d ≠ 0 := norm_pos_iff.1 (autNorm_pos σ ⟨z, hz0⟩)
    have h1 : ContinuousAt (moebius σ) z := by
      unfold moebius; exact ContinuousAt.div (by fun_prop) (by fun_prop) hne
    have h2 : 0 < (moebius σ z).im := by
      have := (coe_specialLinearGroup_apply σ (show ℍ from ⟨z, hz0⟩)).symm
      rw [show moebius σ z = _ from this]; exact (σ • (show ℍ from ⟨z, hz0⟩)).im_pos
    have h3 : ContinuousAt f (moebius σ z) := (hf.differentiableAt
      ((isOpen_lt continuous_const Complex.continuous_im).mem_nhds h2)).continuousAt
    have h4 : ContinuousAt (autNorm σ) z := by unfold autNorm; fun_prop
    exact ((h4.rpow_const (.inl (norm_pos_iff.2 hne).ne')).mul
      (h3.comp (f := moebius σ) h1).norm).continuousWithinAt
  obtain ⟨C', hC'⟩ := hK.bddAbove_image hcont
  refine ⟨max C C', fun z hz => ?_⟩
  rcases le_total A z.im with h1 | h1
  · exact (h z h1 z.im_pos).trans (le_max_left _ _)
  · refine (hC' ⟨z, ⟨?_, ?_, ?_⟩, rfl⟩).trans (le_max_right _ _)
    · have := abs_le.1 hz.2
      constructor <;> simp only [coe_re] <;> linarith
    · have h2 := ModularGroup.three_le_four_mul_im_sq_of_mem_fd hz
      simp only [coe_im]
      nlinarith [z.im_pos]
    · exact h1.trans (le_max_left _ _)

end QOU.MassTheory.McSpiritRolenModularResurgence
