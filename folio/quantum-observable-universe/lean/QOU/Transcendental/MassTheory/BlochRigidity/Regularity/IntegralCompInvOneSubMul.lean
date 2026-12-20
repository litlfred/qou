import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.IntegralCompOneSubMul
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.RingTheory.Complex
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.Calculus.BumpFunction.Normed
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Convolution
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.MassTheory.BlochRigidity.Algebra
import QOU.Core.RegularityAlgebra

/-!
# `Regularity`, step 4 of 9: `integral_comp_inv_one_sub_mul`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Regularity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_comp_inv_one_sub_mul
-/


open MeasureTheory Complex

namespace QOU.Archimedean.BlochRigidity


/-- `∫ F(y) dy = ∫ ‖c/(1−ct)²‖² F((1 − c t)⁻¹) dt`. -/
theorem integral_comp_inv_one_sub_mul {c : ℂ} (hc : c ≠ 0) (F : ℂ → ℝ) :
    ∫ y, F y = ∫ t, Complex.normSq (c / (1 - c * t) ^ 2) * F ((1 - c * t)⁻¹) := by
  have integral_eq_compl_singleton (a : ℂ) (F : ℂ → ℝ) :
      ∫ y in ({a}ᶜ : Set ℂ), F y = ∫ y, F y := by
    rw [Measure.restrict_eq_self_of_ae_mem]
    rw [ae_iff]; simp
  set S : Set ℂ := {c⁻¹}ᶜ
  have hS1 : ∀ t ∈ S, 1 - c * t ≠ 0 := by
    intro t ht h
    apply ht
    show t = c⁻¹
    field_simp
    linear_combination -h
  have h := integral_image_holo (g := fun t => (1 - c * t)⁻¹) (g' := fun t => c / (1 - c * t) ^ 2)
    (S := S) (measurableSet_singleton _).compl
    (fun y hy => by
      have h0 : HasDerivAt (fun t => 1 - c * t) (-c) y := by
        simpa using ((hasDerivAt_id y).const_mul c).const_sub 1
      have h1 := h0.inv (hS1 y hy)
      convert h1 using 1; field_simp)
    (fun a ha b hb hab => by
      have := inv_inj.1 hab
      exact mul_left_cancel₀ hc (by linear_combination -this)) F
  have himg : (fun t => (1 - c * t)⁻¹) '' S = ({0}ᶜ : Set ℂ) := by
    ext y; constructor
    · rintro ⟨t, ht, rfl⟩; exact inv_ne_zero (hS1 t ht)
    · intro hy
      have hy' : y ≠ 0 := hy
      refine ⟨(1 - y⁻¹) / c, ?_, ?_⟩
      · intro h
        have h' : (1 - y⁻¹) / c = c⁻¹ := h
        field_simp at h'
        have : (1:ℂ) = 0 := by linear_combination -h'
        exact one_ne_zero this
      · simp only; field_simp; ring
  rw [himg, integral_eq_compl_singleton, integral_eq_compl_singleton] at h
  exact h


end QOU.Archimedean.BlochRigidity
