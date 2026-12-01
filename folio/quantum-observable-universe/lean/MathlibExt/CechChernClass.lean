/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.PresheafCentralExtensionObstruction
import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Topology.Sets.Opens
import Mathlib.CategoryTheory.Category.Preorder
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# Presheaf Central-Extension Naturality & Continuous-Section Group Presheaves

Generic site-level naturality (`obstruction_map`) and multiplicativity (`obstruction_mul`) of the
Yekutieli 2-cocycle obstruction (`qou-bvxd`, `qou-533l`), together with the continuous-map group
presheaf `contPresheaf X G` and discrete-source pushforward `postcompDiscrete` (`0` transcendental
imports). The `U(1)` exponential (`2π`, `Circle.exp`) and Kummer (`μₙ`) specializations live in
`QOU/Transcendental/MathlibExt/CechChernClassReal.lean`.

-- Ref: [manuscript] lifting-and-descent, thm:qu-to-qou items 2-3
TODO upstream: `Mathlib.Topology.Sheaves.Presheaf` — presheaf of continuous maps into a topological group.
-/

set_option autoImplicit false

universe w' w v u

open CategoryTheory Opposite TopologicalSpace

namespace QOU.CentralExtension

/-- Commutative-group rearrangement `(xx')(yy')(zz')⁻¹ = (xyz⁻¹)(x'y'z'⁻¹)`. -/
theorem core_mul_defect {E : Type*} [CommGroup E] (x x' y y' z z' : E) :
    x * x' * (y * y') * (z * z')⁻¹ = x * y * z⁻¹ * (x' * y' * z'⁻¹) := by
  simp only [mul_inv]; ac_rfl

variable {C : Type u} [Category.{v} C] {I : Type w'} {U : I → C}

/-- Push a 1-cochain forward along a morphism of presheaves of groups. -/
def mapOneCochain {F F' : Cᵒᵖ ⥤ GrpCat.{w}} (φ : F ⟶ F')
    (ξ : PresheafOfGroups.OneCochain F U) : PresheafOfGroups.OneCochain F' U where
  ev i j _ a b := φ.app _ (ξ.ev i j a b)
  ev_precomp i j T T' f a b := by
    rw [← NatTrans.naturality_apply, PresheafOfGroups.OneCochain.ev_precomp]

/-- Product of two 1-cocycles with values in a presheaf of commutative groups. -/
def mulOneCocycle {F : Cᵒᵖ ⥤ GrpCat.{w}} (hF : ∀ T (x y : F.obj T), x * y = y * x)
    (γ γ' : PresheafOfGroups.OneCocycle F U) : PresheafOfGroups.OneCocycle F U where
  toOneCochain := γ.toOneCochain * γ'.toOneCochain
  ev_trans i j k T a b c := by
    simp only [PresheafOfGroups.OneCochain.mul_ev]
    rw [← γ.ev_trans i j k a b c, ← γ'.ev_trans i j k a b c]
    letI : CommGroup (F.obj (op T)) := { (inferInstance : Group (F.obj (op T))) with
      mul_comm := hF _ }
    exact mul_mul_mul_comm _ _ _ _

namespace PresheafCentralExtension

variable {𝒜 𝓔 𝒢 : Cᵒᵖ ⥤ GrpCat.{w}} (X : PresheafCentralExtension 𝒜 𝓔 𝒢)
  (γ : PresheafOfGroups.OneCocycle 𝒢 U) (ξ : PresheafOfGroups.OneCochain 𝓔 U)
  (hξ : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
    X.π.app (op T) (ξ.ev i j a b) = γ.ev i j a b)

/-- Inclusion of the obstruction 2-cochain equals the local lift coboundary defect. -/
theorem ι_obstruction (i j k : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k) :
    X.ι.app (op T) ((X.obstruction γ ξ hξ).ev i j k a b c) =
      ξ.ev i j a b * ξ.ev j k b c * (ξ.ev i k a c)⁻¹ :=
  (X.defect_mem γ ξ hξ i j k a b c).choose_spec

/-- **Naturality in the extension.** -/
theorem obstruction_map {𝒜' 𝓔' 𝒢' : Cᵒᵖ ⥤ GrpCat.{w}}
    (X' : PresheafCentralExtension 𝒜' 𝓔' 𝒢') (α : 𝒜 ⟶ 𝒜') (ε : 𝓔 ⟶ 𝓔')
    (hαε : ∀ (T : Cᵒᵖ) (a : 𝒜.obj T), X'.ι.app T (α.app T a) = ε.app T (X.ι.app T a))
    (γ' : PresheafOfGroups.OneCocycle 𝒢' U)
    (hξ' : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      X'.π.app (op T) ((mapOneCochain ε ξ).ev i j a b) = γ'.ev i j a b)
    (i j k : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k) :
    (X'.obstruction γ' (mapOneCochain ε ξ) hξ').ev i j k a b c =
      α.app _ ((X.obstruction γ ξ hξ).ev i j k a b c) := by
  apply X'.injective
  rw [hαε, ι_obstruction, ι_obstruction]
  simp only [mapOneCochain, map_mul, map_inv]

/-- **Multiplicativity.** -/
theorem obstruction_mul (hE : ∀ T (x y : 𝓔.obj T), x * y = y * x)
    (hG : ∀ T (x y : 𝒢.obj T), x * y = y * x)
    (γ' : PresheafOfGroups.OneCocycle 𝒢 U) (ξ' : PresheafOfGroups.OneCochain 𝓔 U)
    (hξ' : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      X.π.app (op T) (ξ'.ev i j a b) = γ'.ev i j a b)
    (i j k : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k) :
    (X.obstruction (mulOneCocycle hG γ γ') (ξ * ξ')
        (fun i j T a b => by
          simp only [PresheafOfGroups.OneCochain.mul_ev, map_mul, hξ, hξ']; rfl)).ev
        i j k a b c =
      (X.obstruction γ ξ hξ).ev i j k a b c * (X.obstruction γ' ξ' hξ').ev i j k a b c := by
  apply X.injective
  rw [map_mul, ι_obstruction, ι_obstruction, ι_obstruction]
  simp only [PresheafOfGroups.OneCochain.mul_ev]
  letI : CommGroup (𝓔.obj (op T)) := { (inferInstance : Group (𝓔.obj (op T))) with
    mul_comm := hE _ }
  exact core_mul_defect _ _ _ _ _ _

end PresheafCentralExtension

namespace Cech

variable (X : Type w) [TopologicalSpace X]

/-- The presheaf of groups `V ↦ C(V, G)` on the opens of `X`. -/
def contPresheaf (G : Type w) [TopologicalSpace G] [Group G] [IsTopologicalGroup G] :
    (Opens X)ᵒᵖ ⥤ GrpCat.{w} where
  obj V := GrpCat.of C(V.unop, G)
  map {V W} f := GrpCat.ofHom (ContinuousMap.compMonoidHom'
    ⟨Set.inclusion (leOfHom f.unop), continuous_inclusion _⟩)
  map_id _ := by ext; rfl
  map_comp _ _ := by ext; rfl

/-- Postcomposition with any group homomorphism out of a discrete group `G`, as a morphism of
presheaves `contPresheaf X G ⟶ contPresheaf X H`. -/
def postcompDiscrete {G H : Type w} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [DiscreteTopology G] [TopologicalSpace H] [Group H] [IsTopologicalGroup H] (φ : G →* H) :
    contPresheaf X G ⟶ contPresheaf X H where
  app V := GrpCat.ofHom (φ.compLeftContinuous (α := V.unop) continuous_of_discreteTopology)
  naturality _ _ _ := by ext; rfl

variable {X}

/-- A section of `contPresheaf X G` over `V`, viewed as a continuous map. -/
abbrev sec {G : Type w} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    {V : (Opens X)ᵒᵖ} (f : (contPresheaf X G).obj V) : C(V.unop, G) := f

/-- Pointwise evaluation of `postcompDiscrete`. -/
theorem postcompDiscrete_apply {G H : Type w} [TopologicalSpace G] [Group G]
    [IsTopologicalGroup G] [DiscreteTopology G] [TopologicalSpace H] [Group H]
    [IsTopologicalGroup H] (φ : G →* H) (V : (Opens X)ᵒᵖ)
    (f : (contPresheaf X G).obj V) (x : V.unop) :
    sec ((postcompDiscrete X φ).app V f) x = φ (sec f x) := rfl

/-- Commutativity of sections when `G` is commutative. -/
theorem contPresheaf_comm {G : Type w} [TopologicalSpace G] [CommGroup G]
    [IsTopologicalGroup G] (V : (Opens X)ᵒᵖ) (f g : (contPresheaf X G).obj V) :
    f * g = g * f :=
  ContinuousMap.ext fun x => mul_comm (sec f x) (sec g x)

end Cech

end QOU.CentralExtension
