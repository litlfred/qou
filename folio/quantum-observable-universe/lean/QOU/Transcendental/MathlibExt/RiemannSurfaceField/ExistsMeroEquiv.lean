/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.MkRep
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunCoeOrdAt
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunOfMapDiv

set_option autoImplicit false

/-!
# Every compact Riemann surface and its function field: `exists_mero_equiv`

Archimedean step: T3 `exists_mero_equiv`
-/

open Filter Topology RiemannSurfaceField RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]

/-- **The two constructions of the field of meromorphic functions agree**, with the orders at the points. -/
theorem exists_mero_equiv : ∃ e : CompactSurface.Mero X ≃ₐ[ℂ] MeroFun X,
    (∀ f : CompactSurface.merFun X, e (CompactSurface.mk f) = MeroFun.ofMap (f : X → ℂ) f.2) ∧
      ∀ p F, MeroFun.ordAt p (e F) = CompactSurface.ord p F := by
  let g : CompactSurface.merFun X →ₐ[ℂ] MeroFun X :=
    { toFun := fun f => MeroFun.ofMap (f : X → ℂ) f.2
      map_one' := rfl
      map_mul' := fun _ _ => rfl
      map_zero' := rfl
      map_add' := fun _ _ => rfl
      commutes' := fun _ => rfl }
  have hg : ∀ {f f' : CompactSurface.merFun X}, CompactSurface.mk f = CompactSurface.mk f' → g f = g f' := fun {f f'} h =>
    (MeroFun.ofMap_eq (hf := f.2) (hg := f'.2)).2 (CompactSurface.mk_eq.1 h)
  have h0 : ∀ F, CompactSurface.mk (CompactSurface.rep F) = F := CompactSurface.mk_rep (X := X)
  let e : CompactSurface.Mero X →ₐ[ℂ] MeroFun X :=
    { toFun := fun F => g (CompactSurface.rep F)
      map_one' := (hg ((h0 _).trans (map_one _).symm)).trans (map_one g)
      map_mul' := fun F G => (hg ((h0 _).trans (by rw [map_mul, h0, h0]))).trans (map_mul g _ _)
      map_zero' := (hg ((h0 _).trans (map_zero _).symm)).trans (map_zero g)
      map_add' := fun F G => (hg ((h0 _).trans (by rw [map_add, h0, h0]))).trans (map_add g _ _)
      commutes' := fun c => (hg ((h0 _).trans (AlgHom.commutes _ c).symm)).trans (g.commutes c) }
  have he : ∀ f, e (CompactSurface.mk f) = MeroFun.ofMap (f : X → ℂ) f.2 := fun f => hg (h0 _)
  refine ⟨AlgEquiv.ofBijective e ⟨(e : CompactSurface.Mero X →+* MeroFun X).injective, fun f => ?_⟩, he, fun p F => ?_⟩
  · obtain ⟨f, hf, rfl⟩ := f.exists_ofMap
    exact ⟨CompactSurface.mk ⟨f, hf⟩, he _⟩
  · obtain ⟨f, rfl⟩ := CompactSurface.mk_surjective F
    rw [CompactSurface.ord_mk]
    refine (congrArg _ (he f)).trans ?_
    exact MeroFun.ordAt_mk p (f : X → ℂ) f.2

end RiemannSurfaceField
