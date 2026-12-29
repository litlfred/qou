/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Universal
import BraidKnotOctonion.Model.GLnDatum

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Models over a ring extension

Let `ψ : R →+* B`. Modules over `B` are an `R`-linear monoidal category through `ψ`, and the vector
representation of quantum `gl_m` over `B` with parameter `q` is a skein datum over `R` for all parameters of
`R` with the matching images (`datumR`). So every closed diagram in the plane has a value in `B`, and `value` is
a homomorphism of rings that is linear through `ψ`.

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Theorem 1.1
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory QOU.OrientedSkein.GLn

universe r u

noncomputable section

variable {R : Type r} [CommRing R] {B : Type u} [CommRing B] (ψ : R →+* B)

/-- modules over `B` as an `R`-linear category -/
@[reducible] def linR : Linear R (ModuleCat.{u} B) where
  homModule _ _ := Module.compHom _ ψ
  smul_comp X Y Z a f g := Linear.smul_comp (R := B) X Y Z (ψ a) f g
  comp_smul X Y Z f a g := Linear.comp_smul (R := B) X Y Z f (ψ a) g

theorem smulR {X Y : ModuleCat.{u} B} (a : R) (f : X ⟶ Y) :
    letI := linR ψ; a • f = ψ a • f := rfl

theorem monR : letI := linR ψ; MonoidalLinear R (ModuleCat.{u} B) :=
  letI := linR ψ
  { whiskerLeft_smul := fun X _ _ a f => MonoidalLinear.whiskerLeft_smul (R := B) X (ψ a) f
    smul_whiskerRight := fun a _ _ f X => MonoidalLinear.smul_whiskerRight (R := B) (ψ a) f X }

/-- the vector representation as a skein datum over `R` -/
def datumR {q qi t δ : R} {m : ℕ} {Q Qi : B} (hQ : Q * Qi = 1) (h0 : ψ (q * qi) = 1) (h1 : ψ q - ψ qi = Q - Qi)
    (h2 : ψ t = Q ^ m) (h3 : ψ δ = ∑ i, wt m Q Qi i) :
    letI := linR ψ; letI := monR ψ
    OrientedSkeinDatum q qi t δ (X B m) (X B m) :=
  letI := linR ψ
  letI := monR ψ
  let D := datum (n := m) Q Qi hQ
  { cross :=
      { S := D.cross.S
        quad := by
          have := D.cross.quad
          unfold IsHeckeQuad at this ⊢
          rw [this, smulR ψ (q - qi), smulR ψ (q * qi), map_sub, h1, h0, hQ]
        braid := D.cross.braid }
    T := D.T
    T_sideways := D.T_sideways
    sideways_T := D.sideways_T
    dim := by rw [smulR, smulR, h2, h3]; exact D.dim }

/-- the endomorphisms of the unit module -/
theorem unit_comp (f g : 𝟙_ (ModuleCat.{u} B) ⟶ 𝟙_ (ModuleCat.{u} B)) :
    (f ≫ g).hom (1 : B) = f.hom (1 : B) * g.hom (1 : B) := by
  have := g.hom.map_smul (f.hom (1 : B)) (1 : B)
  rw [smul_eq_mul, mul_one] at this
  exact this

/-- **The value of a closed diagram** in the vector representation -/
def value {q qi t δ : R} {m : ℕ} {Q Qi : B} (hQ : Q * Qi = 1) (h0 : ψ (q * qi) = 1)
    (h1 : ψ q - ψ qi = Q - Qi) (h2 : ψ t = Q ^ m) (h3 : ψ δ = ∑ i, wt m Q Qi i) :
    End (𝟙_ (OSCat q qi t δ)) →+* B :=
  letI := linR ψ
  letI := monR ψ
  let G := lift (datumR ψ hQ h0 h1 h2 h3)
  { toFun := fun f => (show 𝟙_ (ModuleCat.{u} B) ⟶ 𝟙_ (ModuleCat.{u} B) from G.map f.asHom).hom (1 : B)
    map_one' := by
      change ModuleCat.Hom.hom (G.map (𝟙 (𝟙_ (OSCat q qi t δ)))) (1 : B) = (1 : B)
      rw [CategoryTheory.Functor.map_id]; rfl
    map_mul' := fun f g => by
      change ModuleCat.Hom.hom (G.map (g.asHom ≫ f.asHom)) (1 : B) = _
      rw [Functor.map_comp, mul_comm]; exact unit_comp _ _
    map_zero' := by
      change ModuleCat.Hom.hom (G.map (0 : 𝟙_ (OSCat q qi t δ) ⟶ 𝟙_ (OSCat q qi t δ))) (1 : B) = 0
      rw [CategoryTheory.Functor.map_zero]; rfl
    map_add' := fun f g => by
      change ModuleCat.Hom.hom (G.map (f.asHom + g.asHom)) (1 : B) = _
      rw [Functor.map_add]; rfl }

theorem value_smul {q qi t δ : R} {m : ℕ} {Q Qi : B} (hQ : Q * Qi = 1) (h0 : ψ (q * qi) = 1)
    (h1 : ψ q - ψ qi = Q - Qi) (h2 : ψ t = Q ^ m) (h3 : ψ δ = ∑ i, wt m Q Qi i) (a : R)
    (f : End (𝟙_ (OSCat q qi t δ))) :
    value ψ hQ h0 h1 h2 h3 (a • f) = ψ a * value ψ hQ h0 h1 h2 h3 f := by
  letI := linR ψ
  letI := monR ψ
  change ModuleCat.Hom.hom ((lift (datumR ψ hQ h0 h1 h2 h3)).map (a • f.asHom)) (1 : B) = _
  rw [Functor.map_smul]; rfl

end

end QOU.OrientedSkein.OS
