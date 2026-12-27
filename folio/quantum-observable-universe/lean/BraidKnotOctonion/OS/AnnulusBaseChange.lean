/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.HorizontalTraceSemilinear
import BraidKnotOctonion.OS.BaseChange
import BraidKnotOctonion.OS.HadjiMorton

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Change of the coefficient ring for the Homfly skein of the annulus

For a homomorphism `ψ : P →+* R` of commutative rings, `bcS ψ` maps pictures in the annulus over `P` to pictures
over `R`. It respects composition, and every map from the skein over `P` to an `R`-module that is linear through `ψ`
factors through it (`facS`, `facS_bcS`). So a basis over `P` gives a basis over `R`.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §1
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory _root_.MathlibExt _root_.MathlibExt.HTr QOU.SchurWeyl
  QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow

noncomputable section
universe p r
variable {P : Type p} {R : Type r} [CommRing P] [CommRing R] (ψ : P →+* R) {q qi t δ : P}

/-- change of rings for a cut picture -/
def bcT {A B V W : OSCat q qi t δ} (f : A ⊗ V ⟶ W ⊗ B) :
    A.bcObj ψ ⊗ V.bcObj ψ ⟶ W.bcObj ψ ⊗ B.bcObj ψ := bc ψ f

variable {A B D V W : OSCat q qi t δ}

theorem bcT_add (f g : A ⊗ V ⟶ W ⊗ B) : bcT ψ (f + g) = bcT ψ f + bcT ψ g := map_add (bc ψ) f g

theorem bcT_smul (c : P) (f : A ⊗ V ⟶ W ⊗ B) : bcT ψ (c • f) = ψ c • bcT ψ f := map_smulₛₗ (bc ψ) c f

theorem bcT_right {U : OSCat q qi t δ} (f : A ⊗ W ⟶ V ⊗ B) (φ : V ⟶ U) :
    bcT ψ (f ≫ φ ▷ B) = bcT ψ f ≫ bc ψ φ ▷ B.bcObj ψ :=
  (bc_comp ψ _ _).trans (congrArg (bc ψ f ≫ ·) (bc_whiskerRight ψ φ B))

theorem bcT_left {U : OSCat q qi t δ} (f : A ⊗ W ⟶ V ⊗ B) (φ : U ⟶ W) :
    bcT ψ (A ◁ φ ≫ f) = A.bcObj ψ ◁ bc ψ φ ≫ bcT ψ f :=
  (bc_comp ψ _ _).trans (congrArg (· ≫ bc ψ f) (bc_whiskerLeft ψ A φ))

variable (A B) in
/-- the class of the image of a cut picture -/
def picS (W : OSCat q qi t δ) : (A ⊗ W ⟶ W ⊗ B) →+ HTr.Skein R (A.bcObj ψ) (B.bcObj ψ) :=
  AddMonoidHom.mk' (fun f => cls R (W.bcObj ψ) (bcT ψ f))
    (fun f g => (congrArg _ (bcT_add ψ f g)).trans (cls_add _ _ _))

theorem picS_apply (W : OSCat q qi t δ) (f : A ⊗ W ⟶ W ⊗ B) : picS ψ A B W f = cls R (W.bcObj ψ) (bcT ψ f) := rfl

theorem picS_smul (W : OSCat q qi t δ) (c : P) (f : A ⊗ W ⟶ W ⊗ B) : picS ψ A B W (c • f) = ψ c • picS ψ A B W f :=
    (congrArg (cls R _) (bcT_smul ψ c f)).trans (cls_smul _ _ _)

theorem picS_slide {V W : OSCat q qi t δ} (φ : V ⟶ W) (f : A ⊗ W ⟶ V ⊗ B) :
   picS ψ A B W (f ≫ φ ▷ B) = picS ψ A B V (A ◁ φ ≫ f) :=
 (congrArg (cls R _) (bcT_right ψ f φ)).trans ((slide _ _).trans (congrArg (cls R _) (bcT_left ψ f φ)).symm)


variable (A B) in
/-- **Change of rings** for pictures in the annulus -/
def bcS : HTr.Skein P A B →ₛₗ[ψ] HTr.Skein R (A.bcObj ψ) (B.bcObj ψ) :=
  descS (picS ψ A B) (picS_smul ψ) (picS_slide ψ)

theorem bcS_cls (W : OSCat q qi t δ) (f : A ⊗ W ⟶ W ⊗ B) :
    bcS ψ A B (cls P W f) = cls R (W.bcObj ψ) (bcT ψ f) := descS_cls _ _ _ _ _

theorem bcT_stack {V W : OSCat q qi t δ} (f : A ⊗ W ⟶ W ⊗ B) (g : B ⊗ V ⟶ V ⊗ D) :
    bcT ψ (stack f g) = stack (bcT ψ f) (bcT ψ g) := by
  unfold bcT stack
  simp only [bc_comp, bc_whiskerRight, bc_whiskerLeft]
  simp only [associator_hom, associator_inv, bc_canon]
  rfl

theorem bcS_comp (x : HTr.Skein P A B) (y : HTr.Skein P B D) :
    bcS ψ A D (HTr.comp x y) = HTr.comp (bcS ψ A B x) (bcS ψ B D y) := by
  induction x using HTr.Skein.induction with
  | hadd f f' h h' => rw [map_add, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, map_add, h, h']
  | h W f =>
  induction y using HTr.Skein.induction with
  | hadd g g' h h' => rw [map_add, map_add, map_add, map_add, h, h']
  | h V g =>
  rw [comp_cls, bcS_cls, bcS_cls, bcS_cls, comp_cls, bcT_stack]
  rfl

theorem bc_lu : bc ψ (λ_ A).hom = (λ_ (A.bcObj ψ)).hom := bc_canon ψ (X := 𝟙_ _ ⊗ A) (Y := A) rfl
theorem bc_lu' : bc ψ (λ_ A).inv = (λ_ (A.bcObj ψ)).inv := bc_canon ψ (X := A) (Y := 𝟙_ _ ⊗ A) rfl
theorem bc_ru : bc ψ (ρ_ A).hom = (ρ_ (A.bcObj ψ)).hom :=
  bc_canon ψ (X := A ⊗ 𝟙_ _) (Y := A) (List.append_nil A.w)
theorem bc_ru' : bc ψ (ρ_ A).inv = (ρ_ (A.bcObj ψ)).inv :=
  bc_canon ψ (X := A) (Y := A ⊗ 𝟙_ _) (List.append_nil A.w).symm

theorem bcS_ofHom (f : A ⟶ B) : bcS ψ A B (ofHom P f) = ofHom R (bc ψ f) := by
  refine (bcS_cls ψ _ _).trans (congrArg (cls R _) ?_)
  unfold bcT
  rw [bc_comp, bc_comp]
  exact congrArg₂ (· ≫ ·) (bc_ru ψ) (congrArg₂ (· ≫ ·) rfl (bc_lu' ψ))

theorem bcS_id : bcS ψ A A (ofHom P (𝟙 A)) = ofHom R (𝟙 (A.bcObj ψ)) :=
  (bcS_ofHom ψ _).trans (congrArg _ (bc_id ψ A))

/-- the image of a closure -/
theorem bcS_clos (x : W ⟶ W) : bcS ψ (𝟙_ _) (𝟙_ _) (clos (R := P) x) = clos (R := R) (bc ψ x) := by
  refine (bcS_cls ψ _ _).trans (congrArg (cls R _) ?_)
  unfold bcT
  rw [bc_comp, bc_comp]
  exact congrArg₂ (· ≫ ·) (bc_lu ψ) (congrArg₂ (· ≫ ·) rfl (bc_ru' ψ))

/-! ### The universal property -/

variable {ψ} {M : Type*} [AddCommGroup M] [Module R M]

/-- a map of cut pictures that is linear through `ψ`, over the new ring -/
def facT (l : (A ⊗ V ⟶ W ⊗ B) →+ M) (hl : ∀ (c : P) f, l (c • f) = ψ c • l f) :
    (A.bcObj ψ ⊗ V.bcObj ψ ⟶ W.bcObj ψ ⊗ B.bcObj ψ) →ₗ[R] M :=
  fac (X := A ⊗ V) (Y := W ⊗ B) l hl

theorem facT_bcT (l : (A ⊗ V ⟶ W ⊗ B) →+ M) (hl : ∀ (c : P) f, l (c • f) = ψ c • l f) (f : A ⊗ V ⟶ W ⊗ B) :
    facT l hl (bcT ψ f) = l f := fac_bc l hl f

theorem bcT_induction {p : (A.bcObj ψ ⊗ V.bcObj ψ ⟶ W.bcObj ψ ⊗ B.bcObj ψ) → Prop} (h0 : p 0)
    (hadd : ∀ f g, p f → p g → p (f + g)) (h : ∀ (c : R) (f : A ⊗ V ⟶ W ⊗ B), p (c • bcT ψ f))
    (f : A.bcObj ψ ⊗ V.bcObj ψ ⟶ W.bcObj ψ ⊗ B.bcObj ψ) : p f :=
  bc_induction (X := A ⊗ V) (Y := W ⊗ B) h0 hadd h f

variable (l : HTr.Skein P A B →+ M)
  (hl : ∀ (c : P) x, l (c • x) = ψ c • l x)

include hl in
theorem facS_smul (W : OSCat q qi t δ) (c : P) (f : A ⊗ W ⟶ W ⊗ B) :
    l.comp (clsHom P W) (c • f) = ψ c • l.comp (clsHom P W) f := (congrArg l (cls_smul W c f)).trans (hl _ _)

include hl in
theorem facS_slide {V W : OSCat q qi t δ} (φ : V.bcObj ψ ⟶ W.bcObj ψ)
    (f : A.bcObj ψ ⊗ W.bcObj ψ ⟶ V.bcObj ψ ⊗ B.bcObj ψ) :
    facT (l.comp (clsHom P W)) (facS_smul l hl W) (f ≫ φ ▷ B.bcObj ψ) =
      facT (l.comp (clsHom P V)) (facS_smul l hl V) (A.bcObj ψ ◁ φ ≫ f) := by
  refine bc_induction (X := V) (Y := W) (p := fun φ =>
    facT (l.comp (clsHom P W)) (facS_smul l hl W) (f ≫ φ ▷ B.bcObj ψ) =
      facT (l.comp (clsHom P V)) (facS_smul l hl V) (A.bcObj ψ ◁ φ ≫ f)) ?_ (fun φ φ' h h' => ?_) (fun c φ => ?_) φ
  · beta_reduce
    rw [MonoidalPreadditive.zero_whiskerRight, MonoidalPreadditive.whiskerLeft_zero, Limits.comp_zero,
      Limits.zero_comp, map_zero, map_zero]
  · beta_reduce at *
    rw [MonoidalPreadditive.add_whiskerRight, MonoidalPreadditive.whiskerLeft_add, Preadditive.comp_add,
      Preadditive.add_comp, map_add, map_add, h, h']
  · beta_reduce
    rw [MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul, Linear.comp_smul, Linear.smul_comp,
      map_smul, map_smul]
    congr 1
    refine bcT_induction (p := fun f => facT (l.comp (clsHom P W)) (facS_smul l hl W) (f ≫ bc ψ φ ▷ B.bcObj ψ) =
      facT (l.comp (clsHom P V)) (facS_smul l hl V) (A.bcObj ψ ◁ bc ψ φ ≫ f)) ?_ (fun f f' h h' => ?_)
      (fun c f => ?_) f
    · beta_reduce
      rw [Limits.comp_zero, Limits.zero_comp, map_zero, map_zero]
    · beta_reduce at *
      rw [Preadditive.comp_add, Preadditive.add_comp, map_add, map_add, h, h']
    · beta_reduce
      rw [Linear.comp_smul, Linear.smul_comp, map_smul, map_smul, ← bcT_right, ← bcT_left, facT_bcT, facT_bcT]
      exact congrArg (fun x => c • l x) (slide φ f)

/-- the values on the pictures with the strands `W` at the cut -/
def facW (W : OSCat (ψ q) (ψ qi) (ψ t) (ψ δ)) : (A.bcObj ψ ⊗ W ⟶ W ⊗ B.bcObj ψ) →ₗ[R] M :=
  facT (W := (⟨W.w⟩ : OSCat q qi t δ)) (V := ⟨W.w⟩) (l.comp (clsHom P (⟨W.w⟩ : OSCat q qi t δ))) (facS_smul l hl ⟨W.w⟩)

theorem facW_slide {V W : OSCat (ψ q) (ψ qi) (ψ t) (ψ δ)} (φ : V ⟶ W) (f : A.bcObj ψ ⊗ W ⟶ V ⊗ B.bcObj ψ) :
    facW l hl W (f ≫ φ ▷ B.bcObj ψ) = facW l hl V (A.bcObj ψ ◁ φ ≫ f) :=
  facS_slide (V := (⟨V.w⟩ : OSCat q qi t δ)) (W := ⟨W.w⟩) l hl φ f

/-- **A map of the skein that is linear through `ψ` factors through the change of rings.** -/
def facS : HTr.Skein R (A.bcObj ψ) (B.bcObj ψ) →ₗ[R] M := desc (facW l hl) (facW_slide l hl)

theorem facS_bcS (x : HTr.Skein P A B) : facS l hl (bcS ψ A B x) = l x := by
  induction x using HTr.Skein.induction with
  | hadd x y h h' => rw [map_add, map_add, map_add, h, h']
  | h W f =>
    rw [bcS_cls]
    exact (desc_cls _ _ _ _).trans (facT_bcT _ _ _)

theorem cls_mem_span (W : OSCat q qi t δ) (f : A.bcObj ψ ⊗ W.bcObj ψ ⟶ W.bcObj ψ ⊗ B.bcObj ψ) :
    cls R (W.bcObj ψ) f ∈ Submodule.span R (Set.range (bcS ψ A B)) := by
  refine bcT_induction (p := fun f => cls R (W.bcObj ψ) f ∈ Submodule.span R (Set.range (bcS ψ A B)))
    ?_ (fun f g h h' => ?_) (fun c f => ?_) f
  · have := cls_smul (R := R) (W.bcObj ψ) 0 (0 : A.bcObj ψ ⊗ W.bcObj ψ ⟶ W.bcObj ψ ⊗ B.bcObj ψ)
    rw [zero_smul, zero_smul] at this
    beta_reduce; rw [this]; exact Submodule.zero_mem _
  · beta_reduce; rw [cls_add]; exact Submodule.add_mem _ h h'
  · beta_reduce
    rw [cls_smul, ← bcS_cls]
    exact Submodule.smul_mem _ c (Submodule.subset_span ⟨_, rfl⟩)

/-- the images of the pictures over `P` span the skein over `R` -/
theorem bcS_span : Submodule.span R (Set.range (bcS ψ A B)) = ⊤ := by
  refine top_le_iff.1 fun x _ => ?_
  induction x using HTr.Skein.induction with
  | hadd x y h h' => exact Submodule.add_mem _ (h trivial) (h' trivial)
  | h W f => exact cls_mem_span (ψ := ψ) (⟨W.w⟩ : OSCat q qi t δ) f

end

end QOU.OrientedSkein.OS
