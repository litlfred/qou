import QOU.BraidsAndKnots.AssociatorLaws.FourStrand

/-!
# The deformed associativity, unit and braiding

Bean `qou-tnz5`. Let `C` be an additive symmetric monoidal category with an infinitesimal braiding
`t`, and `Ψ` an associator on its endomorphism rings that is natural in the morphisms of `C`
(`CatAssociator`). This file defines

* `assoc`: `Φ(t₁₂, t₂₃)` followed by the associativity of `C`;
* `braid`: the half-twist `e(−t)` followed by the symmetry of `C`,

and proves that both are natural, together with the pentagon (`pentagon`) and the triangle
(`triangle`). The pentagon is the pentagon law of `Ψ` for the four-strand residues, after every
factor is moved to `((W ⊗ X) ⊗ Y) ⊗ Z`. The triangle holds because `t_{X,𝟙} = 0`. `hex1` and `hex2`
are the two hexagons inside `End ((X ⊗ Y) ⊗ Z)`; `Hexagon.lean` turns them into those of a braided
category.

The domain of `Φ` is a parameter: `AdmFamily` is a family of additive groups of endomorphisms on
which `Φ` is defined, containing `t` and stable under tensoring.

Base ring (§7c): none; `C` is an additive category. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-- Ref: [kassel1995] Quantum Groups, Ch. XX
-/

universe v u

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory QOU.KZ.FuchsianFormal QOU.KZ.KZ4

section Laws

variable (C : Type u) [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C]

/-- The ring maps `f ↦ f ▷ Z` and `f ↦ W ◁ f`. -/
inductive WhiskerMap : ∀ {X Y : C}, (End X →+* End Y) → Prop
  | right (X Z : C) : WhiskerMap (whiskerRightHom X Z)
  | left (W X : C) : WhiskerMap (whiskerLeftHom W X)

/-- The class of the endomorphism rings of `C`, with the whiskering maps. -/
@[reducible] def endClass : RingClass.{v, u} where
  Obj := C
  carrier X := End X
  Hom f := WhiskerMap C f

/-- An associator on the endomorphism rings of a monoidal additive category which also
intertwines the morphisms of the category. -/
structure CatAssociator extends AssociatorOn (endClass C) where
  /-- The pairs `(A, A')` for which intertwining is required. -/
  Joint : ∀ {X Y : C}, End X → End Y → Prop
  /-- The half-twist intertwines morphisms. -/
  e_comp : ∀ {X Y : C} (f : X ⟶ Y) (A : End X) (A' : End Y),
    A ∈ Dom X → A' ∈ Dom Y → A.asHom ≫ f = f ≫ A'.asHom →
    (e (X := X) A : End X).asHom ≫ f = f ≫ (e (X := Y) A' : End Y).asHom
  /-- The associator intertwines morphisms. -/
  Φ_comp : ∀ {X Y : C} (f : X ⟶ Y) (A B : End X) (A' B' : End Y)
    (hA : Adm (X := X) A) (hB : Adm (X := X) B) (hA' : Adm (X := Y) A') (hB' : Adm (X := Y) B'),
    Joint A A' → Joint B B' → A.asHom ≫ f = f ≫ A'.asHom → B.asHom ≫ f = f ≫ B'.asHom →
    (Φ (X := X) A B hA hB : End X).asHom ≫ f = f ≫ (Φ (X := Y) A' B' hA' hB' : End Y).asHom

end Laws

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [SymmetricCategory C]

/-- An **admissible family**: additive groups of endomorphisms on which `Φ` is defined, which
contain the infinitesimal braiding and are stable under tensoring and re-bracketing. -/
structure AdmFamily (Ψ : CatAssociator C) (I : InfBraiding C) where
  /-- The group of endomorphisms of `X`. -/
  S : ∀ X : C, AddSubgroup (End X)
  /-- `Φ` is defined on the family. -/
  adm : ∀ {X : C} {A : End X}, A ∈ S X → Ψ.Adm (X := X) A
  /-- `Φ` intertwines morphisms on the family. -/
  joint : ∀ {X Y : C} {A : End X} {B : End Y}, A ∈ S X → B ∈ S Y → Ψ.Joint A B
  /-- The infinitesimal braiding is in the family. -/
  t_mem : ∀ X Y : C, I.t X Y ∈ S (X ⊗ Y)
  /-- Stability under tensoring on the right. -/
  right_mem : ∀ {X : C} (Z : C) {A : End X}, A ∈ S X → whiskerRightHom X Z A ∈ S (X ⊗ Z)
  /-- Stability under tensoring on the left. -/
  left_mem : ∀ (W : C) {X : C} {A : End X}, A ∈ S X → whiskerLeftHom W X A ∈ S (W ⊗ X)
  /-- Stability under re-bracketing. -/
  assoc_mem : ∀ {X Y Z : C} {A : End (X ⊗ Y ⊗ Z)}, A ∈ S _ → conj (α_ X Y Z) A ∈ S _

namespace AdmFamily

variable {Ψ : CatAssociator C} {I : InfBraiding C} (F : AdmFamily Ψ I)

/-- The half-twist is defined on the family. -/
theorem dom {X : C} {A : End X} (h : A ∈ F.S X) : A ∈ Ψ.Dom X :=
  Ψ.dom_of_adm (X := X) (F.adm h)

/-- `Φ` on the family. -/
def Φ {X : C} (A B : End X) (hA : A ∈ F.S X) (hB : B ∈ F.S X) : End X :=
  Ψ.Φ (X := X) A B (F.adm hA) (F.adm hB)

theorem Φ_congr {X : C} {A A' B B' : End X} (a : A = A') (b : B = B') (hA : A ∈ F.S X)
    (hB : B ∈ F.S X) (hA' : A' ∈ F.S X) (hB' : B' ∈ F.S X) :
    F.Φ A B hA hB = F.Φ A' B' hA' hB' := by
  subst a b; rfl

/-- `Φ` commutes with conjugation by an isomorphism. -/
theorem Φ_conj {X Y : C} (i : X ≅ Y) (A B : End Y) (hA : A ∈ F.S Y) (hB : B ∈ F.S Y)
    (hA' : conj i A ∈ F.S X) (hB' : conj i B ∈ F.S X) :
    F.Φ (conj i A) (conj i B) hA' hB' = conj i (F.Φ A B hA hB) := by
  have h := Ψ.Φ_comp i.hom (conj i A) (conj i B) A B (F.adm hA') (F.adm hB') (F.adm hA) (F.adm hB)
    (F.joint hA' hA) (F.joint hB' hB) (by simp [conj]) (by simp [conj])
  refine End.ext ?_
  change (F.Φ (conj i A) (conj i B) hA' hB').asHom ≫ i.hom = i.hom ≫ (F.Φ A B hA hB).asHom at h
  change _ = i.hom ≫ (F.Φ A B hA hB).asHom ≫ i.inv
  rw [← Category.assoc, ← h, Category.assoc, i.hom_inv_id, Category.comp_id]

/-- Moving `Φ` across an isomorphism that carries the arguments along. -/
theorem slide {X Y : C} (i : X ≅ Y) {A B : End Y} {A' B' : End X} (hA : A ∈ F.S Y)
    (hB : B ∈ F.S Y) (hA' : A' ∈ F.S X) (hB' : B' ∈ F.S X) (a : A' = conj i A)
    (b : B' = conj i B) : i.hom ≫ (F.Φ A B hA hB).asHom = (F.Φ A' B' hA' hB').asHom ≫ i.hom := by
  subst a b
  rw [Φ_conj F i A B hA hB]
  simp [conj]

theorem t12_mem (X Y Z : C) : I.t12 X Y Z ∈ F.S _ := F.right_mem Z (F.t_mem X Y)
theorem t23_mem (X Y Z : C) : I.t23 X Y Z ∈ F.S _ := F.assoc_mem (F.left_mem X (F.t_mem Y Z))
theorem t13_mem (X Y Z : C) : I.t13 X Y Z ∈ F.S _ := by
  have h : I.t13 X Y Z = I.t (X ⊗ Y) Z - I.t23 X Y Z := by rw [I.t_left]; abel
  rw [h]
  exact sub_mem (F.t_mem _ _) (F.t23_mem _ _ _)

/-- `Φ(t₁₂, t₂₃)` as an automorphism, with inverse `Φ(t₂₃, t₁₂)`. -/
def Φiso (X Y Z : C) : (X ⊗ Y) ⊗ Z ≅ (X ⊗ Y) ⊗ Z where
  hom := (F.Φ (I.t12 X Y Z) (I.t23 X Y Z) (F.t12_mem ..) (F.t23_mem ..)).asHom
  inv := (F.Φ (I.t23 X Y Z) (I.t12 X Y Z) (F.t23_mem ..) (F.t12_mem ..)).asHom
  hom_inv_id := congrArg End.asHom (Ψ.swap_mul (X := (X ⊗ Y) ⊗ Z) _ _ _ _).1
  inv_hom_id := congrArg End.asHom (Ψ.swap_mul (X := (X ⊗ Y) ⊗ Z) _ _ _ _).2

/-- The deformed associativity `Φ(t₁₂, t₂₃) ≫ α`. -/
def assoc (X Y Z : C) : (X ⊗ Y) ⊗ Z ≅ X ⊗ Y ⊗ Z := F.Φiso X Y Z ≪≫ α_ X Y Z

omit [MonoidalPreadditive C] in
theorem t12_natural {X X' Y Y' Z Z' : C} (f : X ⟶ X') (g : Y ⟶ Y') (h : Z ⟶ Z') :
    (I.t12 X Y Z).asHom ≫ ((f ⊗ₘ g) ⊗ₘ h) =
      ((f ⊗ₘ g) ⊗ₘ h) ≫ (I.t12 X' Y' Z').asHom := by
  have := I.natural f g
  change ((I.t X Y).asHom ▷ Z) ≫ _ = _ ≫ ((I.t X' Y').asHom ▷ Z')
  rw [← tensorHom_id, ← tensorHom_id, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, this]
  simp

omit [MonoidalPreadditive C] in
theorem t23_natural {X X' Y Y' Z Z' : C} (f : X ⟶ X') (g : Y ⟶ Y') (h : Z ⟶ Z') :
    (I.t23 X Y Z).asHom ≫ ((f ⊗ₘ g) ⊗ₘ h) =
      ((f ⊗ₘ g) ⊗ₘ h) ≫ (I.t23 X' Y' Z').asHom := by
  have := I.natural g h
  change ((α_ X Y Z).hom ≫ (X ◁ (I.t Y Z).asHom) ≫ (α_ X Y Z).inv) ≫ _ =
    _ ≫ (α_ X' Y' Z').hom ≫ (X' ◁ (I.t Y' Z').asHom) ≫ (α_ X' Y' Z').inv
  rw [associator_naturality_assoc, ← id_tensorHom, ← id_tensorHom, tensorHom_comp_tensorHom_assoc,
    this, Category.assoc, Category.assoc, ← associator_inv_naturality,
    tensorHom_comp_tensorHom_assoc]
  simp

/-- The deformed associativity is natural. -/
theorem assoc_natural {X X' Y Y' Z Z' : C} (f : X ⟶ X') (g : Y ⟶ Y') (h : Z ⟶ Z') :
    ((f ⊗ₘ g) ⊗ₘ h) ≫ (F.assoc X' Y' Z').hom = (F.assoc X Y Z).hom ≫ (f ⊗ₘ g ⊗ₘ h) := by
  have := Ψ.Φ_comp ((f ⊗ₘ g) ⊗ₘ h) (I.t12 X Y Z) (I.t23 X Y Z) (I.t12 X' Y' Z') (I.t23 X' Y' Z')
    (F.adm (F.t12_mem ..)) (F.adm (F.t23_mem ..)) (F.adm (F.t12_mem ..)) (F.adm (F.t23_mem ..))
    (F.joint (F.t12_mem ..) (F.t12_mem ..)) (F.joint (F.t23_mem ..) (F.t23_mem ..))
    (t12_natural f g h) (t23_natural f g h)
  change ((f ⊗ₘ g) ⊗ₘ h) ≫ (F.Φiso X' Y' Z').hom ≫ (α_ X' Y' Z').hom =
    ((F.Φiso X Y Z).hom ≫ (α_ X Y Z).hom) ≫ (f ⊗ₘ g ⊗ₘ h)
  rw [Category.assoc, ← associator_naturality, ← Category.assoc, ← Category.assoc]
  exact congrArg (· ≫ _) this.symm

/-- `Φ` is compatible with tensoring on the right. -/
theorem Φ_right {X : C} (Z : C) (A B : End X) (hA : A ∈ F.S X) (hB : B ∈ F.S X) :
    whiskerRightHom X Z (F.Φ A B hA hB) =
      F.Φ (whiskerRightHom X Z A) (whiskerRightHom X Z B) (F.right_mem Z hA) (F.right_mem Z hB) :=
  Ψ.map_Φ (X := X) (Y := X ⊗ Z) _ (.right X Z) A B _ _ _ _

/-- `Φ` is compatible with tensoring on the left. -/
theorem Φ_left (W : C) {X : C} (A B : End X) (hA : A ∈ F.S X) (hB : B ∈ F.S X) :
    whiskerLeftHom W X (F.Φ A B hA hB) =
      F.Φ (whiskerLeftHom W X A) (whiskerLeftHom W X B) (F.left_mem W hA) (F.left_mem W hB) :=
  Ψ.map_Φ (X := X) (Y := W ⊗ X) _ (.left W X) A B _ _ _ _

section Pentagon

variable (W X Y Z : C)

/-- The four-strand residues are in the family. -/
theorem res_mem : (I.res W X Y Z).t12 ∈ F.S _ ∧ (I.res W X Y Z).t13 ∈ F.S _ ∧
    (I.res W X Y Z).t23 ∈ F.S _ ∧ (I.res W X Y Z).t24 ∈ F.S _ ∧ (I.res W X Y Z).t34 ∈ F.S _ := by
  have h23 : (I.res W X Y Z).t23 ∈ F.S _ := F.right_mem Z (F.t23_mem W X Y)
  refine ⟨F.right_mem Z (F.t12_mem W X Y), F.right_mem Z (F.t13_mem W X Y), h23, ?_, ?_⟩
  · have h : (I.res W X Y Z).t24 =
        conj (α_ (W ⊗ X) Y Z) (I.t23 W X (Y ⊗ Z)) - (I.res W X Y Z).t23 := by
      rw [← I.res_23_24]; abel
    rw [h]
    exact sub_mem (F.assoc_mem (F.t23_mem _ _ _)) h23
  · rw [I.res_t34]
    exact F.t23_mem _ _ _

/-- **The pentagon** for the deformed associator. -/
theorem pentagon :
    (F.assoc W X Y).hom ▷ Z ≫ (F.assoc W (X ⊗ Y) Z).hom ≫ W ◁ (F.assoc X Y Z).hom =
      (F.assoc (W ⊗ X) Y Z).hom ≫ (F.assoc W X (Y ⊗ Z)).hom := by
  obtain ⟨m12, m13, m23, m24, m34⟩ := F.res_mem W X Y Z
  set r := I.res W X Y Z with hr
  have key := Ψ.pentagon (X := ((W ⊗ X) ⊗ Y) ⊗ Z) r (I.res_rel W X Y Z) (F.adm m12) (F.adm m23)
    (F.adm m34) (F.adm (add_mem (add_mem m12 m13) m23)) (F.adm (add_mem (add_mem m23 m24) m34))
    (F.adm (add_mem m12 m13)) (F.adm (add_mem m24 m34)) (F.adm (add_mem m23 m24))
    (F.adm (add_mem m13 m23))
  let P1 : ((W ⊗ X) ⊗ Y) ⊗ Z ⟶ ((W ⊗ X) ⊗ Y) ⊗ Z := (F.Φ r.t12 r.t23 m12 m23).asHom
  let P2 : ((W ⊗ X) ⊗ Y) ⊗ Z ⟶ ((W ⊗ X) ⊗ Y) ⊗ Z :=
    (F.Φ (r.t12 + r.t13) (r.t24 + r.t34) (add_mem m12 m13) (add_mem m24 m34)).asHom
  let P3 : ((W ⊗ X) ⊗ Y) ⊗ Z ⟶ ((W ⊗ X) ⊗ Y) ⊗ Z := (F.Φ r.t23 r.t34 m23 m34).asHom
  let Q1 : ((W ⊗ X) ⊗ Y) ⊗ Z ⟶ ((W ⊗ X) ⊗ Y) ⊗ Z :=
    (F.Φ (r.t13 + r.t23) r.t34 (add_mem m13 m23) m34).asHom
  let Q2 : ((W ⊗ X) ⊗ Y) ⊗ Z ⟶ ((W ⊗ X) ⊗ Y) ⊗ Z :=
    (F.Φ r.t12 (r.t23 + r.t24) m12 (add_mem m23 m24)).asHom
  replace key : P1 ≫ P2 ≫ P3 = Q1 ≫ Q2 := congrArg End.asHom key
  have h1 : (F.assoc W X Y).hom ▷ Z = P1 ≫ (α_ W X Y).hom ▷ Z := by
    change ((F.Φiso W X Y).hom ≫ (α_ W X Y).hom) ▷ Z = _
    rw [comp_whiskerRight]
    exact congrArg (fun z => End.asHom z ≫ _) (F.Φ_right Z _ _ (F.t12_mem W X Y) (F.t23_mem W X Y))
  have h2 : (α_ W X Y).hom ▷ Z ≫ (F.Φiso W (X ⊗ Y) Z).hom = P2 ≫ (α_ W X Y).hom ▷ Z :=
    F.slide (whiskerRightIso (α_ W X Y) Z) (F.t12_mem _ _ _) (F.t23_mem _ _ _)
      (add_mem m12 m13) (add_mem m24 m34) (I.res_12_13 W X Y Z) (I.res_24_34 W X Y Z)
  have h3 : (InfBraiding.shift4 W X Y Z).hom ≫ W ◁ (F.Φiso X Y Z).hom =
      P3 ≫ (InfBraiding.shift4 W X Y Z).hom := by
    have e := F.Φ_left W _ _ (F.t12_mem X Y Z) (F.t23_mem X Y Z)
    change _ ≫ (whiskerLeftHom W _ (F.Φ _ _ (F.t12_mem X Y Z) (F.t23_mem X Y Z))).asHom = _
    rw [e]
    exact F.slide (InfBraiding.shift4 W X Y Z) (F.left_mem W (F.t12_mem X Y Z))
      (F.left_mem W (F.t23_mem X Y Z)) m23 m34 (I.res_t23 W X Y Z) rfl
  have h4 : (F.Φiso (W ⊗ X) Y Z).hom = Q1 :=
    congrArg End.asHom (F.Φ_congr (I.res_13_23 W X Y Z).symm (I.res_t34 W X Y Z).symm (F.t12_mem _ _ _)
      (F.t23_mem _ _ _) (add_mem m13 m23) m34)
  have h5 : (α_ (W ⊗ X) Y Z).hom ≫ (F.Φiso W X (Y ⊗ Z)).hom = Q2 ≫ (α_ (W ⊗ X) Y Z).hom :=
    F.slide (α_ (W ⊗ X) Y Z) (F.t12_mem _ _ _) (F.t23_mem _ _ _) m12 (add_mem m23 m24)
      (I.res_12 W X Y Z) (I.res_23_24 W X Y Z)
  have h3' : (α_ W X Y).hom ▷ Z ≫ (α_ W (X ⊗ Y) Z).hom ≫ W ◁ (F.Φiso X Y Z).hom =
      P3 ≫ (α_ W X Y).hom ▷ Z ≫ (α_ W (X ⊗ Y) Z).hom := by
    simpa [InfBraiding.shift4] using h3
  calc _ = P1 ≫ ((α_ W X Y).hom ▷ Z ≫ (F.Φiso W (X ⊗ Y) Z).hom) ≫ (α_ W (X ⊗ Y) Z).hom ≫
        W ◁ (F.Φiso X Y Z).hom ≫ W ◁ (α_ X Y Z).hom := by
          rw [h1]; simp [assoc]
    _ = (P1 ≫ P2 ≫ P3) ≫ (α_ W X Y).hom ▷ Z ≫ (α_ W (X ⊗ Y) Z).hom ≫ W ◁ (α_ X Y Z).hom := by
          rw [h2]
          have := congrArg (fun z => P1 ≫ P2 ≫ z ≫ W ◁ (α_ X Y Z).hom) h3'
          simpa using this
    _ = (Q1 ≫ Q2) ≫ (α_ (W ⊗ X) Y Z).hom ≫ (α_ W X (Y ⊗ Z)).hom := by
          rw [key, MonoidalCategory.pentagon]
    _ = _ := by
          have := congrArg (fun z => Q1 ≫ z ≫ (α_ W X (Y ⊗ Z)).hom) h5
          simp only [assoc, Iso.trans_hom, Category.assoc, h4] at this ⊢
          exact this.symm

end Pentagon

section Unit

omit [MonoidalPreadditive C] in
/-- The infinitesimal braiding with the unit object vanishes. -/
theorem _root_.QOU.KZ.AssociatorLaws.InfBraiding.t_unit_right (I : InfBraiding C) (X : C) :
    I.t X (𝟙_ C) = 0 := by
  have h := I.t_right X (𝟙_ C) (𝟙_ C)
  have h1 : conj (α_ X (𝟙_ C) (𝟙_ C)) (I.t X (𝟙_ C ⊗ 𝟙_ C)) = I.t12 X (𝟙_ C) (𝟙_ C) := by
    have n := I.natural (𝟙 X) (λ_ (𝟙_ C)).hom
    rw [id_tensorHom] at n
    have n' : (I.t X (𝟙_ C ⊗ 𝟙_ C)).asHom =
        X ◁ (λ_ (𝟙_ C)).hom ≫ (I.t X (𝟙_ C)).asHom ≫
          X ◁ (λ_ (𝟙_ C)).inv := by
      rw [← Category.assoc, n, Category.assoc, ← MonoidalCategory.whiskerLeft_comp]
      simp
    refine End.ext ?_
    change (α_ X (𝟙_ C) (𝟙_ C)).hom ≫ (I.t X (𝟙_ C ⊗ 𝟙_ C)).asHom ≫
      (α_ X (𝟙_ C) (𝟙_ C)).inv = (I.t X (𝟙_ C)).asHom ▷ 𝟙_ C
    rw [n']
    have k : (α_ X (𝟙_ C) (𝟙_ C)).hom ≫ X ◁ (λ_ (𝟙_ C)).hom = (ρ_ (X ⊗ 𝟙_ C)).hom := by
      rw [MonoidalCategory.triangle]
      have := MonoidalCategory.rightUnitor_naturality (ρ_ X).hom
      exact (cancel_mono _).1 this
    have k' : X ◁ (λ_ (𝟙_ C)).inv ≫ (α_ X (𝟙_ C) (𝟙_ C)).inv = (ρ_ (X ⊗ 𝟙_ C)).inv := by
      rw [← cancel_mono (ρ_ (X ⊗ 𝟙_ C)).hom, ← k]
      simp only [Category.assoc, Iso.inv_hom_id_assoc, ← MonoidalCategory.whiskerLeft_comp,
        Iso.inv_hom_id, MonoidalCategory.whiskerLeft_id]
      rw [k, Iso.inv_hom_id]
    simp only [Category.assoc]
    rw [k', reassoc_of% k, MonoidalCategory.whiskerRight_id]
  rw [h1] at h
  have h13 : I.t13 X (𝟙_ C) (𝟙_ C) = 0 := by simpa using h.symm
  have e : I.t X (𝟙_ C) = conj ((λ_ (X ⊗ 𝟙_ C)).symm ≪≫
      (whiskerRightIso (β_ X (𝟙_ C)) (𝟙_ C) ≪≫ α_ (𝟙_ C) X (𝟙_ C)).symm)
        (I.t13 X (𝟙_ C) (𝟙_ C)) := by
    ext; simp [InfBraiding.t13, conj]
  rw [e, h13]
  refine End.ext ?_
  change _ ≫ (0 : _ ⟶ _) ≫ _ = 0
  simp

/-- **The triangle** for the deformed associativity. -/
theorem triangle (X Y : C) :
    (F.assoc X (𝟙_ C) Y).hom ≫ X ◁ (λ_ Y).hom = (ρ_ X).hom ▷ Y := by
  have h0 : I.t12 X (𝟙_ C) Y = 0 := by
    change whiskerRightHom _ Y (I.t X (𝟙_ C)) = 0
    rw [I.t_unit_right, map_zero]
  have h : (F.Φiso X (𝟙_ C) Y).hom = 𝟙 _ := by
    refine congrArg End.asHom ((F.Φ_congr h0 rfl (F.t12_mem _ _ _) (F.t23_mem _ _ _) (zero_mem _)
      (F.t23_mem _ _ _)).trans ?_)
    exact Ψ.zero_left (X := (X ⊗ 𝟙_ C) ⊗ Y) _ _ _
  change ((F.Φiso X (𝟙_ C) Y).hom ≫ (α_ X (𝟙_ C) Y).hom) ≫ _ = _
  rw [h]
  simp

end Unit

section Braiding

/-- The deformed braiding `e(−t) ≫ β`. -/
def braid (F : AdmFamily Ψ I) (X Y : C) : X ⊗ Y ≅ Y ⊗ X :=
  Iso.mk (X := X ⊗ Y) (Y := X ⊗ Y) (Ψ.e (X := X ⊗ Y) (-I.t X Y) : End (X ⊗ Y)).asHom
    (Ψ.e (X := X ⊗ Y) (I.t X Y) : End (X ⊗ Y)).asHom
    (congrArg End.asHom (Ψ.mul_neg (X := X ⊗ Y) (F.dom (F.t_mem X Y))))
    (congrArg End.asHom (Ψ.neg_mul (X := X ⊗ Y) (F.dom (F.t_mem X Y)))) ≪≫ β_ X Y

/-- The deformed braiding is natural. -/
theorem braid_natural (F : AdmFamily Ψ I) {X X' Y Y' : C} (f : X ⟶ X')
    (g : Y ⟶ Y') : (f ⊗ₘ g) ≫ (braid F X' Y').hom = (braid F X Y).hom ≫ (g ⊗ₘ f) := by
  have n := I.natural f g
  have h := Ψ.e_comp (f ⊗ₘ g) (-I.t X Y) (-I.t X' Y')
    (F.dom (neg_mem (F.t_mem X Y))) (F.dom (neg_mem (F.t_mem X' Y')))
    (by
      change (-(I.t X Y).asHom) ≫ _ = _ ≫ (-(I.t X' Y').asHom)
      rw [Preadditive.neg_comp, Preadditive.comp_neg]; exact congrArg _ n.symm)
  change (f ⊗ₘ g) ≫ (Ψ.e (X := X' ⊗ Y') (-I.t X' Y') : End (X' ⊗ Y')).asHom ≫ (β_ X' Y').hom
    = ((Ψ.e (X := X ⊗ Y) (-I.t X Y) : End (X ⊗ Y)).asHom ≫ (β_ X Y).hom) ≫ (g ⊗ₘ f)
  rw [Category.assoc, ← BraidedCategory.braiding_naturality, ← Category.assoc, ← Category.assoc]
  exact congrArg (· ≫ _) h.symm

variable (X Y Z : C)

omit [SymmetricCategory C] in
/-- Moving the half-twist across an isomorphism. -/
theorem slide_e {P Q : C} (i : P ≅ Q) (A : End Q) (A' : End P) (hA : A ∈ Ψ.Dom Q)
    (hA' : A' ∈ Ψ.Dom P) (a : A' = conj i A) :
    i.hom ≫ (Ψ.e (X := Q) A : End Q).asHom = (Ψ.e (X := P) A' : End P).asHom ≫ i.hom := by
  subst a
  exact (Ψ.e_comp i.hom (conj i A) A hA' hA (by simp [conj])).symm

omit [MonoidalPreadditive C] in
/-- `t₁₂ + t₂₃ + t₁₃` commutes with each summand. -/
theorem _root_.QOU.KZ.AssociatorLaws.InfBraiding.sum_comm (I : InfBraiding C) (X Y Z : C) :
    Commute (I.t12 X Y Z + I.t23 X Y Z + I.t13 X Y Z) (I.t12 X Y Z) ∧
    Commute (I.t12 X Y Z + I.t23 X Y Z + I.t13 X Y Z) (I.t23 X Y Z) ∧
    Commute (I.t12 X Y Z + I.t23 X Y Z + I.t13 X Y Z) (I.t13 X Y Z) := by
  refine ⟨?_, ?_, ?_⟩
  · have := (Commute.refl (I.t12 X Y Z)).add_right (I.comm12 X Y Z)
    convert this.symm using 1; abel
  · have := (Commute.refl (I.t23 X Y Z)).add_right (I.comm23 X Y Z)
    convert this.symm using 1; abel
  · have := (Commute.refl (I.t13 X Y Z)).add_right (I.comm13 X Y Z)
    convert this.symm using 1; abel

/-- The hexagon in `End ((X ⊗ Y) ⊗ Z)`. -/
theorem hex1 : F.Φ (I.t23 X Y Z) (I.t13 X Y Z) (F.t23_mem ..) (F.t13_mem ..) *
      Ψ.e (X := (X ⊗ Y) ⊗ Z) (-(I.t12 X Y Z + I.t13 X Y Z)) *
        F.Φ (I.t12 X Y Z) (I.t23 X Y Z) (F.t12_mem ..) (F.t23_mem ..) =
    Ψ.e (X := (X ⊗ Y) ⊗ Z) (-I.t13 X Y Z) *
      F.Φ (I.t12 X Y Z) (I.t13 X Y Z) (F.t12_mem ..) (F.t13_mem ..) *
        Ψ.e (X := (X ⊗ Y) ⊗ Z) (-I.t12 X Y Z) := by
  obtain ⟨c1, c2, c3⟩ := I.sum_comm X Y Z
  have m1 := F.t12_mem X Y Z
  have m2 := F.t23_mem X Y Z
  have m3 := F.t13_mem X Y Z
  exact Ψ.hexagon_rearranged (X := (X ⊗ Y) ⊗ Z) _ _ _ (F.adm m1) (F.adm m2) (F.adm m3) c1 c2 c3
    (Ψ.hexagon (X := (X ⊗ Y) ⊗ Z) _ _ _ (F.adm m1) (F.adm m2) (F.adm m3)
      (F.adm (sub_mem (neg_mem m1) m2)) c1 c2 c3)

/-- The second hexagon in `End ((X ⊗ Y) ⊗ Z)`. -/
theorem hex2 : F.Φ (I.t12 X Y Z) (I.t13 X Y Z) (F.t12_mem ..) (F.t13_mem ..) *
      Ψ.e (X := (X ⊗ Y) ⊗ Z) (-(I.t23 X Y Z + I.t13 X Y Z)) *
        F.Φ (I.t23 X Y Z) (I.t12 X Y Z) (F.t23_mem ..) (F.t12_mem ..) =
    Ψ.e (X := (X ⊗ Y) ⊗ Z) (-I.t13 X Y Z) *
      F.Φ (I.t23 X Y Z) (I.t13 X Y Z) (F.t23_mem ..) (F.t13_mem ..) *
        Ψ.e (X := (X ⊗ Y) ⊗ Z) (-I.t23 X Y Z) := by
  obtain ⟨c1, c2, c3⟩ := I.sum_comm X Y Z
  rw [add_comm (I.t12 X Y Z)] at c1 c2 c3
  have m1 := F.t12_mem X Y Z
  have m2 := F.t23_mem X Y Z
  have m3 := F.t13_mem X Y Z
  exact Ψ.hexagon_rearranged (X := (X ⊗ Y) ⊗ Z) _ _ _ (F.adm m2) (F.adm m1) (F.adm m3) c2 c1 c3
    (Ψ.hexagon (X := (X ⊗ Y) ⊗ Z) _ _ _ (F.adm m2) (F.adm m1) (F.adm m3)
      (F.adm (sub_mem (neg_mem m2) m1)) c2 c1 c3)

end Braiding

end AdmFamily
end QOU.KZ.AssociatorLaws
