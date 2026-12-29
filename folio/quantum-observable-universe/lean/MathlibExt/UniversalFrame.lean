import MathlibExt.TimeSymmetricPairing

/-!
# The universal frame of a braided category

A frame `X ⟶ A ⊗ X` is universal if every natural family `B ⊗ X ⟶ D ⊗ X` comes from exactly one map `B ⊗ A ⟶ D`.
Then the operations of `A` are determined (`existsUnique_comon`, `existsUnique_two`), two time operators agree on `A`
(`time_unique`), and for every functional `f` exchanging the factors of `f(ab)` costs one turn of time
(`exchange_right`, `exchange`).

For the category of modules or comodules such an object is the coend `∫ X ⊗ Xᵛ` of S. Majid [majid1995] and
V. Lyubashenko [lyubashenko1995]. Neither duals nor linearity are used here.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace MathlibExt.UniversalFrame

universe v u
variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] {A : C}

variable (A) in
omit [BraidedCategory C] in
/-- A **frame**: maps `X ⟶ A ⊗ X`, natural in `X`. -/
@[ext] structure Frame where
  /-- The map of an object. -/
  app : ∀ X : C, X ⟶ A ⊗ X
  nat : ∀ {X Y : C} (f : X ⟶ Y), f ≫ app Y = app X ≫ A ◁ f

/-- The family `B ⊗ X ⟶ B ⊗ (A ⊗ X) ⟶ D ⊗ X` of a map `g : B ⊗ A ⟶ D`. -/
def see (δ : Frame A) {B D : C} (g : B ⊗ A ⟶ D) (X : C) : B ⊗ X ⟶ D ⊗ X :=
  B ◁ δ.app X ≫ (α_ B A X).inv ≫ g ▷ X

/-- A frame `X ⟶ A ⊗ X` is **universal** if every natural family `B ⊗ X ⟶ D ⊗ X` comes from exactly one map
`B ⊗ A ⟶ D`. -/
def Universal (δ : Frame A) : Prop :=
  ∀ {B D : C} (φ : ∀ X : C, B ⊗ X ⟶ D ⊗ X), (∀ {X Y : C} (f : X ⟶ Y), B ◁ f ≫ φ Y = φ X ≫ D ◁ f) →
    ∃! g : B ⊗ A ⟶ D, ∀ X, see δ g X = φ X

variable {δ : Frame A}

omit [BraidedCategory C] in
theorem frame_nat {X Y : C} (f : X ⟶ Y) : f ≫ δ.app Y = δ.app X ≫ A ◁ f := δ.nat f

omit [BraidedCategory C] in
theorem see_nat {B D : C} (g : B ⊗ A ⟶ D) {X Y : C} (f : X ⟶ Y) : B ◁ f ≫ see δ g Y = see δ g X ≫ D ◁ f := by
  simp only [see, Category.assoc, ← whisker_exchange, ← MonoidalCategory.whiskerLeft_comp_assoc, frame_nat]
  simp

omit [BraidedCategory C] in
theorem Universal.ext (h : Universal δ) {B D : C} {g g' : B ⊗ A ⟶ D} (e : ∀ X, see δ g X = see δ g' X) :
    g = g' := by
  obtain ⟨_, _, hu⟩ := h (B := B) (D := D) (see δ g) (fun f => see_nat g f)
  exact (hu g fun _ => rfl).trans (hu g' fun X => (e X).symm).symm

/-- The natural endomorphism of a functional `f : A ⟶ 𝟙`. -/
def endo (δ : Frame A) (f : A ⟶ 𝟙_ C) (X : C) : X ⟶ X := δ.app X ≫ f ▷ X ≫ (λ_ X).hom

omit [BraidedCategory C] in
theorem endo_nat (f : A ⟶ 𝟙_ C) {X Y : C} (g : X ⟶ Y) : g ≫ endo δ f Y = endo δ f X ≫ g := by
  simp only [endo, ← Category.assoc, frame_nat]
  simp [whisker_exchange_assoc]

/-- The action `A ⊗ X ⟶ X` of a pairing. -/
def act (δ : Frame A) (p : A ⊗ A ⟶ 𝟙_ C) (X : C) : A ⊗ X ⟶ X := see δ p X ≫ (λ_ X).hom

omit [BraidedCategory C] in
theorem act_nat (p : A ⊗ A ⟶ 𝟙_ C) {X Y : C} (f : X ⟶ Y) : A ◁ f ≫ act δ p Y = act δ p X ≫ f := by
  simp only [act, ← Category.assoc, see_nat]
  simp

/-- What two objects see of a map `A ⊗ A ⟶ 𝟙`. -/
def two (δ : Frame A) (q : A ⊗ A ⟶ 𝟙_ C) (X Y : C) : X ⊗ Y ⟶ X ⊗ Y :=
  (δ.app X ⊗ₘ δ.app Y) ≫ tensorμ A X A Y ≫ q ▷ (X ⊗ Y) ≫ (λ_ _).hom

/-- The second object may be seen first. -/
theorem two_eq (q : A ⊗ A ⟶ 𝟙_ C) (X Y : C) : two δ q X Y =
    X ◁ δ.app Y ≫ (α_ X A Y).inv ≫ ((β_ X A).hom ≫ act δ ((β_ A A).inv ≫ q) X) ▷ Y := by
  have h : (β_ X A).hom ≫ A ◁ δ.app X = δ.app X ▷ A ≫ (α_ A X A).hom ≫ A ◁ (β_ X A).hom ≫ (α_ A A X).inv ≫
      (β_ A A).hom ▷ X ≫ (α_ A A X).hom := by
    rw [← BraidedCategory.braiding_naturality_left, BraidedCategory.braiding_tensor_left_hom]
  have h' : (β_ X A).hom ≫ act δ ((β_ A A).inv ≫ q) X =
      δ.app X ▷ A ≫ (α_ A X A).hom ≫ A ◁ (β_ X A).hom ≫ (α_ A A X).inv ≫ q ▷ X ≫ (λ_ X).hom := by
    simp only [act, see, Category.assoc]
    rw [reassoc_of% h]
    simp
  rw [h']
  simp only [two, tensorμ, tensorHom_def', Category.assoc]
  monoidal

theorem two_ext (h : Universal δ) {q q' : A ⊗ A ⟶ 𝟙_ C} (e : ∀ X Y, two δ q X Y = two δ q' X Y) : q = q' := by
  rw [← cancel_epi (β_ A A).inv]
  refine h.ext fun X => ?_
  rw [← cancel_mono (λ_ X).hom, ← cancel_epi (β_ X A).hom]
  refine h.ext fun Y => ?_
  have := e X Y
  rwa [two_eq, two_eq] at this

section Time

variable [BalancedCategory C]

local notation "T" => BalancedCategory.twist

/-- An action is unchanged by one full turn of the acting copy around the object. -/
theorem act_turn (p : A ⊗ A ⟶ 𝟙_ C) (X : C) :
    (β_ A X).hom ≫ (β_ X A).hom ≫ T A ▷ X ≫ act δ p X = act δ p X := by
  rw [← cancel_mono (T X), Category.assoc, Category.assoc, Category.assoc, ← act_nat]
  have := BalancedCategory.twist_naturality (act δ p X)
  rw [BalancedCategory.twist_tensor] at this
  rw [tensorHom_def] at this
  simpa [act_nat] using this

variable [MonObj A]

/-- **Exchange is a theorem.** If the frame of `X ⊗ Y` is the product of the frames of `X` and `Y`, then for every
functional `f` the pairing `f(ab)` is unchanged when the factors are exchanged after one turn of the second. -/
theorem exchange_right (h : Universal δ)
    (hm : ∀ X Y, δ.app (X ⊗ Y) = (δ.app X ⊗ₘ δ.app Y) ≫ tensorμ A X A Y ≫ MonObj.mul (X := A) ▷ (X ⊗ Y))
    (f : A ⟶ 𝟙_ C) :
    A ◁ T A ≫ (β_ A A).hom ≫ MonObj.mul (X := A) ≫ f = MonObj.mul (X := A) ≫ f := by
  set p := MonObj.mul (X := A) ≫ f with hp
  have h1 : ∀ X Y, two δ p X Y = endo δ f (X ⊗ Y) := fun X Y => by
    simp [two, endo, hm, hp]
  have key : ∀ X Y, endo δ f (X ⊗ Y) =
      X ◁ δ.app Y ≫ (α_ X A Y).inv ≫ ((β_ A X).inv ≫ act δ p X) ▷ Y := fun X Y => by
    have h2 : endo δ f (X ⊗ Y) = (β_ Y X).inv ≫ endo δ f (Y ⊗ X) ≫ (β_ Y X).hom := by
      rw [← endo_nat, Iso.inv_hom_id_assoc]
    rw [h2, ← h1]
    have h3 : (δ.app Y ⊗ₘ δ.app X) ≫ tensorμ A Y A X = δ.app Y ▷ X ≫ (α_ A Y X).hom ≫ A ◁ (β_ Y X).hom ≫
        A ◁ (δ.app X ▷ Y) ≫ A ◁ (α_ A X Y).hom ≫ A ◁ A ◁ (β_ Y X).inv ≫ (α_ A A (Y ⊗ X)).inv := by
      have : Y ◁ δ.app X ≫ (α_ Y A X).inv ≫ (β_ Y A).hom ▷ X ≫ (α_ A Y X).hom =
          (β_ Y X).hom ≫ δ.app X ▷ Y ≫ (α_ A X Y).hom ≫ A ◁ (β_ Y X).inv := by
        rw [← BraidedCategory.braiding_naturality_right_assoc, BraidedCategory.braiding_tensor_right_hom]
        simp
      simp only [← MonoidalCategory.whiskerLeft_comp_assoc, ← this]
      simp only [tensorμ, tensorHom_def, Category.assoc]
      monoidal
    have h4 : (β_ Y X).inv ≫ δ.app Y ▷ X ≫ (α_ A Y X).hom ≫ A ◁ (β_ Y X).hom =
        X ◁ δ.app Y ≫ (α_ X A Y).inv ≫ (β_ A X).inv ▷ Y ≫ (α_ A X Y).hom := by
      rw [Iso.inv_comp_eq, ← BraidedCategory.braiding_naturality_left_assoc, BraidedCategory.braiding_tensor_left_hom]
      simp
    rw [two, ← Category.assoc (δ.app Y ⊗ₘ δ.app X), h3]
    simp only [Category.assoc]
    rw [reassoc_of% h4]
    simp only [act, see, comp_whiskerRight, Category.assoc]
    have h5 : A ◁ A ◁ (β_ Y X).inv ≫ (α_ A A (Y ⊗ X)).inv ≫ p ▷ (Y ⊗ X) ≫ (λ_ (Y ⊗ X)).hom ≫ (β_ Y X).hom =
        (α_ A A (X ⊗ Y)).inv ≫ p ▷ (X ⊗ Y) ≫ (λ_ (X ⊗ Y)).hom := by
      rw [← leftUnitor_naturality, ← whisker_exchange_assoc]
      simp
    rw [h5]
    monoidal
  refine two_ext h fun X Y => ?_
  rw [h1, key, two_eq]
  have h6 : (β_ A A).inv ≫ A ◁ T A ≫ (β_ A A).hom ≫ p = T A ▷ A ≫ p := by
    rw [BraidedCategory.braiding_naturality_right_assoc, Iso.inv_hom_id_assoc]
  have h7 : act δ (T A ▷ A ≫ p) X = T A ▷ X ≫ act δ p X := by
    simp only [act, see, Category.assoc]
    rw [← whisker_exchange_assoc]
    simp
  rw [h6, h7]
  congr 3
  rw [Iso.eq_inv_comp, act_turn]

/-- If time can be moved across the pairing `f(ab)`, both rules that tie the integral to time hold. -/
theorem exchange (h : Universal δ)
    (hm : ∀ X Y, δ.app (X ⊗ Y) = (δ.app X ⊗ₘ δ.app Y) ≫ tensorμ A X A Y ≫ MonObj.mul (X := A) ▷ (X ⊗ Y))
    {f : A ⟶ 𝟙_ C} (hs : TimeSymmetric.SelfAdjoint (MonObj.mul (X := A) ≫ f)) :
    TimeSymmetric.Exchange (MonObj.mul (X := A) ≫ f) := by
  have h1 := exchange_right h hm f
  unfold TimeSymmetric.SelfAdjoint at hs
  unfold TimeSymmetric.Exchange
  rw [BraidedCategory.braiding_naturality_left_assoc, ← hs, ← BraidedCategory.braiding_naturality_right_assoc, h1]

end Time

/-! ## What the universal property gives -/

section One

omit [BraidedCategory C] in
/-- Natural families `X ⟶ D ⊗ X` are the maps `A ⟶ D`. -/
theorem Universal.existsUnique_one (h : Universal δ) {D : C} (φ : ∀ X : C, X ⟶ D ⊗ X)
    (hφ : ∀ {X Y : C} (f : X ⟶ Y), f ≫ φ Y = φ X ≫ D ◁ f) : ∃! g : A ⟶ D, ∀ X, δ.app X ≫ g ▷ X = φ X := by
  have hs : ∀ (g : A ⟶ D) (X : C), see δ ((λ_ A).hom ≫ g) X = (λ_ X).hom ≫ δ.app X ≫ g ▷ X := fun g X => by
    simp [see]
  obtain ⟨g, hg, hu⟩ := h (B := 𝟙_ C) (fun X => (λ_ X).hom ≫ φ X) fun f => by
    rw [leftUnitor_naturality_assoc, hφ, Category.assoc]
  refine ⟨(λ_ A).inv ≫ g, fun X => ?_, fun g' hg' => ?_⟩
  · have := hs ((λ_ A).inv ≫ g) X
    rw [Iso.hom_inv_id_assoc, hg] at this
    exact ((cancel_epi _).1 this).symm
  · rw [Iso.eq_inv_comp]
    exact hu _ fun X => by rw [hs, hg']

omit [BraidedCategory C] in
theorem Universal.ext_one (h : Universal δ) {D : C} {g g' : A ⟶ D}
    (e : ∀ X, δ.app X ≫ g ▷ X = δ.app X ≫ g' ▷ X) : g = g' := by
  obtain ⟨_, _, hu⟩ := h.existsUnique_one (fun X => δ.app X ≫ g ▷ X) fun f => by
    rw [← Category.assoc, frame_nat, Category.assoc, Category.assoc, whisker_exchange]
  exact (hu g fun _ => rfl).trans (hu g' fun X => (e X).symm).symm

omit [BraidedCategory C] in
/-- **Functionals are the processes every object has.** Natural families `X ⟶ X` are the maps `A ⟶ 𝟙`. -/
theorem Universal.existsUnique_functional (h : Universal δ) (c : ∀ X : C, X ⟶ X)
    (hc : ∀ {X Y : C} (f : X ⟶ Y), f ≫ c Y = c X ≫ f) : ∃! f : A ⟶ 𝟙_ C, ∀ X, endo δ f X = c X := by
  obtain ⟨g, hg, hu⟩ := h.existsUnique_one (fun X => c X ≫ (λ_ X).inv) fun f => by
    rw [← Category.assoc, hc, Category.assoc, Category.assoc, leftUnitor_inv_naturality]
  refine ⟨g, fun X => ?_, fun g' hg' => hu g' fun X => ?_⟩
  · rw [endo, reassoc_of% hg X]; simp
  · rw [← hg' X, endo]; simp

omit [BraidedCategory C] in
/-- **The coproduct and the counit are determined**, and they form a comonoid. -/
theorem Universal.existsUnique_comon (h : Universal δ) : ∃! c : ComonObj A,
    (∀ X, δ.app X ≫ A ◁ δ.app X = δ.app X ≫ c.comul ▷ X ≫ (α_ A A X).hom) ∧
      ∀ X, δ.app X ≫ c.counit ▷ X ≫ (λ_ X).hom = 𝟙 X := by
  obtain ⟨d, hd, hdu⟩ := h.existsUnique_one (fun X => δ.app X ≫ A ◁ δ.app X ≫ (α_ A A X).inv) fun f => by
    rw [← Category.assoc, frame_nat, Category.assoc, ← MonoidalCategory.whiskerLeft_comp_assoc, frame_nat]
    simp
  obtain ⟨e, he, heu⟩ := h.existsUnique_functional (fun X => 𝟙 X) fun f => by simp
  have hd' : ∀ X, δ.app X ≫ A ◁ δ.app X = δ.app X ≫ d ▷ X ≫ (α_ A A X).hom := fun X => by
    rw [reassoc_of% hd X]; simp
  have he' : ∀ X, δ.app X ≫ e ▷ X ≫ (λ_ X).hom = 𝟙 X := he
  have he'' : ∀ X, δ.app X ≫ e ▷ X = (λ_ X).inv := fun X => by
    rw [← cancel_mono (λ_ X).hom, Category.assoc, he']; simp
  refine ⟨{ counit := e, comul := d, counit_comul := ?_, comul_counit := ?_, comul_assoc := ?_ }, ⟨hd', he'⟩, ?_⟩
  · refine h.ext_one fun X => ?_
    rw [comp_whiskerRight, reassoc_of% hd X]
    have : (α_ A A X).inv ≫ e ▷ A ▷ X = e ▷ (A ⊗ X) ≫ (α_ (𝟙_ C) A X).inv := by simp
    rw [this, whisker_exchange_assoc, reassoc_of% he'' X]
    simp
  · refine h.ext_one fun X => ?_
    rw [comp_whiskerRight, reassoc_of% hd X]
    have : (α_ A A X).inv ≫ (A ◁ e) ▷ X = A ◁ (e ▷ X) ≫ (α_ A (𝟙_ C) X).inv := by simp
    rw [this, ← MonoidalCategory.whiskerLeft_comp_assoc, he'' X]
    simp
  · refine h.ext_one fun X => ?_
    simp only [comp_whiskerRight]
    rw [reassoc_of% hd X, reassoc_of% hd X]
    have h1 : (α_ A A X).inv ≫ d ▷ A ▷ X = d ▷ (A ⊗ X) ≫ (α_ (A ⊗ A) A X).inv := by simp
    have h2 : (α_ A A X).inv ≫ (A ◁ d) ▷ X = A ◁ (d ▷ X) ≫ (α_ A (A ⊗ A) X).inv := by simp
    rw [h2, ← MonoidalCategory.whiskerLeft_comp_assoc, hd X, reassoc_of% h1, whisker_exchange_assoc, reassoc_of% hd X]
    simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
    monoidal
  · rintro ⟨e₂, d₂, _, _, _⟩ ⟨h1, h2⟩
    have hd₂ : d₂ = d := hdu d₂ fun X => by rw [reassoc_of% h1 X]; simp
    have he₂ : e₂ = e := heu e₂ h2
    subst hd₂; subst he₂; rfl

/-- The coproduct and the counit are the only maps with these two laws. -/
theorem Universal.exists_comon (h : Universal δ) : ∃ c : ComonObj A,
    ((∀ X, δ.app X ≫ A ◁ δ.app X = δ.app X ≫ c.comul ▷ X ≫ (α_ A A X).hom) ∧
      ∀ d : A ⟶ A ⊗ A, (∀ X, δ.app X ≫ A ◁ δ.app X = δ.app X ≫ d ▷ X ≫ (α_ A A X).hom) → d = c.comul) ∧
    (∀ X, δ.app X ≫ c.counit ▷ X ≫ (λ_ X).hom = 𝟙 X) ∧
      ∀ e : A ⟶ 𝟙_ C, (∀ X, δ.app X ≫ e ▷ X ≫ (λ_ X).hom = 𝟙 X) → e = c.counit := by
  obtain ⟨c, ⟨h1, h2⟩, -⟩ := h.existsUnique_comon
  refine ⟨c, ⟨h1, fun d hd => h.ext_one fun X => ?_⟩, h2, fun e he => h.ext_one fun X => ?_⟩
  · rw [← cancel_mono (α_ A A X).hom, Category.assoc, Category.assoc, ← hd, h1]
  · rw [← cancel_mono (λ_ X).hom, Category.assoc, Category.assoc, he, h2]

/-- **The product is determined**: natural families `X ⊗ Y ⟶ D ⊗ (X ⊗ Y)` are the maps `A ⊗ A ⟶ D`. -/
theorem Universal.existsUnique_two (h : Universal δ) {D : C} (φ : ∀ X Y : C, X ⊗ Y ⟶ D ⊗ (X ⊗ Y))
    (hφ : ∀ {X X' Y Y' : C} (f : X ⟶ X') (g : Y ⟶ Y'), (f ⊗ₘ g) ≫ φ X' Y' = φ X Y ≫ D ◁ (f ⊗ₘ g)) :
    ∃! q : A ⊗ A ⟶ D, ∀ X Y, (δ.app X ⊗ₘ δ.app Y) ≫ tensorμ A X A Y ≫ q ▷ (X ⊗ Y) = φ X Y := by
  have hr : ∀ (q : A ⊗ A ⟶ D) (X Y : C), (δ.app X ⊗ₘ δ.app Y) ≫ tensorμ A X A Y ≫ q ▷ (X ⊗ Y) =
      see δ ((β_ X A).hom ≫ see δ ((β_ A A).inv ≫ q) X) Y ≫ (α_ D X Y).hom := fun q X Y => by
    have h0 : (β_ X A).hom ≫ A ◁ δ.app X = δ.app X ▷ A ≫ (α_ A X A).hom ≫ A ◁ (β_ X A).hom ≫ (α_ A A X).inv ≫
        (β_ A A).hom ▷ X ≫ (α_ A A X).hom := by
      rw [← BraidedCategory.braiding_naturality_left, BraidedCategory.braiding_tensor_left_hom]
    have h' : (β_ X A).hom ≫ see δ ((β_ A A).inv ≫ q) X =
        δ.app X ▷ A ≫ (α_ A X A).hom ≫ A ◁ (β_ X A).hom ≫ (α_ A A X).inv ≫ q ▷ X := by
      simp only [see]
      rw [reassoc_of% h0]
      simp
    rw [h']
    simp only [see, tensorμ, tensorHom_def', Category.assoc]
    monoidal
  have hk : ∀ X, ∃! k : X ⊗ A ⟶ D ⊗ X, ∀ Y, see δ k Y = φ X Y ≫ (α_ D X Y).inv := fun X =>
    h (fun Y => φ X Y ≫ (α_ D X Y).inv) fun f => by
      have := hφ (𝟙 X) f
      rw [id_tensorHom] at this
      rw [reassoc_of% this]; simp
  choose k hk hku using hk
  have hkn : ∀ {X Y : C} (f : X ⟶ Y), f ▷ A ≫ k Y = k X ≫ D ◁ f := fun {X X'} f => h.ext fun Y => by
    have e1 : see δ (f ▷ A ≫ k X') Y = f ▷ Y ≫ see δ (k X') Y := by
      simp only [see]; rw [← whisker_exchange_assoc]; simp
    have e2 : see δ (k X ≫ D ◁ f) Y = see δ (k X) Y ≫ (D ◁ f) ▷ Y := by simp [see]
    have := hφ f (𝟙 Y)
    rw [tensorHom_id] at this
    rw [e1, e2, hk, hk, reassoc_of% this]; simp
  obtain ⟨g, hg, hgu⟩ := h (B := A) (fun X => (β_ X A).inv ≫ k X) fun {X Y} f => by
    rw [← cancel_epi (β_ X A).hom, ← BraidedCategory.braiding_naturality_left_assoc, Iso.hom_inv_id_assoc, hkn,
      Category.assoc, Iso.hom_inv_id_assoc]
  refine ⟨(β_ A A).hom ≫ g, fun X Y => ?_, fun q hq => ?_⟩
  · rw [hr, Iso.inv_hom_id_assoc, hg, Iso.hom_inv_id_assoc, hk]; simp
  · rw [← Iso.inv_comp_eq]
    refine hgu _ fun X => ?_
    rw [Iso.eq_inv_comp]
    refine hku X _ fun Y => ?_
    rw [Iso.eq_comp_inv, ← hr, hq]

end One

/-- **The time of the aether is determined**: two time operators of the category agree on `A`. -/
theorem Universal.time_unique (h : Universal δ) (T₁ T₂ : BalancedCategory C) :
    T₁.twist A = T₂.twist A := by
  have key : ∀ (T : BalancedCategory C) (X : C),
      δ.app X ≫ (@inv _ _ _ _ (T.twist A) (T.twist_isIso A)) ▷ X = δ.app X ≫ (β_ A X).hom ≫ (β_ X A).hom := by
    intro T X
    have := T.twist_isIso A
    have := T.twist_isIso X
    have h1 := T.twist_naturality (δ.app X)
    rw [T.twist_tensor, tensorHom_def, frame_nat] at h1
    rw [← cancel_mono (T.twist A ▷ X), ← cancel_mono (A ◁ T.twist X)]
    simp only [Category.assoc]
    rw [← comp_whiskerRight_assoc, IsIso.inv_hom_id, id_whiskerRight, Category.id_comp]
    exact h1
  have := T₁.twist_isIso A
  have := T₂.twist_isIso A
  exact (IsIso.inv_eq_inv).1 (h.ext_one fun X => (key T₁ X).trans (key T₂ X).symm)

omit [BraidedCategory C] in
/-- **The integral is the projection onto the vacuum channels.** A functional `f` is left invariant exactly when
the frame of every object is trivial on the image of the endomorphism of `f`. -/
theorem Universal.invariant_iff (h : Universal δ) {d : A ⟶ A ⊗ A} {u : 𝟙_ C ⟶ A}
    (hd : ∀ X, δ.app X ≫ A ◁ δ.app X = δ.app X ≫ d ▷ X ≫ (α_ A A X).hom) (f : A ⟶ 𝟙_ C) :
    d ≫ A ◁ f ≫ (ρ_ A).hom = f ≫ u ↔ ∀ X, endo δ f X ≫ δ.app X = endo δ f X ≫ (λ_ X).inv ≫ u ▷ X := by
  have h1 : ∀ X, endo δ f X ≫ δ.app X = δ.app X ≫ (d ≫ A ◁ f ≫ (ρ_ A).hom) ▷ X := fun X => by
    rw [frame_nat, endo, MonoidalCategory.whiskerLeft_comp, reassoc_of% hd X]
    simp
  have h2 : ∀ X, endo δ f X ≫ (λ_ X).inv ≫ u ▷ X = δ.app X ≫ (f ≫ u) ▷ X := fun X => by simp [endo]
  exact ⟨fun e X => by rw [h1, h2, e], fun e => h.ext_one fun X => by rw [← h1, ← h2, e]⟩

/-! ## Right frames -/

/-- A frame on the right: maps `X ⟶ X ⊗ A` through which every natural family `X ⊗ B ⟶ X ⊗ D` factors, by exactly
one map `A ⊗ B ⟶ D`. -/
def RightUniversal (ρ : ∀ X : C, X ⟶ X ⊗ A) : Prop :=
  ∀ {B D : C} (φ : ∀ X : C, X ⊗ B ⟶ X ⊗ D), (∀ {X Y : C} (f : X ⟶ Y), f ▷ B ≫ φ Y = φ X ≫ f ▷ D) →
    ∃! g : A ⊗ B ⟶ D, ∀ X, ρ X ▷ B ≫ (α_ X A B).hom ≫ X ◁ g = φ X

/-- A universal right frame, moved to the left by the braiding and an automorphism of `A`, is universal. -/
theorem RightUniversal.flip {ρ : ∀ X : C, X ⟶ X ⊗ A} (h : RightUniversal ρ) (S : A ≅ A)
    (hδ : ∀ X, δ.app X = ρ X ≫ (β_ X A).hom ≫ S.hom ▷ X) : Universal δ := by
  have key : ∀ {B D : C} (g : B ⊗ A ⟶ D) (X : C), (β_ X B).hom ≫ see δ g X =
      (ρ X ▷ B ≫ (α_ X A B).hom ≫ X ◁ ((β_ A B).hom ≫ B ◁ S.hom ≫ g)) ≫ (β_ X D).hom := by
    intro B D g X
    have h1 : (β_ X B).hom ≫ B ◁ ρ X = ρ X ▷ B ≫ (β_ (X ⊗ A) B).hom := by
      rw [BraidedCategory.braiding_naturality_left]
    rw [see, hδ]
    simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
    rw [reassoc_of% h1, BraidedCategory.braiding_tensor_left_hom, BraidedCategory.braiding_naturality_right,
      BraidedCategory.braiding_naturality_right_assoc, BraidedCategory.braiding_tensor_right_hom]
    simp
  intro B D φ hφ
  obtain ⟨g, hg, hu⟩ := h (B := B) (D := D) (fun X => (β_ X B).hom ≫ φ X ≫ (β_ X D).inv) fun {X Y} f => by
    rw [BraidedCategory.braiding_naturality_left_assoc, reassoc_of% hφ f]
    simp only [Category.assoc]
    rw [← cancel_mono (β_ Y D).hom]
    simp
  have e : ∀ g' : A ⊗ B ⟶ D, (β_ A B).hom ≫ B ◁ S.hom ≫ (B ◁ S.inv ≫ (β_ A B).inv ≫ g') = g' := fun g' => by simp
  refine ⟨B ◁ S.inv ≫ (β_ A B).inv ≫ g, fun X => ?_, fun g' hg' => ?_⟩
  · rw [← cancel_epi (β_ X B).hom, key, e, hg]; simp
  · have := hu ((β_ A B).hom ≫ B ◁ S.hom ≫ g') fun X => by
      rw [← cancel_mono (β_ X D).hom, ← key, hg']; simp
    rw [← this]; simp

/-- The braiding of two pairs, one crossing at a time. -/
theorem braiding_pairs (W X Y Z : C) : (β_ (W ⊗ X) (Y ⊗ Z)).hom =
    tensorμ W X Y Z ≫ ((β_ W Y).hom ⊗ₘ (β_ X Z).hom) ≫ tensorμ Y W Z X := by
  rw [BraidedCategory.braiding_tensor_left_hom, BraidedCategory.braiding_tensor_right_hom,
    BraidedCategory.braiding_tensor_right_hom, tensorHom_def']
  simp only [tensorμ, MonoidalCategory.whiskerLeft_comp, comp_whiskerRight, Category.assoc]
  monoidal

open MonObj HopfObj in
/-- **The left frame of a right frame is multiplicative.** If `x ⊗ y ↦ x₀ y₀ ⊗ x₁ y₁` holds on the right, moving the
frame to the left by the braiding and the antipode keeps the law. -/
theorem flip_tensor [HopfObj A] {ρ : ∀ X : C, X ⟶ X ⊗ A}
    (hδ : ∀ X, δ.app X = ρ X ≫ (β_ X A).hom ≫ 𝒮[A] ▷ X)
    (hm : ∀ X Y, ρ (X ⊗ Y) = (ρ X ⊗ₘ ρ Y) ≫ tensorμ X A Y A ≫ (X ⊗ Y) ◁ μ[A]) (X Y : C) :
    δ.app (X ⊗ Y) = (δ.app X ⊗ₘ δ.app Y) ≫ tensorμ A X A Y ≫ μ[A] ▷ (X ⊗ Y) := by
  have h0 : (β_ Y X).hom ≫ δ.app (X ⊗ Y) = δ.app (Y ⊗ X) ≫ A ◁ (β_ Y X).hom := frame_nat _
  have h1 : δ.app (Y ⊗ X) ≫ A ◁ (β_ Y X).hom = (ρ Y ⊗ₘ ρ X) ≫ (tensorμ Y A X A ≫ ((β_ Y X).hom ⊗ₘ (β_ A A).hom)) ≫
      (β_ (X ⊗ Y) (A ⊗ A)).hom ≫ (𝒮[A] ⊗ₘ 𝒮[A]) ▷ (X ⊗ Y) ≫ μ[A] ▷ (X ⊗ Y) := by
    have e : μ[A] ≫ 𝒮[A] = (β_ A A).hom ≫ (𝒮[A] ⊗ₘ 𝒮[A]) ≫ μ[A] := by
      rw [mul_antipode, BraidedCategory.braiding_naturality_assoc]
    rw [hδ, hm]
    simp only [Category.assoc]
    rw [BraidedCategory.braiding_naturality_right_assoc, ← comp_whiskerRight_assoc, e,
      BraidedCategory.braiding_naturality_assoc]
    simp only [tensorHom_def, comp_whiskerRight, Category.assoc, ← whisker_exchange_assoc, ← whisker_exchange]
  have h2 : (δ.app X ⊗ₘ δ.app Y) ≫ tensorμ A X A Y = (ρ X ⊗ₘ ρ Y) ≫ ((β_ X A).hom ⊗ₘ (β_ Y A).hom) ≫
      tensorμ A X A Y ≫ (𝒮[A] ⊗ₘ 𝒮[A]) ▷ (X ⊗ Y) := by
    have := tensorμ_natural 𝒮[A] (𝟙 X) 𝒮[A] (𝟙 Y)
    rw [id_tensorHom_id, tensorHom_id, tensorHom_id, tensorHom_id] at this
    rw [← this, hδ, hδ]
    simp only [tensorHom_comp_tensorHom_assoc]
  rw [← cancel_epi (β_ Y X).hom, h0, h1, reassoc_of% h2, braiding_pairs X Y A A,
    ← BraidedCategory.braiding_naturality_assoc, braiding_pairs Y A X A]
  simp only [Category.assoc]

end MathlibExt.UniversalFrame
