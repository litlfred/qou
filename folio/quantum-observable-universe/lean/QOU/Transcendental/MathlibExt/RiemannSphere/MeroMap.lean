/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import QOU.Transcendental.MathlibExt.CompactSurface.Points
import QOU.Transcendental.MathlibExt.CompactSurface.Values
import QOU.Transcendental.MathlibExt.CompactSurface.Lift
import QOU.Transcendental.MathlibExt.RiemannSphere.IsManifold

/-!
# A meromorphic function is a holomorphic map to the sphere

A meromorphic function `F` on a compact Riemann surface sends a pole to `∞` and any other point to the
value of `F` there. Near a pole it is `1/(1/F)`, so this map to the Riemann sphere is holomorphic
(`mdifferentiable_meroMap`).

Archimedean step: T3 mdifferentiable_meroMap
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.RiemannSphere

open Set Topology Filter CompactSurface
open scoped Manifold

universe u

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- The map to the sphere given by a meromorphic function. -/
noncomputable def meroMap (F : Mero X) (x : X) : Sphere :=
  if ord x F < 0 then infinity else ofPlane (regular F x)

theorem meroMap_pole {F : Mero X} {x : X} (h : ord x F < 0) : meroMap F x = infinity := if_pos h

theorem meroMap_value {F : Mero X} {x : X} (h : 0 ≤ ord x F) :
    meroMap F x = ofPlane (regular F x) := if_neg (not_lt.2 h)

theorem ord_inv {F : Mero X} (hF : F ≠ 0) (x : X) : ord x F⁻¹ = -ord x F := by
  have h1 := ord_mul x hF (inv_ne_zero hF)
  have h2 : ord x (1 : Mero X) = 0 := by
    have := ord_mul x (one_ne_zero (α := Mero X)) one_ne_zero
    rw [mul_one] at this
    omega
  rw [mul_inv_cancel₀ hF, h2] at h1
  omega

/-- Where neither has a pole, the values of `F` and `1/F` are inverse to each other. -/
theorem regular_inv {F : Mero X} (hF : F ≠ 0) {x : X} (h : ord x F = 0) :
    regular F x * regular F⁻¹ x = 1 := by
  have h' : ord x F⁻¹ = 0 := by rw [ord_inv hF, h, neg_zero]
  have h1 := (val_regular h.ge).mul (val_regular h'.ge)
  rw [mul_inv_cancel₀ hF] at h1
  have h2 := Val.const (X := X) x (1 : ℂ)
  rw [map_one] at h2
  exact h1.unique h2

/-- Near a pole the map is the inverse of `1/F`. -/
theorem meroMap_eventually {F : Mero X} {x : X} (h : ord x F < 0) :
    ∀ᶠ y in 𝓝 x, meroMap F y = chartInfinity.symm (regular F⁻¹ y) := by
  have hF : F ≠ 0 := by rintro rfl; rw [ord_zero] at h; exact lt_irrefl _ h
  filter_upwards [eventually_nhdsWithin_iff.1 (eventually_ord_eq_zero hF x)] with y hy
  by_cases hyx : y = x
  · subst hyx
    have h1 : 0 < ord y F⁻¹ := by rw [ord_inv hF]; omega
    have h2 : regular F⁻¹ y = 0 := by
      have h3 := val_regular h1.le
      exact h3.unique (.inr (by rw [map_zero, sub_zero]; omega))
    rw [meroMap_pole h, h2, chartInfinity_symm, inversion_zero]
    rfl
  · have h1 := regular_inv hF (hy hyx)
    have h2 : regular F⁻¹ y ≠ 0 := right_ne_zero_of_mul_eq_one h1
    rw [meroMap_value (hy hyx).ge, chartInfinity_symm, inversion_coe h2,
      ← eq_inv_of_mul_eq_one_left h1]
    rfl

theorem mdifferentiable_meroMap (F : Mero X) : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (meroMap F) := by
  have hz : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) ofPlane := fun w =>
    (mdifferentiableOn_atlas_symm (I := 𝓘(ℂ)) (e := chartZero) (Set.mem_insert _ _)).mdifferentiableAt
      (chartZero.open_target.mem_nhds (mem_univ w))
  have hi : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) chartInfinity.symm := fun w =>
    (mdifferentiableOn_atlas_symm (I := 𝓘(ℂ)) (e := chartInfinity) (Set.mem_insert_of_mem _ rfl)).mdifferentiableAt
      (chartInfinity.open_target.mem_nhds (by rw [chartInfinity_target]; exact mem_univ w))
  intro x
  rcases lt_or_ge (ord x F) 0 with h | h
  · have hF : F ≠ 0 := by rintro rfl; rw [ord_zero] at h; exact lt_irrefl _ h
    have h1 : 0 ≤ ord x F⁻¹ := by rw [ord_inv hF]; omega
    exact ((hi _).comp x (regular_mdifferentiableAt h1)).congr_of_eventuallyEq
      (meroMap_eventually h)
  · refine ((hz _).comp x (regular_mdifferentiableAt h)).congr_of_eventuallyEq ?_
    filter_upwards [eventually_ord_nonneg h] with y hy
    exact meroMap_value hy

end MathlibExt.RiemannSphere
