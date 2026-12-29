/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.AnnulusTurn

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Change of the coefficient ring for the closed turns

The change of rings respects the braiding of a strand `F` with every object (`bc_beta_FW`), so it respects closing a
strand, and it maps the closed turn with `j` turns to the closed turn with `j` turns (`bcA_ct`).

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §3
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian QOU.SchurWeyl QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow

noncomputable section

universe p r

variable {P : Type p} {R : Type r} [CommRing P] [CommRing R] (ψ : P →+* R)

section
variable {q qi t ti δ : P} (hg : Good q qi t ti δ)

theorem bc_as (A B D : OSCat q qi t δ) : bc ψ (α_ A B D).hom = (α_ (A.bcObj ψ) (B.bcObj ψ) (D.bcObj ψ)).hom :=
  bc_canon ψ (X := (A ⊗ B) ⊗ D) (Y := A ⊗ B ⊗ D) (List.append_assoc A.w B.w D.w)

theorem bc_as' (A B D : OSCat q qi t δ) : bc ψ (α_ A B D).inv = (α_ (A.bcObj ψ) (B.bcObj ψ) (D.bcObj ψ)).inv :=
  bc_canon ψ (X := A ⊗ B ⊗ D) (Y := (A ⊗ B) ⊗ D) (List.append_assoc A.w B.w D.w).symm

theorem bc_beta_FE :
    letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
    bc ψ (β_ (OSCat.F q qi t δ) (OSCat.E q qi t δ)).hom =
      (β_ (OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ)) (OSCat.E (ψ q) (ψ qi) (ψ t) (ψ δ))).hom := by
  letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
  have h1 : (β_ (OSCat.F q qi t δ) (OSCat.E q qi t δ)).hom = OSCat.gen .T := Letters.br_FE hg
  have h2 : (β_ (OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ)) (OSCat.E (ψ q) (ψ qi) (ψ t) (ψ δ))).hom = OSCat.gen .T :=
    Letters.br_FE (hg.map ψ)
  rw [h1, h2]; exact bc_gen ψ .T

theorem bc_beta_FW : ∀ w : Word,
    letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
    bc ψ (β_ (OSCat.F q qi t δ) (⟨w⟩ : OSCat q qi t δ)).hom =
      (β_ (OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ)) (⟨w⟩ : OSCat (ψ q) (ψ qi) (ψ t) (ψ δ))).hom
  | [] => by
    letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
    have h1 := braiding_tensorUnit_right (OSCat.F q qi t δ)
    have h2 := braiding_tensorUnit_right (OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ))
    refine (congrArg (bc ψ) h1).trans (((bc_comp ψ _ _).trans ?_).trans h2.symm)
    exact congrArg₂ (· ≫ ·) (bc_ru ψ) (bc_lu' ψ)
  | b :: w => by
    letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
    have ih := bc_beta_FW w
    have hb : bc ψ (β_ (OSCat.F q qi t δ) (⟨[b]⟩ : OSCat q qi t δ)).hom =
        (β_ (OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ)) (⟨[b]⟩ : OSCat (ψ q) (ψ qi) (ψ t) (ψ δ))).hom := by
      cases b
      · exact bc_beta_F ψ hg
      · exact bc_beta_FE ψ hg
    have h1 := braiding_tensor_right_hom (OSCat.F q qi t δ) (⟨[b]⟩ : OSCat q qi t δ) ⟨w⟩
    have h2 := braiding_tensor_right_hom (OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ)) (⟨[b]⟩ : OSCat (ψ q) (ψ qi) (ψ t) (ψ δ)) ⟨w⟩
    refine (congrArg (bc ψ) h1).trans (Eq.trans ?_ h2.symm)
    rw [bc_comp, bc_comp, bc_comp, bc_comp, bc_whiskerRight, bc_whiskerLeft, hb, ih]
    simp only [associator_hom, associator_inv, bc_canon]; rfl

/-- a strand `F` next to a picture -/
theorem bcS_wr {A B : OSCat q qi t δ} (x : HTr.Skein P A B) :
    letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
    bcS ψ (A ⊗ OSCat.F q qi t δ) (B ⊗ OSCat.F q qi t δ) (HTr.wr (OSCat.F q qi t δ) x) =
      HTr.wr (OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ)) (bcS ψ A B x) := by
  letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
  induction x using HTr.Skein.induction with
  | hadd x y h h' => rw [map_add, map_add, map_add, map_add, h, h']; rfl
  | h W f =>
    rw [wr_cls, bcS_cls, bcS_cls, wr_cls]
    refine congrArg (cls R _) ?_
    unfold bcT wrP
    rw [bc_comp, bc_comp, bc_comp, bc_comp, bc_whiskerRight, bc_whiskerLeft]
    have h := bc_beta_FW ψ hg W.w
    exact congrArg₂ (· ≫ ·) (bc_as ψ _ _ _) (congrArg₂ (· ≫ ·) (congrArg (_ ◁ ·) h)
      (congrArg₂ (· ≫ ·) (bc_as' ψ _ _ _) (congrArg₂ (· ≫ ·) rfl (bc_as ψ _ _ _))))

/-- closing a strand -/
theorem bcS_close (cup : 𝟙_ _ ⟶ OSCat.E q qi t δ ⊗ OSCat.F q qi t δ) (cap : OSCat.E q qi t δ ⊗ OSCat.F q qi t δ ⟶ 𝟙_ _)
    (x : HTr.Skein P (OSCat.E q qi t δ) (OSCat.E q qi t δ))
    {cup' : 𝟙_ _ ⟶ OSCat.E (ψ q) (ψ qi) (ψ t) (ψ δ) ⊗ OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ)}
    {cap' : OSCat.E (ψ q) (ψ qi) (ψ t) (ψ δ) ⊗ OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ) ⟶ 𝟙_ _}
    (h1 : bc ψ cup = cup') (h2 : bc ψ cap = cap') :
    letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
    bcS ψ (𝟙_ _) (𝟙_ _) (HTr.comp (ofHom P cup) (HTr.comp (HTr.wr (OSCat.F q qi t δ) x) (ofHom P cap))) =
      HTr.comp (ofHom R cup') (HTr.comp (HTr.wr (OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ))
        (bcS ψ (OSCat.E q qi t δ) (OSCat.E q qi t δ) x)) (ofHom R cap')) := by
  letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
  subst h1 h2
  rw [bcS_comp, bcS_comp, bcS_ofHom, bcS_ofHom, bcS_wr ψ hg]; rfl

theorem bcS_turn (A : OSCat q qi t δ) : bcS ψ A A (turn P A) = turn R (A.bcObj ψ) :=
  (bcS_cls ψ _ _).trans (congrArg (cls R _) (bc_id ψ (A ⊗ A)))

end

variable {s v : Pˣ} {δ : P} (hδ : ((s : P) - ((s⁻¹ : Pˣ) : P)) * δ = ((v⁻¹ : Pˣ) : P) - v)

/-- the change of rings on the pictures with one strand -/
def bcE : End (⟨OSCat.E _ _ _ _⟩ : HTr P (T s v δ)) →* End (⟨OSCat.E _ _ _ _⟩ : HTr R (T (mapU ψ s) (mapU ψ v) (ψ δ))) where
  toFun x := CategoryTheory.End.of (bcS ψ (OSCat.E _ _ _ _) (OSCat.E _ _ _ _) x.asHom)
  map_one' := CategoryTheory.End.ext (bcS_id ψ)
  map_mul' x y := CategoryTheory.End.ext (bcS_comp ψ y.asHom x.asHom)

theorem bcE_tU : Units.map (bcE ψ) (tU hδ) = tU (map_rel ψ hδ) :=
  Units.ext (CategoryTheory.End.ext (bcS_turn ψ _))

theorem bc_cupE :
    letI := Letters.braided (good hδ); letI := Letters.braided (good (map_rel ψ hδ))
    bc ψ (cupE v (OSCat.E (s : P) ((s⁻¹ : Pˣ) : P) ((v⁻¹ : Pˣ) : P) δ) (OSCat.F _ _ _ _)) =
      cupE (mapU ψ v) (OSCat.E (mapU ψ s : R) (((mapU ψ s)⁻¹ : Rˣ) : R) (((mapU ψ v)⁻¹ : Rˣ) : R) (ψ δ)) (OSCat.F _ _ _ _) := by
  letI := Letters.braided (good hδ); letI := Letters.braided (good (map_rel ψ hδ))
  refine (map_smulₛₗ (bc ψ) _ _).trans (congrArg _ ((bc_comp ψ _ _).trans ?_))
  exact congrArg₂ (· ≫ ·) (bc_gen ψ .C) (bc_beta_FE ψ (good hδ))

theorem bcA_clE (x : End (⟨OSCat.E _ _ _ _⟩ : HTr P (T s v δ))) :
    bcA ψ hδ (clE hδ x) = clE (map_rel ψ hδ) (bcE ψ x) := by
  letI := Letters.braided (good hδ); letI := Letters.braided (good (map_rel ψ hδ))
  exact CategoryTheory.End.ext (bcS_close ψ (good hδ) _ _ x.asHom (bc_cupE ψ hδ) (bc_gen ψ .D))

/-- **The change of rings respects the closed turns.** -/
theorem bcA_ct (j : ℤ) : bcA ψ hδ (ct hδ j) = ct (map_rel ψ hδ) j := by
  rw [ct, bcA_clE, ct, ← bcE_tU ψ hδ, ← map_zpow]; rfl

end

end QOU.OrientedSkein.OS
