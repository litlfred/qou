import MathlibExt.LinearTensorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Kernels
import Mathlib.LinearAlgebra.Basis.Basic

/-!
# Kernels and the unit object in the tensor product of two linear categories

Let `C` and `D` be linear categories over a commutative ring `R`, and suppose that the morphisms of `C` have finite bases. Then a
morphism `pure i g` with `i` an isomorphism is a monomorphism if `g` is one (`mono_pure`), and it has the kernel of `g`
(`forkPure`, `forkPureIsLimit`). If the endomorphisms of the unit object of `C` are the scalars, then the objects with the unit of
`C` as first member have the same morphisms as their second members (`unitHom`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct

namespace MathlibExt

universe w v₁ v₂ u₁ u₂

namespace LinTensor

variable {R : Type w} [CommRing R] {C : Type u₁} [Category.{v₁} C] [Preadditive C] [Linear R C] {D : Type u₂} [Category.{v₂} D]
  [Preadditive D] [Linear R D]

/-- Apply a linear form to the first member. -/
noncomputable def slice {X Y : LinTensor R C D} (φ : (X.fst ⟶ Y.fst) →ₗ[R] R) : (X ⟶ Y) →ₗ[R] (X.snd ⟶ Y.snd) :=
  TensorProduct.lift ((LinearMap.lsmul R _).comp φ)

theorem slice_pure {X Y : LinTensor R C D} (φ : (X.fst ⟶ Y.fst) →ₗ[R] R) (a : X.fst ⟶ Y.fst) (b : X.snd ⟶ Y.snd) :
    slice φ (pure a b : X ⟶ Y) = φ a • b := rfl

theorem sum_comp' {ι : Type} (s : Finset ι) {X Y Z : LinTensor R C D} (f : ι → (X ⟶ Y)) (g : Y ⟶ Z) :
    (∑ i ∈ s, f i) ≫ g = ∑ i ∈ s, f i ≫ g := Preadditive.sum_comp _ _ _

theorem exists_sum {X Y : LinTensor R C D} {ι : Type} [Fintype ι] (B : Module.Basis ι R (X.fst ⟶ Y.fst)) (t : X ⟶ Y) :
    ∃ g : ι → (X.snd ⟶ Y.snd), t = ∑ i, pure (B i) (g i) := by
  induction t using hom_induction with
  | h0 => exact ⟨0, by simp [pure_zero_right]⟩
  | ha f f' h h' =>
    obtain ⟨g, rfl⟩ := h
    obtain ⟨g', rfl⟩ := h'
    exact ⟨g + g', by simp only [Pi.add_apply, pure_add_right, Finset.sum_add_distrib]⟩
  | h a b =>
    refine ⟨fun i => B.repr a i • b, ?_⟩
    conv_lhs => rw [← B.sum_repr a]
    simp only [pure_smul_right, ← pure_smul_left]
    exact TensorProduct.sum_tmul _ _ _

/-- A morphism that `pure i g` sends to zero is a sum of morphisms whose second members `g` sends to zero. -/
theorem exists_sum_of_comp_eq_zero {W X Y : LinTensor R C D} {ι : Type} [Fintype ι] (B : Module.Basis ι R (W.fst ⟶ X.fst))
    (i : X.fst ≅ Y.fst) (g : X.snd ⟶ Y.snd) (t : W ⟶ X) (h : t ≫ (pure i.hom g : X ⟶ Y) = 0) :
    ∃ k : ι → (W.snd ⟶ X.snd), t = ∑ j, pure (B j) (k j) ∧ ∀ j, k j ≫ g = 0 := by
  obtain ⟨k, rfl⟩ := exists_sum B t
  refine ⟨k, rfl, fun j => ?_⟩
  rw [sum_comp'] at h
  have h1 := congrArg (slice (X := W) (Y := Y) ((B.coord j).comp (Linear.rightComp R W.fst i.inv))) h
  rw [map_zero, map_sum, Finset.sum_eq_single j] at h1
  · rw [pure_comp, slice_pure] at h1
    simpa using h1
  · intro l _ hl
    rw [pure_comp, slice_pure]
    simp [Finsupp.single_eq_of_ne hl.symm]
  · exact fun hj => (hj (Finset.mem_univ j)).elim

/-- The morphisms have finite bases. -/
def FreeHoms (R : Type w) [CommRing R] (C : Type u₁) [Category.{v₁} C] [Preadditive C] [Linear R C] : Prop :=
  ∀ X Y : C, ∃ (ι : Type) (_ : Fintype ι), Nonempty (Module.Basis ι R (X ⟶ Y))

theorem mono_pure (hC : FreeHoms R C) {X Y : LinTensor R C D} (i : X.fst ≅ Y.fst) (g : X.snd ⟶ Y.snd) [Mono g] :
    Mono (pure i.hom g : X ⟶ Y) := Preadditive.mono_of_cancel_zero _ fun {W} t h => by
  obtain ⟨ι, _, ⟨B⟩⟩ := hC W.fst X.fst
  obtain ⟨k, rfl, hk⟩ := exists_sum_of_comp_eq_zero B i g t h
  exact Finset.sum_eq_zero fun j _ => by rw [Preadditive.mono_iff_cancel_zero g |>.1 inferInstance _ _ (hk j), pure_zero_right]

/-- A morphism of the second member. -/
noncomputable def second (Z : C) {A B : D} (g : A ⟶ B) : (⟨Z, A⟩ : LinTensor R C D) ⟶ ⟨Z, B⟩ :=
  pure (X := ⟨Z, A⟩) (Y := ⟨Z, B⟩) (𝟙 Z) g

theorem mono_second (hC : FreeHoms R C) (Z : C) {A B : D} (g : A ⟶ B) [Mono g] : Mono (second (R := R) Z g) :=
  mono_pure (X := ⟨Z, A⟩) (Y := ⟨Z, B⟩) hC (Iso.refl Z) g

theorem second_comp_eq_zero {X Y : LinTensor R C D} (i : X.fst ≅ Y.fst) (g : X.snd ⟶ Y.snd) (s : Limits.KernelFork g) :
    second X.fst s.ι ≫ (pure i.hom g : X ⟶ Y) = 0 := by
  rw [second, pure_comp]
  exact (congrArg _ s.condition).trans (pure_zero_right _)

/-- The kernel of `pure i g` is that of `g`. -/
noncomputable def forkPure {X Y : LinTensor R C D} (i : X.fst ≅ Y.fst) (g : X.snd ⟶ Y.snd) (s : Limits.KernelFork g) :
    Limits.KernelFork (pure i.hom g : X ⟶ Y) :=
  Limits.KernelFork.ofι (Z := (⟨X.fst, s.pt⟩ : LinTensor R C D)) (second X.fst s.ι) (second_comp_eq_zero i g s)

theorem exists_lift (hC : FreeHoms R C) {W X Y : LinTensor R C D} (i : X.fst ≅ Y.fst) (g : X.snd ⟶ Y.snd) (s : Limits.KernelFork g)
    (hs : Limits.IsLimit s) (t : W ⟶ X) (h : t ≫ (pure i.hom g : X ⟶ Y) = 0) :
    ∃ l : W ⟶ (⟨X.fst, s.pt⟩ : LinTensor R C D), l ≫ second X.fst s.ι = t := by
  obtain ⟨ι, _, ⟨B⟩⟩ := hC W.fst X.fst
  obtain ⟨k, rfl, hk⟩ := exists_sum_of_comp_eq_zero B i g t h
  refine ⟨∑ j, pure (B j) (Limits.KernelFork.IsLimit.lift' hs (k j) (hk j)).1, ?_⟩
  rw [sum_comp']
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [second, pure_comp, Category.comp_id]
  exact congrArg _ (Limits.KernelFork.IsLimit.lift' hs (k j) (hk j)).2

noncomputable def forkPureIsLimit (hC : FreeHoms R C) {X Y : LinTensor R C D} (i : X.fst ≅ Y.fst) (g : X.snd ⟶ Y.snd)
    (s : Limits.KernelFork g) (hs : Limits.IsLimit s) : Limits.IsLimit (forkPure i g s) :=
  haveI : Mono s.ι := Limits.mono_of_isLimit_fork hs
  haveI : Mono (second (R := R) X.fst s.ι) := mono_second hC X.fst s.ι
  Limits.KernelFork.IsLimit.ofι _ (second_comp_eq_zero i g s) (fun t h => (exists_lift hC i g s hs t h).choose)
    (fun t h => (exists_lift hC i g s hs t h).choose_spec)
    (fun t h _ hm => (cancel_mono (second (R := R) X.fst s.ι)).1
      (hm.trans (exists_lift hC i g s hs t h).choose_spec.symm))

section Unit

variable [MonoidalCategory C]

/-- The endomorphisms of the unit object are the scalars. -/
def ScalarUnit (R : Type w) [CommRing R] (C : Type u₁) [Category.{v₁} C] [Preadditive C] [Linear R C] [MonoidalCategory C] : Prop :=
  Function.Bijective fun r : R => r • 𝟙 (𝟙_ C)

/-- The object with the unit as first member. -/
abbrev inr (R : Type w) [CommRing R] (C : Type u₁) [Category.{v₁} C] [Preadditive C] [Linear R C] [MonoidalCategory C] {D : Type u₂}
    [Category.{v₂} D] [Preadditive D] [Linear R D] (A : D) : LinTensor R C D := ⟨𝟙_ C, A⟩

theorem exists_pure (hU : ScalarUnit R C) {A B : D} (f : inr R C A ⟶ inr R C B) : ∃ g : A ⟶ B, f = second (𝟙_ C) g := by
  induction f using hom_induction with
  | h0 => exact ⟨0, (pure_zero_right _).symm⟩
  | ha _ _ h h' =>
    obtain ⟨g, rfl⟩ := h
    obtain ⟨g', rfl⟩ := h'
    exact ⟨g + g', (pure_add_right _ _ _).symm⟩
  | h a b =>
    obtain ⟨r, rfl⟩ := hU.2 a
    exact ⟨r • b, (pure_smul_left _ _ _).trans (pure_smul_right _ _ _).symm⟩

theorem pure_injective (hU : ScalarUnit R C) {A B : D} :
    Function.Injective fun g : A ⟶ B => second (R := R) (𝟙_ C) g := fun g g' h => by
  let e : R ≃ₗ[R] (𝟙_ C ⟶ 𝟙_ C) := LinearEquiv.ofBijective (LinearMap.toSpanSingleton R _ (𝟙 (𝟙_ C))) hU
  have he : e.symm (𝟙 _) = 1 := (LinearEquiv.symm_apply_eq _).2 (one_smul _ _).symm
  have h1 := congrArg (slice (X := inr R C A) (Y := inr R C B) (e.symm : (𝟙_ C ⟶ 𝟙_ C) →ₗ[R] R)) h
  change e.symm (𝟙 _) • g = e.symm (𝟙 _) • g' at h1
  rwa [he, one_smul, one_smul] at h1

variable [MonoidalPreadditive C] [MonoidalLinear R C] [MonoidalCategory D] [MonoidalPreadditive D] [MonoidalLinear R D]

/-- The endomorphisms of the unit object. -/
noncomputable def endUnit (hU : ScalarUnit R C) : End (𝟙_ D) ≃+* End (𝟙_ (LinTensor R C D)) :=
  RingEquiv.ofBijective
    ({ toFun := fun g => End.of (second (𝟙_ C) g.asHom)
       map_one' := rfl
       map_mul' := fun f g => by
        refine End.ext ?_
        change second _ (g.asHom ≫ f.asHom) = second _ g.asHom ≫ second _ f.asHom
        rw [second, second, second, pure_comp, Category.comp_id]
       map_zero' := End.ext (pure_zero_right _)
       map_add' := fun f g => End.ext
        (pure_add_right (X := inr R C (𝟙_ D)) (Y := inr R C (𝟙_ D)) (𝟙 (𝟙_ C)) f.asHom g.asHom) } : End (𝟙_ D) →+* End (𝟙_ (LinTensor R C D)))
    ⟨fun f g h => End.ext (pure_injective hU (congrArg End.asHom h)), fun f => by
      obtain ⟨g, hg⟩ := exists_pure hU (A := 𝟙_ D) (B := 𝟙_ D) f.asHom
      exact ⟨End.of g, End.ext hg.symm⟩⟩

end Unit

end LinTensor

end MathlibExt
