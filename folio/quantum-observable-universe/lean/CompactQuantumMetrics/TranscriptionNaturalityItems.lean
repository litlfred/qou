import QOU.Core.FunctorialQOUModelsAndNaturality

/-!
# Transcription naturality and Tannakian comparison, item by item

One theorem with every item of the paper's proposition, for a model `M : QUModel R` with fibre functor
`τ = M.compositeFibre`. The integral of a `QUModel` is normalised; the first map of item 2 uses the integral, and the
normalisation is not used.

* `fibreCoaction M X : τ X → τ A ⊗ τ X`: the transcribed frame.
* `QUModelSpecialization.comp`: specialisations compose.
* `transcription_naturality_items`: the four items.

LaTeX: `prop:transcription-naturality-tannakian-comparison`.
-/

set_option autoImplicit false

open CategoryTheory
open scoped CategoryTheory.MonoidalCategory TensorProduct

namespace QOU.Core.FunctorialModels

universe u v u' v' w w' w₂ w₃ a b

/-- The transcribed frame `τ(δ_X) : τ X → τ A ⊗ τ X`. -/
noncomputable def fibreCoaction {R : Type w} [CommRing R] (M : QUModel.{u, v, u', v', w} R) (X : M.base.C) :
    M.compositeFibre.obj X →ₗ[R] M.compositeFibre.obj M.base.hopfHaar.obj ⊗[R] M.compositeFibre.obj X :=
  (M.compositeFibre.map (M.base.coactionApp X) ≫ Functor.OplaxMonoidal.δ M.compositeFibre _ X).hom

/-- The transcribed frame is natural. -/
theorem fibreCoaction_naturality {R : Type w} [CommRing R] (M : QUModel.{u, v, u', v', w} R) {X Y : M.base.C}
    (f : X ⟶ Y) :
    (LinearMap.lTensor (M.compositeFibre.obj M.base.hopfHaar.obj) (M.compositeFibre.map f).hom).comp
      (fibreCoaction M X) = (fibreCoaction M Y).comp (M.compositeFibre.map f).hom := by
  have h : (M.compositeFibre.map (M.base.coactionApp X) ≫ Functor.OplaxMonoidal.δ M.compositeFibre _ X) ≫
      (M.compositeFibre.obj M.base.hopfHaar.obj ◁ M.compositeFibre.map f) =
      M.compositeFibre.map f ≫ M.compositeFibre.map (M.base.coactionApp Y) ≫
        Functor.OplaxMonoidal.δ M.compositeFibre _ Y := by
    rw [Category.assoc, Functor.OplaxMonoidal.δ_natural_right, ← Functor.map_comp_assoc, ← Functor.map_comp_assoc,
      M.base.coactionApp_naturality f]
  exact congrArg ModuleCat.Hom.hom h

namespace QUModelSpecialization

variable {R : Type w} {S : Type w'} {T : Type w₂} [CommRing R] [CommRing S] [CommRing T]
  {M : QUModel.{u, v, u', v', w} R} {N : QUModel.{u, v, u', v', w'} S} {P : QUModel.{u, v, u', v', w₂} T}
  {F : M.base.C ⥤ N.base.C} {G : N.base.C ⥤ P.base.C} {φ : R →+* S} {ψ : S →+* T}

/-- Specialisations of models compose. -/
def comp (σ : QUModelSpecialization M N F φ) (ρ : QUModelSpecialization N P G ψ) :
    QUModelSpecialization M P (F ⋙ G) (ψ.comp φ) where
  app X :=
    { toFun := fun x => ρ.app (F.obj X) (σ.app X x)
      map_add' := fun x y => by rw [map_add, map_add]
      map_smul' := fun r x => by rw [LinearMap.map_smulₛₗ, LinearMap.map_smulₛₗ]; rfl }
  naturality {X Y} f := by
    ext x
    have h1 := LinearMap.congr_fun (σ.naturality f) x
    have h2 := LinearMap.congr_fun (ρ.naturality (F.map f)) (σ.app X x)
    simp only [LinearMap.comp_apply] at h1 h2
    change (P.compositeFibre.map (G.map (F.map f))).hom (ρ.app (F.obj X) (σ.app X x)) =
      ρ.app (F.obj Y) (σ.app Y ((M.compositeFibre.map f).hom x))
    rw [h2, h1]

end QUModelSpecialization

/-- A linear map of `R²` keeps the volume form exactly when its determinant is `1`. -/
theorem preserves_volume_iff_det {R : Type*} [CommRing R] (f : Module.End R (Fin 2 → R)) :
    (∀ p q : Fin 2 → R, altVolume2 (f p) (f q) = altVolume2 p q) ↔ LinearMap.det f = 1 := by
  rw [← LinearMap.det_toMatrix', ← preserves_altVolume2_iff_det_eq_one]
  simp only [LinearMap.toMatrix'_mulVec]

/-- A linear map of `R²` with determinant `1` has an image under a ring homomorphism, again with determinant `1`. -/
theorem exists_baseChange {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (f : Module.End R (Fin 2 → R))
    (hf : LinearMap.det f = 1) :
    ∃ g : Module.End S (Fin 2 → S), LinearMap.det g = 1 ∧ ∀ p, g (φ ∘ p) = φ ∘ f p := by
  refine ⟨LinearMap.toMatrix'.symm ((LinearMap.toMatrix' f).map φ), ?_, fun p => ?_⟩
  · rw [← LinearMap.det_toMatrix', LinearEquiv.apply_symm_apply, ← RingHom.mapMatrix_apply,
      ← RingHom.map_det, LinearMap.det_toMatrix', hf, map_one]
  · funext i
    have h := congrFun (LinearMap.toMatrix'_mulVec f p) i
    rw [Function.comp_apply, ← h, RingHom.map_mulVec]
    rfl

/-- **Transcription naturality and Tannakian comparison.** The four items of the paper's proposition.

1. `τ` is a full projection onto the observable quotient followed by a faithful functor; and a faithful braided functor
   to a symmetric category forces `β² = id`.
2. The convolution action gives the linear comparison map `τ A → End τ` with the stated value, and the matrix
   coefficients of the transcribed frame satisfy the wedge identity.
3. A monoidal automorphism of `τ` is the identity on `τ ∅` and fixes every endomorphism of `τ ∅` under conjugation; a
   linear map of `R²` keeps the volume form exactly when its determinant is `1`.
4. Specialisations compose, associatively; the vacuum readouts, volume-preserving maps of `R²` and rational observables are
   compatible with composition of ring homomorphisms. -/
theorem transcription_naturality_items {R : Type w} [CommRing R] (M : QUModel.{u, v, u', v', w} R) :
    ((ObservableQuotient.observableProj M.compositeFibre ⋙ ObservableQuotient.observableBarFibre M.compositeFibre =
        M.compositeFibre ∧ (ObservableQuotient.observableProj M.compositeFibre).Full ∧
        (ObservableQuotient.observableBarFibre M.compositeFibre).Faithful) ∧
      ∀ {E : Type a} [Category.{b} E] [MonoidalCategory E] [SymmetricCategory E] (F : M.base.C ⥤ E) [F.Faithful]
        (μ : ∀ X Y : M.base.C, F.obj X ⊗ F.obj Y ≅ F.obj (X ⊗ Y)),
        (∀ X Y : M.base.C, (μ X Y).hom ≫ F.map (β_ X Y).hom = (β_ (F.obj X) (F.obj Y)).hom ≫ (μ Y X).hom) →
        ∀ X Y : M.base.C, (β_ X Y).hom ≫ (β_ Y X).hom = 𝟙 (X ⊗ Y)) ∧
    ((∃ Φ : M.compositeFibre.obj M.base.hopfHaar.obj →ₗ[R] UniversalEnd R M.compositeFibre,
        ∀ c X (x : M.compositeFibre.obj X), (Φ c).app X x =
          (M.compositeFibre.map (M.base.convActionApp X)).hom
            ((Functor.LaxMonoidal.μ M.compositeFibre M.base.hopfHaar.obj X).hom (c ⊗ₜ[R] x))) ∧
      ∀ {X Y : M.base.C} (f : X ⟶ Y) (ψ : Module.Dual R (M.compositeFibre.obj Y)) (x : M.compositeFibre.obj X),
        matrixCoeffMap (fibreCoaction M Y) ψ ((M.compositeFibre.map f).hom x) =
          matrixCoeffMap (fibreCoaction M X) (ψ.comp (M.compositeFibre.map f).hom) x) ∧
    ((∀ (g : M.compositeFibre ≅ M.compositeFibre) [NatTrans.IsMonoidal g.hom],
        g.hom.app (𝟙_ M.base.C) = 𝟙 (M.compositeFibre.obj (𝟙_ M.base.C)) ∧
        ∀ e : M.compositeFibre.obj (𝟙_ M.base.C) ⟶ M.compositeFibre.obj (𝟙_ M.base.C),
          g.inv.app (𝟙_ M.base.C) ≫ e ≫ g.hom.app (𝟙_ M.base.C) = e) ∧
      ∀ f : Module.End R (Fin 2 → R),
        (∀ p q : Fin 2 → R, altVolume2 (f p) (f q) = altVolume2 p q) ↔ LinearMap.det f = 1) ∧
    (∀ {S : Type w'} {T : Type w₂} [CommRing S] [CommRing T] (φ : R →+* S) (ψ : S →+* T),
      (∀ {V : Type w₃} [CommRing V] (χ : T →+* V) (N : QUModel.{u, v, u', v', w'} S) (P : QUModel.{u, v, u', v', w₂} T)
          (L : QUModel.{u, v, u', v', w₃} V) (F : M.base.C ⥤ N.base.C) (G : N.base.C ⥤ P.base.C)
          (H : P.base.C ⥤ L.base.C) (σ : QUModelSpecialization M N F φ) (ρ : QUModelSpecialization N P G ψ)
          (κ : QUModelSpecialization P L H χ), (σ.comp ρ).comp κ = σ.comp (ρ.comp κ)) ∧
      baseChangeVacuumReadout M (ψ.comp φ) = ψ.comp (baseChangeVacuumReadout M φ) ∧
      (∀ e : End (𝟙_ M.D), baseChangeVacuumReadout M φ e = φ (M.unitEndEquiv.symm e)) ∧
      (∀ f : Module.End R (Fin 2 → R), LinearMap.det f = 1 → ∃ (g : Module.End S (Fin 2 → S))
          (h : Module.End T (Fin 2 → T)), LinearMap.det g = 1 ∧ LinearMap.det h = 1 ∧
          (∀ p, g (φ ∘ p) = φ ∘ f p) ∧ (∀ p, h (ψ ∘ p) = ψ ∘ g p) ∧ ∀ p, h (ψ.comp φ ∘ p) = ψ.comp φ ∘ f p) ∧
      ∀ {n : Type*} (p : MvPolynomial n ℤ) (x : n → R),
        ψ (φ (MvPolynomial.aeval x p)) = MvPolynomial.aeval (fun i => ψ (φ (x i))) p) := by
  refine ⟨⟨⟨rfl, inferInstance, inferInstance⟩, ?_⟩, ⟨⟨tannakianEndComparison M, fun _ _ _ => rfl⟩, ?_⟩,
    ⟨fun g _ => ⟨(monoidalAut_app_unit_eq_id _ g).1, monoidalAut_conj_unitEnd_eq_self _ g⟩,
      preserves_volume_iff_det⟩, ?_⟩
  · intro E _ _ _ F _ μ h
    exact symmetric_braided_fibre_forces_involutive_braiding F μ h
  · intro X Y f ψ x
    exact matrixCoeffMap_dinatural _ _ _ (fibreCoaction_naturality M f) ψ x
  · intro S T _ _ φ ψ
    refine ⟨fun χ N P L F G H σ ρ κ => rfl, rfl, fun _ => rfl, fun f hf => ?_, fun p x => ?_⟩
    · obtain ⟨g, hg, h1⟩ := exists_baseChange φ f hf
      obtain ⟨h, hh, h2⟩ := exists_baseChange ψ g hg
      exact ⟨g, h, hg, hh, h1, h2, fun p => (h2 (φ ∘ p)).trans (congrArg (fun z => ψ ∘ z) (h1 p))⟩
    · have h : (ψ.comp φ).comp (algebraMap ℤ R) = algebraMap ℤ T := RingHom.ext_int _ _
      have k := MvPolynomial.hom_eval₂ p (algebraMap ℤ R) (ψ.comp φ) x
      rw [h] at k
      exact k

end QOU.Core.FunctorialModels
