import QOU.PreTranscription.T0RingFree

/-!
# Stage `T1`: Observable Quotient, Bruguières Tensor Congruence, & Symmetric-Braided No-Go

Establishes the **Stage `T1` observable-quotient boundary** (`QOU/PreTranscription/T1ObservableQuotient.lean`,
milestone `qou-5vkl` / bean `qou-pt01`) prior to any ground ring, addition, linearity, module fibre,
or matrix coordinates:

1. `ObservableQuotient τ`: canonical full-onto-faithful factorization
   `C ↠[observableProj τ] ObservableQuotient τ ↪[observableBarFibre τ] E` (`[lawvere1963]`,
   killing unobservable morphism congruences such as `n ≥ 4` braid representation kernels).
2. `BruguieresTensorCongruence C`: ring-free monoidal morphism congruence `homSetoid X Y` closed
   under categorical composition and left/right tensor whiskering (`[bruguieres2000]`), constructing
   the quotient category `QuotCat`, full projection `projFunctor : C ⥤ QuotCat`, descended whiskering
   operations, canonical kernel congruence `kerCongruence τ` of any monoidal functor `τ`, and
   trivialization of double braidings on transparent objects under modularization.
3. `symmetric_braided_fibre_forces_involutive_braiding` and
   `no_faithful_symmetric_braided_fibre_of_chiral`: any faithful braided functor into a symmetric
   monoidal category forces `β_{X,Y} ≫ β_{Y,X} = 𝟙 (X ⊗ Y)`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T1ObservableQuotient

open CategoryTheory MonoidalCategory

universe u v u' v'

/-- Stage `T1` observable quotient category `C_τ` of a functor `τ : C ⥤ E`, with objects `Ob(C)`
and morphisms `{ g : τ.obj X ⟶ τ.obj Y // ∃ f : X ⟶ Y, τ.map f = g }`. -/
structure ObservableQuotient {C : Type u} [Category.{v} C]
    {E : Type u'} [Category.{v'} E] (_τ : C ⥤ E) where
  /-- Underlying object of `C`. -/
  of : C

namespace ObservableQuotient

variable {C : Type u} [Category.{v} C] {E : Type u'} [Category.{v'} E] (τ : C ⥤ E)

instance : Category.{v'} (ObservableQuotient τ) where
  Hom X Y := { g : τ.obj X.of ⟶ τ.obj Y.of // ∃ f : X.of ⟶ Y.of, τ.map f = g }
  id X := ⟨𝟙 (τ.obj X.of), ⟨𝟙 X.of, τ.map_id X.of⟩⟩
  comp g₁ g₂ :=
    ⟨g₁.1 ≫ g₂.1, by
      rcases g₁.2 with ⟨f₁, hf₁⟩
      rcases g₂.2 with ⟨f₂, hf₂⟩
      exact ⟨f₁ ≫ f₂, by rw [τ.map_comp, hf₁, hf₂]⟩⟩
  id_comp g := Subtype.ext (Category.id_comp g.1)
  comp_id g := Subtype.ext (Category.comp_id g.1)
  assoc g₁ g₂ g₃ := Subtype.ext (Category.assoc g₁.1 g₂.1 g₃.1)

/-- Full projection functor `π_τ : C ⥤ ObservableQuotient τ`. -/
def observableProj : C ⥤ ObservableQuotient τ where
  obj X := ⟨X⟩
  map f := ⟨τ.map f, ⟨f, rfl⟩⟩
  map_id X := Subtype.ext (τ.map_id X)
  map_comp f g := Subtype.ext (τ.map_comp f g)

instance observableProj_full : (observableProj τ).Full where
  map_surjective g := by
    rcases g.2 with ⟨f, hf⟩
    exact ⟨f, Subtype.ext hf⟩

/-- Induced faithful quotient functor `τ̄ : ObservableQuotient τ ⥤ E`. -/
def observableBarFibre : ObservableQuotient τ ⥤ E where
  obj X := τ.obj X.of
  map g := g.1
  map_id _ := rfl
  map_comp _ _ := rfl

instance observableBarFibre_faithful : (observableBarFibre τ).Faithful where
  map_injective h := Subtype.ext h

/-- Exact Stage `T1` factorization `π_τ ⋙ τ̄ = τ`. -/
theorem observableQuotient_factorization :
    observableProj τ ⋙ observableBarFibre τ = τ :=
  rfl

/-- Two morphisms `f, g : X ⟶ Y` in `C` become equal in `ObservableQuotient τ` iff `τ.map f = τ.map g`. -/
theorem observableProj_map_eq_iff {X Y : C} (f g : X ⟶ Y) :
    (observableProj τ).map f = (observableProj τ).map g ↔ τ.map f = τ.map g := by
  constructor
  · intro h
    exact congr_arg Subtype.val h
  · intro h
    exact Subtype.ext h

end ObservableQuotient

/-- Stage `T1` Bruguières-style ring-free monoidal morphism congruence on a monoidal category `C`
(`[bruguieres2000]`): an equivalence relation on each hom-set `X ⟶ Y` closed under composition
and left/right monoidal whiskering. -/
structure BruguieresTensorCongruence (C : Type u) [Category.{v} C] [MonoidalCategory C] where
  /-- Equivalence relation on `X ⟶ Y`. -/
  homSetoid : ∀ (X Y : C), Setoid (X ⟶ Y)
  /-- Congruence under categorical composition. -/
  comp_congr : ∀ {X Y Z : C} {f₁ f₂ : X ⟶ Y} {g₁ g₂ : Y ⟶ Z},
    (homSetoid X Y).r f₁ f₂ → (homSetoid Y Z).r g₁ g₂ →
      (homSetoid X Z).r (f₁ ≫ g₁) (f₂ ≫ g₂)
  /-- Congruence under left tensor whiskering `W ◁ -`. -/
  whiskerLeft_congr : ∀ (W : C) {X Y : C} {f₁ f₂ : X ⟶ Y},
    (homSetoid X Y).r f₁ f₂ → (homSetoid (W ⊗ X) (W ⊗ Y)).r (W ◁ f₁) (W ◁ f₂)
  /-- Congruence under right tensor whiskering `- ▷ W`. -/
  whiskerRight_congr : ∀ {X Y : C} (W : C) {f₁ f₂ : X ⟶ Y},
    (homSetoid X Y).r f₁ f₂ → (homSetoid (X ⊗ W) (Y ⊗ W)).r (f₁ ▷ W) (f₂ ▷ W)

namespace BruguieresTensorCongruence

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- Object wrapper for the Stage `T1` Bruguières quotient category `QuotCat`. -/
structure QuotCat (K : BruguieresTensorCongruence C) where
  /-- Underlying object of `C`. -/
  of : C

instance (K : BruguieresTensorCongruence C) : Category.{v} K.QuotCat where
  Hom X Y := Quotient (K.homSetoid X.of Y.of)
  id X := Quotient.mk (K.homSetoid X.of X.of) (𝟙 X.of)
  comp {X Y Z} qf qg :=
    Quotient.liftOn₂ qf qg
      (fun f g => Quotient.mk (K.homSetoid X.of Z.of) (f ≫ g))
      (fun _ _ _ _ hf hg => Quotient.sound (K.comp_congr hf hg))
  id_comp {X Y} qf :=
    Quotient.inductionOn qf fun f => Quotient.sound (by
      rw [Category.id_comp]
      exact (K.homSetoid X.of Y.of).iseqv.refl _)
  comp_id {X Y} qf :=
    Quotient.inductionOn qf fun f => Quotient.sound (by
      rw [Category.comp_id]
      exact (K.homSetoid X.of Y.of).iseqv.refl _)
  assoc {W X Y Z} qf qg qh :=
    Quotient.inductionOn₃ qf qg qh fun f g h => Quotient.sound (by
      rw [Category.assoc]
      exact (K.homSetoid W.of Z.of).iseqv.refl _)

/-- Full projection functor `C ⥤ K.QuotCat` of a Bruguières tensor congruence. -/
def projFunctor (K : BruguieresTensorCongruence C) : C ⥤ K.QuotCat where
  obj X := ⟨X⟩
  map {X Y} f := Quotient.mk (K.homSetoid X Y) f
  map_id _ := rfl
  map_comp _ _ := rfl

instance projFunctor_full (K : BruguieresTensorCongruence C) : K.projFunctor.Full where
  map_surjective qf := Quotient.inductionOn qf fun f => ⟨f, rfl⟩

/-- Descended left whiskering on `K.QuotCat`. -/
def descendWhiskerLeft (K : BruguieresTensorCongruence C) (W : C) {X Y : C}
    (qf : (⟨X⟩ : K.QuotCat) ⟶ ⟨Y⟩) : (⟨W ⊗ X⟩ : K.QuotCat) ⟶ ⟨W ⊗ Y⟩ :=
  Quotient.liftOn qf
    (fun f => Quotient.mk (K.homSetoid (W ⊗ X) (W ⊗ Y)) (W ◁ f))
    (fun _ _ hf => Quotient.sound (K.whiskerLeft_congr W hf))

/-- Descended right whiskering on `K.QuotCat`. -/
def descendWhiskerRight (K : BruguieresTensorCongruence C) {X Y : C} (W : C)
    (qf : (⟨X⟩ : K.QuotCat) ⟶ ⟨Y⟩) : (⟨X ⊗ W⟩ : K.QuotCat) ⟶ ⟨Y ⊗ W⟩ :=
  Quotient.liftOn qf
    (fun f => Quotient.mk (K.homSetoid (X ⊗ W) (Y ⊗ W)) (f ▷ W))
    (fun _ _ hf => Quotient.sound (K.whiskerRight_congr W hf))

/-- Canonical Bruguières tensor congruence `f ≈ g ↔ τ.map f = τ.map g` of any strong monoidal
functor `τ : C ⥤ E`. -/
def kerCongruence {E : Type u'} [Category.{v'} E] [MonoidalCategory E]
    (τ : C ⥤ E) [τ.Monoidal] : BruguieresTensorCongruence C where
  homSetoid X Y :=
    { r := fun f g => τ.map f = τ.map g
      iseqv := ⟨fun _ => rfl, fun h => h.symm, fun h₁ h₂ => h₁.trans h₂⟩ }
  comp_congr hf hg := by
    change τ.map (_ ≫ _) = τ.map (_ ≫ _)
    rw [τ.map_comp, τ.map_comp, hf, hg]
  whiskerLeft_congr W {X Y f₁ f₂} hf := by
    change τ.map (W ◁ f₁) = τ.map (W ◁ f₂)
    apply (Iso.cancel_iso_hom_left (Functor.Monoidal.μIso τ W X) _ _).mp
    have hnat₁ := Functor.LaxMonoidal.μ_natural_right τ W f₁
    have hnat₂ := Functor.LaxMonoidal.μ_natural_right τ W f₂
    change (Functor.Monoidal.μIso τ W X).hom ≫ τ.map (W ◁ f₁) =
      (Functor.Monoidal.μIso τ W X).hom ≫ τ.map (W ◁ f₂)
    dsimp [Functor.Monoidal.μIso]
    rw [← hnat₁, ← hnat₂, hf]
  whiskerRight_congr {X Y} W {f₁ f₂} hf := by
    change τ.map (f₁ ▷ W) = τ.map (f₂ ▷ W)
    apply (Iso.cancel_iso_hom_left (Functor.Monoidal.μIso τ X W) _ _).mp
    have hnat₁ := Functor.LaxMonoidal.μ_natural_left τ f₁ W
    have hnat₂ := Functor.LaxMonoidal.μ_natural_left τ f₂ W
    dsimp [Functor.Monoidal.μIso]
    rw [← hnat₁, ← hnat₂, hf]

/-- **Bruguières Transparent-Object Double-Braiding Trivialization (`[bruguieres2000]`):**
whenever a modularization congruence `K` identifies the double braiding `(β_ T X).hom ≫ (β_ X T).hom`
of a transparent object `T` with `𝟙 (T ⊗ X)`, the projected double braiding in `K.QuotCat` is `𝟙 _`. -/
theorem transparent_double_braiding_trivialized [BraidedCategory C]
    (K : BruguieresTensorCongruence C) (T X : C)
    (hTrans : (K.homSetoid (T ⊗ X) (T ⊗ X)).r
      ((β_ T X).hom ≫ (β_ X T).hom) (𝟙 (T ⊗ X))) :
    K.projFunctor.map ((β_ T X).hom ≫ (β_ X T).hom) = 𝟙 (K.projFunctor.obj (T ⊗ X)) :=
  Quotient.sound hTrans

end BruguieresTensorCongruence

/-- **Symmetric-Braided Fibre No-Go (`symmetric_braided_fibre_forces_involutive_braiding`):**
If `F : C ⥤ E` is a faithful functor from a braided monoidal category `C` into a symmetric monoidal
category `E` equipped with tensor coherence isomorphisms `μ X Y : F.obj X ⊗ F.obj Y ≅ F.obj (X ⊗ Y)`
intertwining the braidings, then `(β_ X Y).hom ≫ (β_ Y X).hom = 𝟙 (X ⊗ Y)` for all `X, Y ∈ Ob(C)`. -/
theorem symmetric_braided_fibre_forces_involutive_braiding
    {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
    {E : Type u'} [Category.{v'} E] [MonoidalCategory E] [SymmetricCategory E]
    (F : C ⥤ E) [F.Faithful]
    (μ : ∀ X Y : C, F.obj X ⊗ F.obj Y ≅ F.obj (X ⊗ Y))
    (hbraid : ∀ X Y : C,
      (μ X Y).hom ≫ F.map (β_ X Y).hom = (β_ (F.obj X) (F.obj Y)).hom ≫ (μ Y X).hom)
    (X Y : C) :
    (β_ X Y).hom ≫ (β_ Y X).hom = 𝟙 (X ⊗ Y) := by
  apply F.map_injective
  rw [F.map_comp, F.map_id]
  apply (Iso.cancel_iso_hom_left (μ X Y) _ _).mp
  calc (μ X Y).hom ≫ F.map (β_ X Y).hom ≫ F.map (β_ Y X).hom
      = ((μ X Y).hom ≫ F.map (β_ X Y).hom) ≫ F.map (β_ Y X).hom :=
          (Category.assoc _ _ _).symm
    _ = ((β_ (F.obj X) (F.obj Y)).hom ≫ (μ Y X).hom) ≫ F.map (β_ Y X).hom := by
          rw [hbraid X Y]
    _ = (β_ (F.obj X) (F.obj Y)).hom ≫ ((μ Y X).hom ≫ F.map (β_ Y X).hom) :=
          Category.assoc _ _ _
    _ = (β_ (F.obj X) (F.obj Y)).hom ≫ (β_ (F.obj Y) (F.obj X)).hom ≫ (μ X Y).hom := by
          rw [hbraid Y X]
    _ = ((β_ (F.obj X) (F.obj Y)).hom ≫ (β_ (F.obj Y) (F.obj X)).hom) ≫ (μ X Y).hom :=
          (Category.assoc _ _ _).symm
    _ = 𝟙 (F.obj X ⊗ F.obj Y) ≫ (μ X Y).hom := by
          rw [SymmetricCategory.symmetry]
    _ = (μ X Y).hom ≫ 𝟙 (F.obj (X ⊗ Y)) := by
          rw [Category.id_comp, Category.comp_id]

/-- Contrapositive: whenever `(β_ V V).hom ≫ (β_ V V).hom ≠ 𝟙 (V ⊗ V)`, no faithful braided functor
into any symmetric monoidal category can exist. -/
theorem no_faithful_symmetric_braided_fibre_of_chiral
    {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
    {E : Type u'} [Category.{v'} E] [MonoidalCategory E] [SymmetricCategory E]
    (F : C ⥤ E) [F.Faithful]
    (μ : ∀ X Y : C, F.obj X ⊗ F.obj Y ≅ F.obj (X ⊗ Y))
    (hbraid : ∀ X Y : C,
      (μ X Y).hom ≫ F.map (β_ X Y).hom = (β_ (F.obj X) (F.obj Y)).hom ≫ (μ Y X).hom)
    {V : C} (hchiral : (β_ V V).hom ≫ (β_ V V).hom ≠ 𝟙 (V ⊗ V)) : False :=
  hchiral (symmetric_braided_fibre_forces_involutive_braiding F μ hbraid V V)

end QOU.PreTranscription.T1ObservableQuotient
