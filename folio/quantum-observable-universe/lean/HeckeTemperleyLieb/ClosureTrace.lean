import HeckeTemperleyLieb.BorromeanVanishing

/-!
# Closing the strands is a trace

`closure_comm`: `closure (f ≫ g) = closure (g ≫ f)` for `f : n ⟶ m` and `g : m ⟶ n`, over any commutative ring. Closing
a braid is so unchanged when the braid is conjugated. Consequence: the coloured Borromean rings do not change when the three
colours are permuted cyclically (`bor_cyclic`), and `⟨R_l, R_m, R_n⟩ = 0` unless `l = m = n` (`bor_eq_zero`).

The proof slides the generators around the closed strands: composition, juxtaposition, and one cup or cap, for which it
is the zigzag identity.

-- Ref: [habiro2000] §7.
-/

open CategoryTheory MonoidalCategory Polynomial

namespace QOU.HeckeTemperleyLieb.RingAround

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {I : C}

/-- Closing two strands after a cup. -/
theorem ptr_ptr_cup {η : 𝟙_ C ⟶ I ⊗ I} {ε : I ⊗ I ⟶ 𝟙_ C} (h2 : η ▷ I ⊗≫ I ◁ ε = (λ_ I).hom ≫ (ρ_ I).inv)
    {W W' : C} (g : W ⊗ (I ⊗ I) ⟶ W' ⊗ 𝟙_ C) :
    ptr η ε (ptr η ε ((α_ W I I).hom ≫ g ≫ W' ◁ η ≫ (α_ W' I I).inv)) =
      (ρ_ W).inv ≫ W ◁ η ≫ g ≫ (ρ_ W').hom := by
  have h : ptr η ε ((α_ W I I).hom ≫ g ≫ W' ◁ η ≫ (α_ W' I I).inv) =
      𝟙 _ ⊗≫ (W ⊗ I) ◁ η ⊗≫ g ▷ I ⊗≫ 𝟙 (W' ⊗ I) := by
    unfold ptr
    calc _ = 𝟙 _ ⊗≫ (W ⊗ I) ◁ η ⊗≫ g ▷ I ⊗≫ W' ◁ (η ▷ I ⊗≫ I ◁ ε) ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [h2]; monoidal
  rw [h]; unfold ptr
  calc _ = 𝟙 _ ⊗≫ W ◁ η ⊗≫ (W ⊗ I) ◁ η ▷ I ⊗≫ (g ▷ (I ⊗ I) ≫ (W' ⊗ 𝟙_ C) ◁ ε) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ W ◁ η ⊗≫ W ◁ I ◁ (η ▷ I ⊗≫ I ◁ ε) ⊗≫ g ⊗≫ 𝟙 _ := by rw [← whisker_exchange]; monoidal
    _ = _ := by rw [h2]; monoidal

/-- Closing two strands before a cap. -/
theorem ptr_ptr_cap {η : 𝟙_ C ⟶ I ⊗ I} {ε : I ⊗ I ⟶ 𝟙_ C} (h1 : I ◁ η ⊗≫ ε ▷ I = (ρ_ I).hom ≫ (λ_ I).inv)
    {W W' : C} (g : W ⊗ 𝟙_ C ⟶ W' ⊗ (I ⊗ I)) :
    ptr η ε (ptr η ε ((α_ W I I).hom ≫ W ◁ ε ≫ g ≫ (α_ W' I I).inv)) =
      (ρ_ W).inv ≫ g ≫ W' ◁ ε ≫ (ρ_ W').hom := by
  have h : ptr η ε ((α_ W I I).hom ≫ W ◁ ε ≫ g ≫ (α_ W' I I).inv) =
      𝟙 _ ⊗≫ g ▷ I ⊗≫ (W' ⊗ I) ◁ ε ⊗≫ 𝟙 (W' ⊗ I) := by
    unfold ptr
    calc _ = 𝟙 _ ⊗≫ W ◁ (I ◁ η ⊗≫ ε ▷ I) ⊗≫ g ▷ I ⊗≫ (W' ⊗ I) ◁ ε ⊗≫ 𝟙 (W' ⊗ I) := by monoidal
      _ = _ := by rw [h1]; monoidal
  rw [h]; unfold ptr
  calc _ = 𝟙 _ ⊗≫ ((W ⊗ 𝟙_ C) ◁ η ≫ g ▷ (I ⊗ I)) ⊗≫ (W' ⊗ I) ◁ ε ▷ I ⊗≫ W' ◁ ε ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ g ⊗≫ W' ◁ I ◁ (I ◁ η ⊗≫ ε ▷ I) ⊗≫ W' ◁ ε ⊗≫ 𝟙 _ := by rw [whisker_exchange]; monoidal
    _ = _ := by rw [h1]; monoidal

theorem ptr_assoc_step (η : 𝟙_ C ⟶ I ⊗ I) (ε : I ⊗ I ⟶ 𝟙_ C) {W W' X Y : C}
    (g : (W ⊗ (X ⊗ Y)) ⊗ I ⟶ (W' ⊗ (X ⊗ Y)) ⊗ I) :
    ptr η ε ((α_ W X Y).hom ▷ I ≫ g ≫ (α_ W' X Y).inv ▷ I) = (α_ W X Y).hom ≫ ptr η ε g ≫ (α_ W' X Y).inv := by
  rw [ptr_comp_left, ptr_comp_right]

end QOU.HeckeTemperleyLieb.RingAround

namespace QOU.HeckeTemperleyLieb.TLRect

open RTL RTL.Assoc RingAround

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- Closing the last `n` strands. -/
noncomputable def ptrN {W W' : TLCat K δ} : (n : ℕ) → (W ⊗ obj δ n ⟶ W' ⊗ obj δ n) → (W ⟶ W')
  | 0, g => (ρ_ W).inv ≫ (g : W ⊗ 𝟙_ _ ⟶ W' ⊗ 𝟙_ _) ≫ (ρ_ W').hom
  | n + 1, g => ptrN n (ptr cupU capU (W := W ⊗ obj δ n) (W' := W' ⊗ obj δ n) g)

theorem ptrN_left {W W' W'' : TLCat K δ} (f : W ⟶ W') : ∀ (n : ℕ) (g : W' ⊗ obj δ n ⟶ W'' ⊗ obj δ n),
    ptrN n (f ▷ obj δ n ≫ g) = f ≫ ptrN n g
  | 0, g => by
    show (ρ_ W).inv ≫ (f ▷ 𝟙_ _ ≫ g) ≫ (ρ_ W'').hom = f ≫ (ρ_ W').inv ≫ g ≫ (ρ_ W'').hom
    simp
  | n + 1, g => by
    have e : (f ▷ obj δ (n + 1) : W ⊗ obj δ (n + 1) ⟶ W' ⊗ obj δ (n + 1)) =
        ((f ▷ obj δ n) ▷ obj δ 1 : (W ⊗ obj δ n) ⊗ obj δ 1 ⟶ (W' ⊗ obj δ n) ⊗ obj δ 1) := by
      refine (MonoidalCategory.whiskerRight_tensor f (obj δ n) (obj δ 1)).trans ?_
      rw [assoc_inv_comp, comp_assoc_hom]
    show ptrN n (ptr cupU capU (W := W ⊗ obj δ n) (W' := W'' ⊗ obj δ n) (f ▷ obj δ (n + 1) ≫ g)) = _
    rw [e]
    refine (congrArg (ptrN n) (ptr_comp_left cupU capU (f ▷ obj δ n) g)).trans ?_
    exact ptrN_left f n _

theorem ptrN_right {W W' W'' : TLCat K δ} (f : W' ⟶ W'') : ∀ (n : ℕ) (g : W ⊗ obj δ n ⟶ W' ⊗ obj δ n),
    ptrN n (g ≫ f ▷ obj δ n) = ptrN n g ≫ f
  | 0, g => by
    show (ρ_ W).inv ≫ (g ≫ f ▷ 𝟙_ _) ≫ (ρ_ W'').hom = ((ρ_ W).inv ≫ g ≫ (ρ_ W').hom) ≫ f
    simp
  | n + 1, g => by
    have e : (f ▷ obj δ (n + 1) : W' ⊗ obj δ (n + 1) ⟶ W'' ⊗ obj δ (n + 1)) =
        ((f ▷ obj δ n) ▷ obj δ 1 : (W' ⊗ obj δ n) ⊗ obj δ 1 ⟶ (W'' ⊗ obj δ n) ⊗ obj δ 1) := by
      refine (MonoidalCategory.whiskerRight_tensor f (obj δ n) (obj δ 1)).trans ?_
      rw [assoc_inv_comp, comp_assoc_hom]
    show ptrN n (ptr cupU capU (W := W ⊗ obj δ n) (W' := W'' ⊗ obj δ n) (g ≫ f ▷ obj δ (n + 1))) = _
    rw [e]
    refine (congrArg (ptrN n) (ptr_comp_right cupU capU g (f ▷ obj δ n))).trans ?_
    exact ptrN_right f n _

/-- Closing `x + y` strands is closing `y`, then `x`. -/
theorem ptrN_add {W W' : TLCat K δ} (x : ℕ) : ∀ (y : ℕ) (g : W ⊗ (obj δ x ⊗ obj δ y) ⟶ W' ⊗ (obj δ x ⊗ obj δ y)),
    ptrN (x + y) g = ptrN x (ptrN y ((α_ W (obj δ x) (obj δ y)).hom ≫ g ≫ (α_ W' (obj δ x) (obj δ y)).inv))
  | 0, g => by
    show ptrN x _ = ptrN x ((ρ_ (W ⊗ obj δ x)).inv ≫ ((α_ W (obj δ x) (𝟙_ _)).hom ≫ g ≫ (α_ W' (obj δ x) (𝟙_ _)).inv) ≫
      (ρ_ (W' ⊗ obj δ x)).hom)
    congr 1
    have h1 : (ρ_ (W ⊗ obj δ x)).inv ≫ (α_ W (obj δ x) (𝟙_ _)).hom = W ◁ (ρ_ (obj δ x)).inv := by simp
    have h2 : (α_ W' (obj δ x) (𝟙_ _)).inv ≫ (ρ_ (W' ⊗ obj δ x)).hom = W' ◁ (ρ_ (obj δ x)).hom := by simp
    simp only [Category.assoc]
    rw [h2, reassoc_of% h1, rho_inv, rho_hom]
    erw [MonoidalCategory.whiskerLeft_id, MonoidalCategory.whiskerLeft_id, Category.id_comp, Category.comp_id]
  | y + 1, g => by
    have h : ∀ V : TLCat K δ, (α_ V (obj δ x) (obj δ y ⊗ obj δ 1)).hom =
        ((α_ V (obj δ x) (obj δ y)).hom ▷ obj δ 1 : ((V ⊗ obj δ x) ⊗ obj δ y) ⊗ obj δ 1 ⟶ (V ⊗ (obj δ x ⊗ obj δ y)) ⊗ obj δ 1) := by
      intro V
      have p := MonoidalCategory.pentagon V (obj δ x) (obj δ y) (obj δ 1)
      rw [assoc_one_hom, assoc_one_hom, assoc_one_hom] at p
      erw [MonoidalCategory.whiskerLeft_id, Category.comp_id, Category.comp_id, Category.id_comp] at p
      exact p.symm
    have h' : ∀ V : TLCat K δ, (α_ V (obj δ x) (obj δ y ⊗ obj δ 1)).inv =
        ((α_ V (obj δ x) (obj δ y)).inv ▷ obj δ 1 : (V ⊗ (obj δ x ⊗ obj δ y)) ⊗ obj δ 1 ⟶ ((V ⊗ obj δ x) ⊗ obj δ y) ⊗ obj δ 1) := by
      intro V
      rw [← cancel_epi (α_ V (obj δ x) (obj δ y ⊗ obj δ 1)).hom, Iso.hom_inv_id, h V]
      exact (hom_inv_whiskerRight (α_ V (obj δ x) (obj δ y)) (obj δ 1)).symm
    have k := ptr_assoc_step (W := W) (W' := W') (X := obj δ x) (Y := obj δ y) cupU capU g
    show ptrN (x + y) (ptr cupU capU (W := W ⊗ (obj δ x ⊗ obj δ y)) (W' := W' ⊗ (obj δ x ⊗ obj δ y)) g) =
      ptrN x (ptrN y (ptr cupU capU (W := (W ⊗ obj δ x) ⊗ obj δ y) (W' := (W' ⊗ obj δ x) ⊗ obj δ y)
        ((α_ W (obj δ x) (obj δ y ⊗ obj δ 1)).hom ≫ g ≫ (α_ W' (obj δ x) (obj δ y ⊗ obj δ 1)).inv)))
    rw [h W, h' W']
    refine (ptrN_add x y _).trans ?_
    exact congrArg (fun z => ptrN x (ptrN y z)) k.symm

/-- Closing strands sends zero to zero. -/
private theorem ptrN_zero_map : ∀ {W W' : TLCat K δ} (n : ℕ), ptrN n (0 : W ⊗ obj δ n ⟶ W' ⊗ obj δ n) = 0 := by
  intro W W' n
  have := ptrN_left (0 : W ⟶ W') n (0 : W' ⊗ obj δ n ⟶ W' ⊗ obj δ n)
  rwa [Limits.comp_zero, Limits.zero_comp] at this

/-- Closing strands is additive. -/
private theorem ptrN_add_map : ∀ {W W' : TLCat K δ} (n : ℕ) (g h : W ⊗ obj δ n ⟶ W' ⊗ obj δ n), ptrN n (g + h) = ptrN n g + ptrN n h := by
  intro W W' n
  induction n with
  | zero => intro g h; exact (congrArg _ (Preadditive.add_comp _ _ _ _ _ _)).trans (Preadditive.comp_add _ _ _ _ _ _)
  | succ n ih =>
    intro g h
    refine (congrArg (ptrN n) ?_).trans (ih _ _)
    show ptr cupU capU (W := W ⊗ obj δ n) (W' := W' ⊗ obj δ n) (g + h) = _
    unfold ptr
    simp only [monoidalComp, MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp, Preadditive.comp_add]

/-- Closing strands commutes with scalars. -/
private theorem ptrN_smul_map : ∀ {W W' : TLCat K δ} (n : ℕ) (c : K) (g : W ⊗ obj δ n ⟶ W' ⊗ obj δ n), ptrN n (c • g) = c • ptrN n g := by
  intro W W' n
  induction n with
  | zero => intro c g; exact (congrArg _ (Linear.smul_comp _ _ _ _ _ _)).trans (Linear.comp_smul _ _ _ _ _ _)
  | succ n ih =>
    intro c g
    refine (congrArg (ptrN n) ?_).trans (ih _ _)
    show ptr cupU capU (W := W ⊗ obj δ n) (W' := W' ⊗ obj δ n) (c • g) = _
    unfold ptr
    simp only [monoidalComp, MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul]

/-- The cup slides around the closed strands. -/
private theorem ptrN_comm_cup {W W' : TLCat K δ} (g : W ⊗ (obj δ 1 ⊗ obj δ 1) ⟶ W' ⊗ 𝟙_ (TLCat K δ)) :
    ptrN 0 (W ◁ cupU ≫ g : W ⊗ 𝟙_ (TLCat K δ) ⟶ W' ⊗ 𝟙_ (TLCat K δ)) =
      ptrN 2 (g ≫ W' ◁ cupU : W ⊗ (obj δ 1 ⊗ obj δ 1) ⟶ W' ⊗ (obj δ 1 ⊗ obj δ 1)) := by
  have h := ptr_ptr_cup (W := W) (W' := W') (zag (K := K) (δ := δ)) g
  rw [assoc_hom_comp] at h
  have h' : ptr cupU capU (ptr cupU capU (W := W ⊗ obj δ 1) (W' := W' ⊗ obj δ 1)
      (g ≫ W' ◁ cupU : W ⊗ (obj δ 1 ⊗ obj δ 1) ⟶ W' ⊗ (obj δ 1 ⊗ obj δ 1))) =
      (ρ_ W).inv ≫ (W ◁ cupU ≫ g) ≫ (ρ_ W').hom := by
    refine Eq.trans ?_ (h.trans ?_)
    · exact congrArg (fun z => ptr cupU capU (W := W) (W' := W') (ptr cupU capU (W := W ⊗ obj δ 1) (W' := W' ⊗ obj δ 1) (g ≫ z)))
        (comp_assoc_inv (W' ◁ cupU)).symm
    · rw [Category.assoc]
  refine h'.symm.trans ?_
  show _ = (ρ_ W).inv ≫ ptr cupU capU (ptr cupU capU (W := W ⊗ obj δ 1) (W' := W' ⊗ obj δ 1)
      (g ≫ W' ◁ cupU : W ⊗ (obj δ 1 ⊗ obj δ 1) ⟶ W' ⊗ (obj δ 1 ⊗ obj δ 1))) ≫ (ρ_ W').hom
  rw [rho_inv, rho_hom]
  exact ((Category.id_comp _).trans (Category.comp_id _)).symm

/-- The cap slides around the closed strands. -/
private theorem ptrN_comm_cap {W W' : TLCat K δ} (g : W ⊗ 𝟙_ (TLCat K δ) ⟶ W' ⊗ (obj δ 1 ⊗ obj δ 1)) :
    ptrN 2 (W ◁ capU ≫ g : W ⊗ (obj δ 1 ⊗ obj δ 1) ⟶ W' ⊗ (obj δ 1 ⊗ obj δ 1)) =
      ptrN 0 (g ≫ W' ◁ capU : W ⊗ 𝟙_ (TLCat K δ) ⟶ W' ⊗ 𝟙_ (TLCat K δ)) := by
  have h := ptr_ptr_cap (I := obj δ 1) (η := cupU) (ε := capU) (W := W) (W' := W')
    (zigOf (obj δ 1) (obj δ 1)) g
  rw [assoc_hom_comp] at h
  have h' : ptr cupU capU (ptr cupU capU (W := W ⊗ obj δ 1) (W' := W' ⊗ obj δ 1)
      (W ◁ capU ≫ g : W ⊗ (obj δ 1 ⊗ obj δ 1) ⟶ W' ⊗ (obj δ 1 ⊗ obj δ 1))) =
      (ρ_ W).inv ≫ (g ≫ W' ◁ capU) ≫ (ρ_ W').hom := by
    refine Eq.trans ?_ (h.trans ?_)
    · exact congrArg (fun z => ptr cupU capU (W := W) (W' := W') (ptr cupU capU (W := W ⊗ obj δ 1) (W' := W' ⊗ obj δ 1) (W ◁ capU ≫ z)))
        (comp_assoc_inv g).symm
    · rw [Category.assoc]
  refine Eq.trans ?_ h'
  show (ρ_ W).inv ≫ ptr cupU capU (ptr cupU capU (W := W ⊗ obj δ 1) (W' := W' ⊗ obj δ 1)
      (W ◁ capU ≫ g : W ⊗ (obj δ 1 ⊗ obj δ 1) ⟶ W' ⊗ (obj δ 1 ⊗ obj δ 1))) ≫ (ρ_ W').hom = _
  rw [rho_inv, rho_hom]
  exact (Category.id_comp _).trans (Category.comp_id _)

/-- **The generators slide around the closed strands.** -/
theorem ptrN_comm {X Y : TLCat K δ} (f : X ⟶ Y) : ∀ {W W' : TLCat K δ} (g : W ⊗ Y ⟶ W' ⊗ X),
    ptrN X.n (W ◁ f ≫ g) = ptrN Y.n (g ≫ W' ◁ f) := by
  intro W W' g
  refine generated (P := fun {X Y} f => ∀ (W W' : TLCat K δ) (g : W ⊗ Y ⟶ W' ⊗ X),
    ptrN X.n (W ◁ f ≫ g) = ptrN Y.n (g ≫ W' ◁ f)) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ f W W' g <;> clear g W W'
  · intro X Y Z f g hf hg W W' h
    rw [MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_comp, Category.assoc, hf, Category.assoc, hg,
      Category.assoc]
  · intro X W W' g; simp
  · intro X Y f g hf hg W W' h
    rw [MonoidalPreadditive.whiskerLeft_add, MonoidalPreadditive.whiskerLeft_add, Preadditive.add_comp,
      Preadditive.comp_add]
    exact (ptrN_add_map _ _ _).trans ((congrArg₂ (· + ·) (hf _ _ h) (hg _ _ h)).trans (ptrN_add_map _ _ _).symm)
  · intro X Y r f hf W W' h
    rw [MonoidalLinear.whiskerLeft_smul, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul]
    exact (ptrN_smul_map _ _ _).trans ((congrArg (r • ·) (hf _ _ h)).trans (ptrN_smul_map _ _ _).symm)
  · intro X Y W W' g
    rw [MonoidalPreadditive.whiskerLeft_zero, MonoidalPreadditive.whiskerLeft_zero, Limits.zero_comp, Limits.comp_zero]
    exact (ptrN_zero_map _).trans (ptrN_zero_map _).symm
  · -- one object on the right
    intro X Y f V hf W W' g
    refine (ptrN_add X.n V.n _).trans (Eq.trans ?_ (ptrN_add Y.n V.n _).symm)
    have e1 : (α_ W X V).hom ≫ (W ◁ f ▷ V ≫ g) ≫ (α_ W' X V).inv =
        (W ◁ f) ▷ V ≫ (α_ W Y V).hom ≫ g ≫ (α_ W' X V).inv := by simp
    have e2 : (α_ W Y V).hom ≫ (g ≫ W' ◁ f ▷ V) ≫ (α_ W' Y V).inv =
        ((α_ W Y V).hom ≫ g ≫ (α_ W' X V).inv) ≫ (W' ◁ f) ▷ V := by simp
    refine (congrArg (fun z => ptrN X.n (ptrN V.n z)) e1).trans (Eq.trans ?_ (congrArg (fun z => ptrN Y.n (ptrN V.n z)) e2).symm)
    refine (congrArg (ptrN X.n) (ptrN_left (W ◁ f) V.n _)).trans (Eq.trans ?_ (congrArg (ptrN Y.n) (ptrN_right (W' ◁ f) V.n _)).symm)
    exact hf _ _ _
  · -- one object on the left
    intro X Y f V hf W W' g
    refine (ptrN_add V.n X.n _).trans (Eq.trans ?_ (ptrN_add V.n Y.n _).symm)
    have e1 : (α_ W V X).hom ≫ (W ◁ V ◁ f ≫ g) ≫ (α_ W' V X).inv =
        (W ⊗ V) ◁ f ≫ (α_ W V Y).hom ≫ g ≫ (α_ W' V X).inv := by simp
    have e2 : (α_ W V Y).hom ≫ (g ≫ W' ◁ V ◁ f) ≫ (α_ W' V Y).inv =
        ((α_ W V Y).hom ≫ g ≫ (α_ W' V X).inv) ≫ (W' ⊗ V) ◁ f := by simp
    refine (congrArg (fun z => ptrN V.n (ptrN X.n z)) e1).trans (Eq.trans ?_ (congrArg (fun z => ptrN V.n (ptrN Y.n z)) e2).symm)
    exact congrArg (ptrN V.n) (hf _ _ _)
  · intro W W' g; exact ptrN_comm_cup g
  · intro W W' g; exact ptrN_comm_cap g

/-- `closure` is the closing of all strands. -/
theorem closure_eq_ptrN : ∀ (n : ℕ) (f : obj δ n ⟶ obj δ n), closure n f =
    (ptrN n ((λ_ (obj δ n)).hom ≫ f ≫ (λ_ (obj δ n)).inv : 𝟙_ _ ⊗ obj δ n ⟶ 𝟙_ _ ⊗ obj δ n) : obj δ 0 ⟶ obj δ 0) (TLDiagram.id 0)
  | 0, f => by
    have h : (ρ_ (𝟙_ (TLCat K δ))).inv ≫ ((λ_ (𝟙_ _)).hom ≫ f ≫ (λ_ (𝟙_ _)).inv) ≫ (ρ_ (𝟙_ _)).hom = f := by
      rw [← unitors_equal, ← unitors_inv_equal]; simp
    exact (congrFun h _).symm
  | n + 1, f => by
    have hl : (λ_ (obj δ n ⊗ obj δ 1)).hom = ((λ_ (obj δ n)).hom ▷ obj δ 1 : (𝟙_ _ ⊗ obj δ n) ⊗ obj δ 1 ⟶ obj δ n ⊗ obj δ 1) := by
      rw [leftUnitor_tensor_hom, assoc_inv_comp]
    have hl' : (λ_ (obj δ n ⊗ obj δ 1)).inv = ((λ_ (obj δ n)).inv ▷ obj δ 1 : obj δ n ⊗ obj δ 1 ⟶ (𝟙_ _ ⊗ obj δ n) ⊗ obj δ 1) := by
      rw [leftUnitor_tensor_inv, comp_assoc_hom]
    show closure n (closeLast n f) = (ptrN n (ptr cupU capU (W := 𝟙_ _ ⊗ obj δ n) (W' := 𝟙_ _ ⊗ obj δ n)
      ((λ_ (obj δ n ⊗ obj δ 1)).hom ≫ f ≫ (λ_ (obj δ n ⊗ obj δ 1)).inv)) : obj δ 0 ⟶ obj δ 0) (TLDiagram.id 0)
    rw [closure_eq_ptrN n, closeLast_eq, hl, hl']
    refine congrFun (congrArg (ptrN n) ?_) _
    refine Eq.trans ?_ (ptr_comp_left cupU capU (λ_ (obj δ n)).hom _).symm
    exact congrArg _ (ptr_comp_right cupU capU f (λ_ (obj δ n)).inv).symm

/-- **Closing the strands is a trace.** -/
theorem closure_comm {n m : ℕ} (f : obj δ n ⟶ obj δ m) (g : obj δ m ⟶ obj δ n) : closure n (f ≫ g) = closure m (g ≫ f) := by
  rw [closure_eq_ptrN, closure_eq_ptrN]
  have h := ptrN_comm f (W := 𝟙_ _) (W' := 𝟙_ _) ((λ_ (obj δ m)).hom ≫ g ≫ (λ_ (obj δ n)).inv)
  have e1 : (λ_ (obj δ n)).hom ≫ (f ≫ g) ≫ (λ_ (obj δ n)).inv = 𝟙_ _ ◁ f ≫ (λ_ (obj δ m)).hom ≫ g ≫ (λ_ (obj δ n)).inv := by simp
  have e2 : (λ_ (obj δ m)).hom ≫ (g ≫ f) ≫ (λ_ (obj δ m)).inv = ((λ_ (obj δ m)).hom ≫ g ≫ (λ_ (obj δ n)).inv) ≫ 𝟙_ _ ◁ f := by simp
  rw [e1, e2]
  exact congrFun h _

variable (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

theorem closure_borBraid_cyclic (l m n : ℕ) :
    closure (l + m + n) (borBraid A hδ l m n) = closure (m + n + l) (borBraid A hδ m n l) := by
  refine (closure_comm (n := l + m + n) (m := m + n + l) (borStep A hδ (obj δ l) (obj δ m) (obj δ n))
    (borStep A hδ (obj δ m) (obj δ n) (obj δ l) ≫ borStep A hδ (obj δ n) (obj δ l) (obj δ m))).trans ?_
  exact congrArg _ (Category.assoc _ _ _)

/-- **The coloured Borromean rings do not change under a cyclic permutation of the colours.** -/
theorem bor_cyclic (p r s : K[X]) : bor A hδ p r s = bor A hδ r s p := by
  unfold bor Polynomial.sum
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun n _ => Finset.sum_congr rfl fun l _ => ?_
  beta_reduce
  rw [closure_borBraid_cyclic]; ring

theorem natDegree_habR_le (n : ℕ) : (habR A n).natDegree ≤ n := by
  unfold habR
  refine (natDegree_prod_le _ _).trans ((Finset.sum_le_sum fun i _ => (natDegree_add_C.trans_le natDegree_X_le : (X + C (aSum A (2 * i + 1))).natDegree ≤ 1)).trans ?_)
  simp

/-- **`⟨R_l, R_m, R_n⟩ = 0` unless `l = m = n`.** -/
theorem bor_eq_zero {l m n : ℕ} (h : ¬ (l = m ∧ m = n)) : bor A hδ (habR A l) (habR A m) (habR A n) = 0 := by
  have hd := natDegree_habR_le (K := K) A
  rcases (by omega : m < n ∨ n < l ∨ l < m) with h1 | h1 | h1
  · exact bor_eq_zero_of_lt A hδ _ _ ((hd m).trans_lt h1)
  · rw [bor_cyclic]; exact bor_eq_zero_of_lt A hδ _ _ ((hd n).trans_lt h1)
  · rw [bor_cyclic, bor_cyclic]; exact bor_eq_zero_of_lt A hδ _ _ ((hd l).trans_lt h1)

end QOU.HeckeTemperleyLieb.TLRect
