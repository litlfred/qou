import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.AntiCompMul
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Core.BlochRigidityAlgebra

/-!
# `Derivative`, step 11 of 13: `mixed_identity`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Derivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mixed_identity
-/

set_option autoImplicit false

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity


/-- **Proposition D1 (chain rule, mixed derivative).** Differentiating `first_identity` in `x`
and keeping the antilinear part gives the three-term identity in `γ`. -/
theorem mixed_identity {φ : ℂ → ℝ} (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ)
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0)
    {x y : ℂ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1) (hxy : x ≠ y) :
    gamma φ (y / x) * (starRingEnd ℂ) (-y / x ^ 2) * (1 / x)
      - gamma φ (y / x * ((1 - x) / (1 - y))) * (starRingEnd ℂ) (-y / (x ^ 2 * (1 - y)))
          * ((1 - x) / (x * (1 - y) ^ 2))
      + gamma φ ((1 - x) / (1 - y)) * (starRingEnd ℂ) (-1 / (1 - y))
          * ((1 - x) / (1 - y) ^ 2) = 0 := by
  have h1y : 1 - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  have hxy2 : x * (1 - y) ^ 2 ≠ 0 := mul_ne_zero hx0 (pow_ne_zero 2 h1y)
  obtain ⟨a0, a1, b0, b1, c0, c1⟩ := args_ne hx0 hx1 hy0 hy1 hxy
  -- holomorphic derivatives in `x`
  have g1 : HasDerivAt (fun x => y / x) (-y / x ^ 2) x := by
    convert (hasDerivAt_const x y).fun_div (hasDerivAt_id' x) hx0 using 1
    simp
  have g5 : HasDerivAt (fun x => (1 - x) / (1 - y)) (-1 / (1 - y)) x := by
    convert ((hasDerivAt_const x (1 : ℂ)).fun_sub (hasDerivAt_id' x)).div_const (1 - y) using 1
    simp
  have g4 : HasDerivAt (fun x => y / x * ((1 - x) / (1 - y))) (-y / (x ^ 2 * (1 - y))) x := by
    convert g1.fun_mul g5 using 1
    field_simp
    ring
  have k1 : HasDerivAt (fun x : ℂ => 1 / x) _ x := (hasDerivAt_const x (1 : ℂ)).div
    (hasDerivAt_id x) hx0
  have k4 : HasDerivAt (fun x : ℂ => (1 - x) / (x * (1 - y) ^ 2)) _ x :=
    ((hasDerivAt_const x (1 : ℂ)).sub (hasDerivAt_id x)).div
      ((hasDerivAt_id x).mul_const ((1 - y) ^ 2)) hxy2
  have k5 : HasDerivAt (fun x : ℂ => (1 - x) / (1 - y) ^ 2) _ x :=
    ((hasDerivAt_const x (1 : ℂ)).sub (hasDerivAt_id x)).div_const ((1 - y) ^ 2)
  obtain ⟨L1, hL1, e1⟩ := anti_comp_mul (g := fun x => y / x) (differentiableAt_omega hφ a0 a1) g1 k1
  obtain ⟨L4, hL4, e4⟩ := anti_comp_mul (g := fun x => y / x * ((1 - x) / (1 - y)))
    (differentiableAt_omega hφ b0 b1) g4 k4
  obtain ⟨L5, hL5, e5⟩ := anti_comp_mul (g := fun x => (1 - x) / (1 - y))
    (differentiableAt_omega hφ c0 c1) g5 k5
  have hH := (((hasFDerivAt_const (-omega φ y) x).add hL1).sub hL4).add hL5
  -- `first_identity` holds for all `x'` near `x`
  have hev : (fun x' => -omega φ y + omega φ (y / x') * (1 / x')
      - omega φ (y / x' * ((1 - x') / (1 - y))) * ((1 - x') / (x' * (1 - y) ^ 2))
      + omega φ ((1 - x') / (1 - y)) * ((1 - x') / (1 - y) ^ 2)) =ᶠ[nhds x]
      fun _ => (0 : ℂ) := by
    have hV : IsOpen ({0, 1, y}ᶜ : Set ℂ) := (Set.toFinite _).isClosed.isOpen_compl
    filter_upwards [hV.mem_nhds (by simp [hx0, hx1, hxy])] with x' hx'
    simp only [Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at hx'
    obtain ⟨h0, h1, h2⟩ := hx'
    exact first_identity hφ h5 h0 h1 hy0 hy1 h2
  have h0 := hH.unique ((hasFDerivAt_const (0 : ℂ) x).congr_of_eventuallyEq hev)
  have hz : (0 + L1 - L4 + L5) 1 + I * (0 + L1 - L4 + L5) I = 0 := by
    rw [h0]; simp
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.sub_apply,
    zero_add] at hz
  have : (L1 1 + I * L1 I) - (L4 1 + I * L4 I) + (L5 1 + I * L5 I) = 0 := by
    linear_combination hz
  rw [e1, e4, e5] at this
  simp only [gamma]
  linear_combination this / 2


end QOU.Archimedean.BlochRigidity
