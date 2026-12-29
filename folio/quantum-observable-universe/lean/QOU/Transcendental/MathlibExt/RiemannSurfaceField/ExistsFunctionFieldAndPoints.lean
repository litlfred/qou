/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.Places
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.ExistsMeroEquiv

set_option autoImplicit false

/-!
# Every compact Riemann surface and its function field: `exists_functionField_and_points`

Archimedean step: T3 `exists_functionField_and_points`
-/

open Filter Topology RiemannSurfaceField RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X] [CompactSpace X] [ConnectedSpace X]

/-- **The meromorphic functions on every compact Riemann surface** are a finite separable extension of `ℂ(x)`, and the points of the
surface are the points of this field. -/
theorem exists_functionField_and_points : ∃ (_ : Algebra ℂ[X] (MeroFun X)) (_ : Algebra (RatFunc ℂ) (MeroFun X))
    (_ : IsScalarTower ℂ[X] (RatFunc ℂ) (MeroFun X)) (_ : IsScalarTower ℂ ℂ[X] (MeroFun X))
    (_ : IsScalarTower ℂ (RatFunc ℂ) (MeroFun X)) (_ : FiniteDimensional (RatFunc ℂ) (MeroFun X))
    (_ : Algebra.IsSeparable (RatFunc ℂ) (MeroFun X)), ∃ pt : X ≃ curvePoints ℂ (MeroFun X), ∀ p, (pt p).1 = MeroFun.ordAt p := by
  obtain ⟨e, -, he⟩ := exists_mero_equiv X
  obtain ⟨a1, a2, a3, a4, a5, a6, a7⟩ := CompactSurface.exists_functionField X
  letI b1 : Algebra ℂ[X] (MeroFun X) := ((e : CompactSurface.Mero X →+* MeroFun X).comp (algebraMap ℂ[X] (CompactSurface.Mero X))).toAlgebra
  letI b2 : Algebra (RatFunc ℂ) (MeroFun X) :=
    ((e : CompactSurface.Mero X →+* MeroFun X).comp (algebraMap (RatFunc ℂ) (CompactSurface.Mero X))).toAlgebra
  haveI b3 : IsScalarTower ℂ[X] (RatFunc ℂ) (MeroFun X) := IsScalarTower.of_algebraMap_eq fun x =>
    congrArg e (IsScalarTower.algebraMap_apply ℂ[X] (RatFunc ℂ) (CompactSurface.Mero X) x)
  haveI b4 : IsScalarTower ℂ ℂ[X] (MeroFun X) := IsScalarTower.of_algebraMap_eq fun x =>
    (e.commutes x).symm.trans (congrArg e (IsScalarTower.algebraMap_apply ℂ ℂ[X] (CompactSurface.Mero X) x))
  haveI b5 : IsScalarTower ℂ (RatFunc ℂ) (MeroFun X) := IsScalarTower.of_algebraMap_eq fun x =>
    (e.commutes x).symm.trans (congrArg e (IsScalarTower.algebraMap_apply ℂ (RatFunc ℂ) (CompactSurface.Mero X) x))
  let e' : CompactSurface.Mero X ≃ₐ[RatFunc ℂ] MeroFun X := { e with commutes' := fun _ => rfl }
  haveI b6 : FiniteDimensional (RatFunc ℂ) (MeroFun X) := Module.Finite.equiv e'.toLinearEquiv
  refine ⟨b1, b2, b3, b4, b5, b6, Algebra.IsSeparable.of_algHom (RatFunc ℂ) (CompactSurface.Mero X) (e'.symm : MeroFun X →ₐ[RatFunc ℂ] CompactSurface.Mero X), ?_⟩
  have h1 : ∀ p, (fun f => CompactSurface.ord p (e.symm f)) = MeroFun.ordAt p := fun p => funext fun f => by
    rw [← he, e.apply_symm_apply]
  have h2 : ∀ p, MeroFun.ordAt p ∈ curvePoints ℂ (MeroFun X) := fun p => h1 p ▸ comp_mem_curvePoints (CompactSurface.ord_mem p) e.symm
  refine ⟨Equiv.ofBijective (fun p => ⟨MeroFun.ordAt p, h2 p⟩) ⟨fun p q h => ?_, fun ν => ?_⟩, fun _ => rfl⟩
  · refine CompactSurface.ord_injective (funext fun f => ?_)
    rw [← he, ← he]
    exact congrFun (congrArg Subtype.val h) (e f)
  · obtain ⟨p, hp⟩ := CompactSurface.mem_curvePoints_iff_ord.1 (comp_mem_curvePoints ν.2 e)
    refine ⟨p, Subtype.ext (funext fun f => ?_)⟩
    have := congrFun hp (e.symm f)
    beta_reduce at this
    rw [e.apply_symm_apply, ← he, e.apply_symm_apply] at this
    exact this.symm

end RiemannSurfaceField
