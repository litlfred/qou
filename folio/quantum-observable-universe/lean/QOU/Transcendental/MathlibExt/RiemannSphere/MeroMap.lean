/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import QOU.Transcendental.MathlibExt.RiemannSphere.MeroMapEventually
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

theorem mdifferentiable_meroMap (F : Mero X) : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (meroMap F) := by
  have hz : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) ofPlane := fun w =>
    (mdifferentiableOn_atlas_symm (I := 𝓘(ℂ)) (e := chartZero) (Set.mem_insert _ _)).mdifferentiableAt
      (chartZero.open_target.mem_nhds (mem_univ w))
  have hi : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) chartInfinity.symm := fun w =>
    (mdifferentiableOn_atlas_symm (I := 𝓘(ℂ)) (e := chartInfinity) (Set.mem_insert_of_mem _ rfl)).mdifferentiableAt
      (chartInfinity.open_target.mem_nhds (by rw [charts.2.2.2]; exact mem_univ w))
  intro x
  rcases lt_or_ge (ord x F) 0 with h | h
  · have hF : F ≠ 0 := by rintro rfl; rw [ord_zero] at h; exact lt_irrefl _ h
    have h1 : 0 ≤ ord x F⁻¹ := by rw [ord_inv hF]; omega
    exact ((hi _).comp x (regular_mdifferentiableAt h1)).congr_of_eventuallyEq
      (meroMap_eventually h)
  · refine ((hz _).comp x (regular_mdifferentiableAt h)).congr_of_eventuallyEq ?_
    filter_upwards [eventually_ord_nonneg h] with y hy
    exact (meroMap_eq _ _).2 hy

end MathlibExt.RiemannSphere
