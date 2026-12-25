import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.DifferentiableAtOfU
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Core.BlochRigidityAlgebra

/-!
# `Derivative`, step 5 of 13: `first_identity`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Derivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 first_identity
-/

set_option autoImplicit false

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity


/-- **Proposition D1a (chain rule, first derivative in `y`).** -/
theorem first_identity {φ : ℂ → ℝ} (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ)
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0)
    {x y : ℂ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1) (hxy : x ≠ y) :
    -omega φ y + omega φ (y / x) * (1 / x)
      - omega φ (y / x * ((1 - x) / (1 - y))) * ((1 - x) / (x * (1 - y) ^ 2))
      + omega φ ((1 - x) / (1 - y)) * ((1 - x) / (1 - y) ^ 2) = 0 := by
  have h1y : 1 - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  obtain ⟨a0, a1, b0, b1, c0, c1⟩ := args_ne hx0 hx1 hy0 hy1 hxy
  -- holomorphic derivatives in `y`
  have d1 : HasDerivAt (fun y => y / x) (1 / x) y := (hasDerivAt_id y).div_const x
  have d5 : HasDerivAt (fun y => (1 - x) / (1 - y)) ((1 - x) / (1 - y) ^ 2) y := by
    have := (hasDerivAt_const y (1 - x)).div ((hasDerivAt_const y (1 : ℂ)).sub (hasDerivAt_id y))
      h1y
    convert this using 1
    · rfl
    simp
  have d4 : HasDerivAt (fun y => y / x * ((1 - x) / (1 - y)))
      ((1 - x) / (x * (1 - y) ^ 2)) y := by
    convert d1.mul d5 using 1
    field_simp
    ring
  -- the five-term function of `y` vanishes near `y`
  set G : ℂ → ℝ := fun y' => φ x - φ y' + φ (y' / x) - φ (y' / x * ((1 - x) / (1 - y')))
    + φ ((1 - x) / (1 - y')) with hG
  have hev : G =ᶠ[nhds y] fun _ => (0 : ℝ) := by
    have hV : IsOpen ({0, 1, x}ᶜ : Set ℂ) := (Set.toFinite _).isClosed.isOpen_compl
    filter_upwards [hV.mem_nhds (by simp [hy0, hy1, Ne.symm hxy])] with y' hy'
    simp only [Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at hy'
    obtain ⟨h0, h1, h2⟩ := hy'
    have := h5 x y' hx0 hx1 h0 h1 (Ne.symm h2)
    rw [flip_eq hx0 h0 h1] at this
    simpa [hG] using this
  have hL := (((((hasFDerivAt_const (φ x) y).sub
      (differentiableAt_of_U hφ hy0 hy1).hasFDerivAt).add
      (hasFDerivAt_comp_holo (differentiableAt_of_U hφ a0 a1) d1)).sub
      (hasFDerivAt_comp_holo (differentiableAt_of_U hφ b0 b1) d4)).add
      (hasFDerivAt_comp_holo (differentiableAt_of_U hφ c0 c1) d5))
  have h0 := hL.unique ((hasFDerivAt_const (0 : ℝ) y).congr_of_eventuallyEq hev)
  set E := -omega φ y + omega φ (y / x) * (1 / x)
      - omega φ (y / x * ((1 - x) / (1 - y))) * ((1 - x) / (x * (1 - y) ^ 2))
      + omega φ ((1 - x) / (1 - y)) * ((1 - x) / (1 - y) ^ 2) with hE
  have key : ∀ v : ℂ, (E * v).re = 0 := by
    intro v
    have := congrArg (fun L => L v) h0
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.sub_apply,
      ContinuousLinearMap.comp_apply, ContinuousLinearMap.coe_restrictScalars',
      ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.one_apply, smul_eq_mul,
      ContinuousLinearMap.zero_apply, fderiv_eq_re] at this
    rw [← this, hE]
    simp only [add_mul, sub_mul, neg_mul, add_re, sub_re, neg_re]
    ring_nf
  apply Complex.ext
  · simpa using key 1
  · simpa using key I

/-- The second-derivative coefficient: `dω_z(w) = α w + γ_φ(z) w̄`. -/
noncomputable def gamma (φ : ℂ → ℝ) (z : ℂ) : ℂ :=
  (fderiv ℝ (omega φ) z 1 + I * fderiv ℝ (omega φ) z I) / 2


end QOU.Archimedean.BlochRigidity
