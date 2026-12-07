import QOU.Core.Basic
import QOU.Core.Glossary
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Functor.Basic
import Mathlib.CategoryTheory.NatTrans
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Basic
import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic


/-!
# QOU.CatHodgeInvolution

Extracted from folio/quantum-observable-universe/lean/ for content-block co-location.
Source: folio/quantum-observable-universe/lean/QOU/CatHodgeInvolution.lean (monolithic).
That file no longer exists — the library was split, and `CatHodgeInvolution` now lives at
  folio/quantum-observable-universe/lean/QOU/QuantumObservableUniverse/Structures.lean
-/

set_option autoImplicit false

open scoped Topology Manifold CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

/-- An **involutive endomorphism** in a category, modeling the Hodge star
    operator `⋆`.  When `⋆² = id`, the eigenvalue decomposition
    `V = V⁺ ⊕ V⁻` (self-dual ⊕ anti-self-dual) follows from the spectral
    theory of involutions.  This is the most general setting: works over any
    field, in any category with an identity. -/
structure CatHodgeInvolution {C : Type u} [CategoryTheory.Category.{v} C]
    (X : C) where
  /-- The Hodge star operator `⋆ : X ⟶ X`. -/
  star : X ⟶ X
  /-- Involutivity: `⋆ ≫ ⋆ = id_X`. -/
  star_sq : star ≫ star = 𝟙 X

/-- A morphism `f : Y ⟶ X` is **self-dual** w.r.t. a categorical Hodge
    involution if `f ≫ ⋆ = f`, i.e. `f` lands in the `+1`-eigenspace. -/
def CatHodgeInvolution.IsSelfDual {C : Type u} [CategoryTheory.Category.{v} C]
    {X : C} (h : CatHodgeInvolution X) {Y : C} (f : Y ⟶ X) : Prop :=
  f ≫ h.star = f

/-- An **involution on a type** (concrete version for the ℂ realisation).
    Models the Hodge star acting pointwise on sections of a bundle. -/
structure HodgeInvolution (V : Type*) where
  /-- The Hodge star `⋆ : V → V`. -/
  star : V → V
  /-- Involutivity: `⋆(⋆(v)) = v` for all `v`. -/
  star_sq : ∀ v, star (star v) = v

/-- An element `v : V` is **self-dual** if `⋆(v) = v`. -/
def HodgeInvolution.IsSelfDual {V : Type*} (h : HodgeInvolution V)
    (v : V) : Prop :=
  h.star v = v

/-- An element `v : V` is **anti-self-dual** if `⋆(v) = -v`. -/
def HodgeInvolution.IsAntiSelfDual {V : Type*} [Neg V]
    (h : HodgeInvolution V) (v : V) : Prop :=
  h.star v = -v

/-- Constructive primal-dual swap Hodge involution `(u, v) ↦ (v, u)` on `E ⊕ E → R`
for any edge set `E` and type `R`. -/
def swapHodgeInvolution (E R : Type*) : HodgeInvolution ((E ⊕ E) → R) where
  star ω := Sum.elim (fun e => ω (Sum.inr e)) (fun e => ω (Sum.inl e))
  star_sq ω := by funext x; cases x <;> rfl

/-- Constructive identity categorical Hodge involution in any category `C` (complemented by
the non-trivial cellular `ℚ[i]` `ModuleCat` involution `cellularCatHodgeInvolution` in
`QOU.BringsSurface.ConstructiveRRAndCellularHodgeBridge`). -/
def idCatHodgeInvolution {C : Type u} [CategoryTheory.Category.{v} C] (X : C) :
    CatHodgeInvolution X where
  star := 𝟙 X
  star_sq := CategoryTheory.Category.id_comp (𝟙 X)

end QOU
