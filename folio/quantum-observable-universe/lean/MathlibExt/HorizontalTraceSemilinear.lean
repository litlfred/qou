/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.HorizontalTrace

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Semilinear maps out of the horizontal trace

Let `ψ : P →+* R` be a homomorphism of commutative rings. A family of additive maps on the pictures over `P`, with
values in an `R`-module, that is linear through `ψ` and respects sliding across the cut, gives a map on the skein
that is linear through `ψ`.
-/

namespace MathlibExt.HTr

open CategoryTheory MonoidalCategory

universe v u p

variable {P : Type p} [CommRing P] {C : Type u} [Category.{v} C] [Preadditive C] [Linear P C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear P C]
  {R : Type*} [CommRing R] {ψ : P →+* R} {X Y : C} {M : Type*} [AddCommGroup M] [Module R M]

/-- maps out of the skein that are linear through `ψ` -/
noncomputable def descS (F : ∀ W : C, (X ⊗ W ⟶ W ⊗ Y) →+ M) (hF : ∀ W (c : P) f, F W (c • f) = ψ c • F W f)
    (h : ∀ {V W : C} (φ : V ⟶ W) (f : X ⊗ W ⟶ V ⊗ Y), F W (f ≫ φ ▷ Y) = F V (X ◁ φ ≫ f)) :
    Skein P X Y →ₛₗ[ψ] M :=
  letI : Module P M := Module.compHom M ψ
  let G : Skein P X Y →ₗ[P] M := desc (fun W => { F W with map_smul' := hF W }) h
  { toFun := G, map_add' := G.map_add, map_smul' := G.map_smul }

theorem descS_cls (F : ∀ W : C, (X ⊗ W ⟶ W ⊗ Y) →+ M) (hF : ∀ W (c : P) f, F W (c • f) = ψ c • F W f)
    (h : ∀ {V W : C} (φ : V ⟶ W) (f : X ⊗ W ⟶ V ⊗ Y), F W (f ≫ φ ▷ Y) = F V (X ◁ φ ≫ f)) (W : C)
    (f : X ⊗ W ⟶ W ⊗ Y) : descS F hF h (cls P W f) = F W f :=
  letI : Module P M := Module.compHom M ψ
  desc_cls (fun W => { F W with map_smul' := hF W }) h W f

variable (P) in
/-- the class of a picture, as an additive map -/
noncomputable def clsHom (W : C) : (X ⊗ W ⟶ W ⊗ Y) →+ Skein P X Y :=
  AddMonoidHom.mk' (fun f => cls P W f) (cls_add W)

theorem clsHom_apply (W : C) (f : X ⊗ W ⟶ W ⊗ Y) : clsHom P W f = cls P W f := rfl

end MathlibExt.HTr
