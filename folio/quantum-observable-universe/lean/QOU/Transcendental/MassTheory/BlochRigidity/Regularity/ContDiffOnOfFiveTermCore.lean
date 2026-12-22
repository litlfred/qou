import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffInvKernel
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
# `Regularity`, step 8 of 9: `contDiffOn_of_fiveTerm_core`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Regularity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 contDiffOn_of_fiveTerm_core
-/


open MeasureTheory Complex

namespace QOU.Archimedean.BlochRigidity


/-- **Regularity core.** Let `φ` be continuous on `{0,1}ᶜ`, inversion-odd and satisfying
the five-term relation.  Let `X, Y` be compact, with `X, Y ⊆ {0,1}ᶜ` and `X ∩ Y = ∅`, let
`ψ` be smooth with `∫ ψ = 1`, vanishing off `Y` and off `‖y‖ ≤ M`.  Then `φ` is smooth on any
open `s ⊆ X`. -/
theorem contDiffOn_of_fiveTerm_core {φ : ℂ → ℝ} (hφ : ContinuousOn φ {0, 1}ᶜ)
    (hinv : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z)
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0)
    {X Y s : Set ℂ} (hX : IsCompact X) (hY : IsCompact Y) (hs : IsOpen s) (hsX : s ⊆ X)
    (hX0 : ∀ x ∈ X, x ≠ 0) (hX1 : ∀ x ∈ X, x ≠ 1)
    (hY0 : ∀ y ∈ Y, y ≠ 0) (hY1 : ∀ y ∈ Y, y ≠ 1) (hXY : ∀ x ∈ X, ∀ y ∈ Y, x ≠ y)
    {ψ : ℂ → ℝ} (hψ : ContDiff ℝ (⊤ : ℕ∞) ψ) (hψ1 : ∫ y, ψ y = 1)
    (hψY : ∀ y ∉ Y, ψ y = 0) {M : ℝ} (hM : 0 < M) (hYM : ∀ y ∈ Y, ‖y‖ ≤ M) :
    ContDiffOn ℝ (⊤ : ℕ∞) φ s := by
  set U : Set ℂ := {0, 1}ᶜ
  set Ψ : ℂ → ℝ := fun w => Complex.normSq w⁻¹ ^ 2 * ψ w⁻¹
  have hψc : Continuous ψ := hψ.continuous
  have hΨ : ContDiff ℝ (⊤ : ℕ∞) Ψ := by
    refine contDiff_invKernel hM hψ (fun y hy => hψY y fun hyY => ?_) (hψY 0 fun h0 => hY0 0 h0 rfl)
    exact absurd (hYM y hyY) (not_le.2 hy)
  -- kernels
  set KA : ℂ → ℂ → ℝ := fun x t => Complex.normSq x * ψ (x * t)
  set KB : ℂ → ℂ → ℝ := fun x t => Complex.normSq (1 - x⁻¹) * Ψ (1 - (1 - x⁻¹) * t)
  set KC : ℂ → ℂ → ℝ := fun x t => Complex.normSq (1 - x) * ψ (1 - (1 - x) * t)
  -- compact supports in the parameter-free variable
  set kA : Set ℂ := (fun p : ℂ × ℂ => p.2 / p.1) '' (X ×ˢ Y)
  set kB : Set ℂ := (fun p : ℂ × ℂ => (1 - p.2⁻¹) / (1 - p.1⁻¹)) '' (X ×ˢ Y)
  set kC : Set ℂ := (fun p : ℂ × ℂ => (1 - p.2) / (1 - p.1)) '' (X ×ˢ Y)
  have hXY' := hX.prod hY
  have hkA : IsCompact kA := hXY'.image_of_continuousOn
    (continuousOn_snd.div continuousOn_fst fun p hp => hX0 p.1 hp.1)
  have hkB : IsCompact kB := by
    refine hXY'.image_of_continuousOn (ContinuousOn.div ?_ ?_ ?_)
    · exact continuousOn_const.sub (continuousOn_snd.inv₀ fun p hp => hY0 p.2 hp.2)
    · exact continuousOn_const.sub (continuousOn_fst.inv₀ fun p hp => hX0 p.1 hp.1)
    · exact fun p hp => one_sub_inv_ne_zero (hX1 p.1 hp.1)
  have hkC : IsCompact kC := by
    refine hXY'.image_of_continuousOn (ContinuousOn.div ?_ ?_ ?_)
    · exact continuousOn_const.sub continuousOn_snd
    · exact continuousOn_const.sub continuousOn_fst
    · exact fun p hp => sub_ne_zero.2 (Ne.symm (hX1 p.1 hp.1))
  have hkAU : kA ⊆ U := by
    rintro _ ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩
    refine mem_U.2 ⟨div_ne_zero (hY0 y hy) (hX0 x hx), ?_⟩
    rw [Ne, div_eq_one_iff_eq (hX0 x hx)]; exact Ne.symm (hXY x hx y hy)
  have hkBU : kB ⊆ U := by
    rintro _ ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩
    exact mem_U.2 (flip_args (hX1 x hx) (hY1 y hy) (hXY x hx y hy)).1
  have hkCU : kC ⊆ U := by
    rintro _ ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩
    exact mem_U.2 (flip_args (hX1 x hx) (hY1 y hy) (hXY x hx y hy)).2
  -- the kernels vanish off the compact supports
  have hψmem : ∀ y, ψ y ≠ 0 → y ∈ Y := fun y h => by_contra fun hn => h (hψY y hn)
  have hKA0 : ∀ p ∈ s, ∀ t ∉ kA, KA p t = 0 := by
    intro x hx t ht
    have hx0 := hX0 x (hsX hx)
    have : ψ (x * t) = 0 := by
      by_contra h
      exact ht ⟨(x, x * t), ⟨hsX hx, hψmem _ h⟩, by simp [mul_div_cancel_left₀ _ hx0]⟩
    simp [KA, this]
  have hKB0 : ∀ p ∈ s, ∀ t ∉ kB, KB p t = 0 := by
    intro x hx t ht
    have hc := one_sub_inv_ne_zero (hX1 x (hsX hx))
    have : ψ (1 - (1 - x⁻¹) * t)⁻¹ = 0 := by
      by_contra h
      refine ht ⟨(x, (1 - (1 - x⁻¹) * t)⁻¹), ⟨hsX hx, hψmem _ h⟩, ?_⟩
      simp only [inv_inv, sub_sub_cancel]
      exact mul_div_cancel_left₀ _ hc
    simp [KB, Ψ, this]
  have hKC0 : ∀ p ∈ s, ∀ t ∉ kC, KC p t = 0 := by
    intro x hx t ht
    have hc : 1 - x ≠ 0 := sub_ne_zero.2 (Ne.symm (hX1 x (hsX hx)))
    have : ψ (1 - (1 - x) * t) = 0 := by
      by_contra h
      refine ht ⟨(x, 1 - (1 - x) * t), ⟨hsX hx, hψmem _ h⟩, ?_⟩
      simp only [sub_sub_cancel]
      exact mul_div_cancel_left₀ _ hc
    simp [KC, this]
  -- the kernels are smooth on `s × ℂ`
  have hsU : ∀ p ∈ s ×ˢ (Set.univ : Set ℂ), p.1 ≠ 0 := fun p hp => hX0 p.1 (hsX hp.1)
  have hcB : ContDiffOn ℝ (⊤ : ℕ∞) (fun p : ℂ × ℂ => 1 - p.1⁻¹) (s ×ˢ Set.univ) :=
    contDiffOn_const.sub ((contDiffOn_inv ℝ).comp contDiff_fst.contDiffOn
      fun p hp => hsU p hp)
  have hKAs : ContDiffOn ℝ (⊤ : ℕ∞) (Function.uncurry KA) (s ×ˢ Set.univ) :=
    ((contDiff_normSq.comp contDiff_fst).mul
      (hψ.comp (contDiff_fst.mul contDiff_snd))).contDiffOn
  have hKBs : ContDiffOn ℝ (⊤ : ℕ∞) (Function.uncurry KB) (s ×ˢ Set.univ) :=
    (contDiff_normSq.comp_contDiffOn hcB).mul
      (hΨ.comp_contDiffOn (contDiffOn_const.sub (hcB.mul contDiff_snd.contDiffOn)))
  have hKCs : ContDiffOn ℝ (⊤ : ℕ∞) (Function.uncurry KC) (s ×ˢ Set.univ) :=
    ((contDiff_normSq.comp (contDiff_const.sub contDiff_fst)).mul
      (hψ.comp (contDiff_const.sub ((contDiff_const.sub contDiff_fst).mul contDiff_snd)))).contDiffOn
  have hA := contDiffOn_integral_kernel hkA hkAU hφ hs hKAs hKA0
  have hB := contDiffOn_integral_kernel hkB hkBU hφ hs hKBs hKB0
  have hC := contDiffOn_integral_kernel hkC hkCU hφ hs hKCs hKC0
  -- the integral identity on `s`
  refine ((contDiffOn_const (c := ∫ y, ψ y * φ y)).sub hA |>.sub hB |>.add hC).congr ?_
  intro x hx
  have hxX := hsX hx
  have hx0 := hX0 x hxX
  have hx1 := hX1 x hxX
  have hcx : 1 - x⁻¹ ≠ 0 := one_sub_inv_ne_zero hx1
  have hcx' : 1 - x ≠ 0 := sub_ne_zero.2 (Ne.symm hx1)
  -- integrability of the four terms
  have hint : ∀ g : ℂ → ℂ, ContinuousOn g Y → (∀ y ∈ Y, g y ∈ U) →
      Integrable (fun y => ψ y * φ (g y)) := by
    intro g hg hgU
    refine integrable_of_vanish hY (hψc.continuousOn.mul (hφ.comp hg hgU)) ?_
    intro y hy; simp [hψY y hy]
  have i1 := hint id continuousOn_id fun y hy => mem_U.2 ⟨hY0 y hy, hY1 y hy⟩
  have i2 := hint (fun y => y / x) (continuousOn_id.div_const x) fun y hy => by
    refine mem_U.2 ⟨div_ne_zero (hY0 y hy) hx0, ?_⟩
    rw [Ne, div_eq_one_iff_eq hx0]; exact Ne.symm (hXY x hxX y hy)
  have i3 := hint (fun y => (1 - y⁻¹) / (1 - x⁻¹))
    ((continuousOn_const.sub (continuousOn_id.inv₀ fun y hy => hY0 y hy)).div_const _)
    fun y hy => mem_U.2 (flip_args hx1 (hY1 y hy) (hXY x hxX y hy)).1
  have i4 := hint (fun y => (1 - y) / (1 - x))
    ((continuousOn_const.sub continuousOn_id).div_const _)
    fun y hy => mem_U.2 (flip_args hx1 (hY1 y hy) (hXY x hxX y hy)).2
  have hpt : ∀ y, ψ y * φ x = ψ y * φ (id y) - ψ y * φ (y / x)
      - ψ y * φ ((1 - y⁻¹) / (1 - x⁻¹)) + ψ y * φ ((1 - y) / (1 - x)) := by
    intro y
    by_cases hy : y ∈ Y
    · rw [five_term_rearranged hinv h5 hx0 hx1 (hY0 y hy) (hY1 y hy) (hXY x hxX y hy)]
      simp only [id]; ring
    · simp [hψY y hy]
  have hφx : φ x = ∫ y, ψ y * φ x := by rw [integral_mul_const, hψ1, one_mul]
  have e1 : (∫ y, (ψ y * φ (id y) - ψ y * φ (y / x) - ψ y * φ ((1 - y⁻¹) / (1 - x⁻¹))
      + ψ y * φ ((1 - y) / (1 - x)))) = (∫ y, (ψ y * φ (id y) - ψ y * φ (y / x)
      - ψ y * φ ((1 - y⁻¹) / (1 - x⁻¹)))) + (∫ y, ψ y * φ ((1 - y) / (1 - x))) :=
    integral_add ((i1.sub i2).sub i3) i4
  have e2 : (∫ y, (ψ y * φ (id y) - ψ y * φ (y / x) - ψ y * φ ((1 - y⁻¹) / (1 - x⁻¹))))
      = (∫ y, (ψ y * φ (id y) - ψ y * φ (y / x)))
        - (∫ y, ψ y * φ ((1 - y⁻¹) / (1 - x⁻¹))) := integral_sub (i1.sub i2) i3
  have e3 : (∫ y, (ψ y * φ (id y) - ψ y * φ (y / x)))
      = (∫ y, ψ y * φ (id y)) - (∫ y, ψ y * φ (y / x)) := integral_sub i1 i2
  rw [hφx, integral_congr_ae (Filter.Eventually.of_forall hpt), e1, e2, e3]
  -- change of variables in each term
  have cA : ∫ y, ψ y * φ (y / x) = ∫ t, KA x t * φ t := by
    rw [integral_comp_mul hx0]
    refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
    simp only [KA, mul_div_cancel_left₀ _ hx0]; ring
  have cB : ∫ y, ψ y * φ ((1 - y⁻¹) / (1 - x⁻¹)) = ∫ t, KB x t * φ t := by
    rw [integral_comp_inv_one_sub_mul hcx]
    refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
    simp only [KB, Ψ, inv_inv, sub_sub_cancel, mul_div_cancel_left₀ _ hcx]
    rw [map_div₀, map_pow, map_inv₀]
    ring
  have cC : ∫ y, ψ y * φ ((1 - y) / (1 - x)) = ∫ t, KC x t * φ t := by
    rw [integral_comp_one_sub_mul hcx']
    refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
    simp only [KC, sub_sub_cancel, mul_div_cancel_left₀ _ hcx']; ring
  rw [cA, cB, cC]
  rfl


end QOU.Archimedean.BlochRigidity
