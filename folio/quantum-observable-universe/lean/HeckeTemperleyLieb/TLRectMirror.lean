import HeckeTemperleyLieb.TLRectBraided

/-!
# Inverting the Kauffman variable reverses the braiding, and change of coefficients

Two facts about the braided Temperley–Lieb category `TLCat K δ`.

* `bK_inv`: the braiding at `A⁻¹` is the reverse of the braiding at `A`, for all objects. On two
  strands this is `σ⁻¹ = A⁻¹ + A U`. A braiding of `TLCat` is determined by its value on one
  strand over one strand (`bK_unique`), because the hexagons give the rest, and the reverse of a
  braiding is a braiding.
* `coeff φ`: a ring homomorphism `φ : K → L` acts on the coefficients of every morphism and
  fixes every diagram. It is a functor `TLCat K δ ⥤ TLCat L (φ δ)`, it preserves juxtaposition,
  and it takes the braiding at `A` to the braiding at `φ A` (`coeff_bK`).
-/

set_option autoImplicit false
namespace QOU.HeckeTemperleyLieb.TLRect
open CategoryTheory MonoidalCategory

universe u

section Mirror

variable {K : Type u} [CommRing K] {δ : K}

/-- **A braiding of `TLCat` is determined by one crossing.** Two families that satisfy both
hexagons, are trivial at the unit and agree on one strand over one strand are equal. -/
theorem bK_unique {b b' : ∀ X Y : TLCat K δ, X ⊗ Y ⟶ Y ⊗ X}
    (hF : ∀ X Y Z, HexF b X Y Z) (hF' : ∀ X Y Z, HexF b' X Y Z)
    (hR : ∀ X Y Z, HexR b X Y Z) (hR' : ∀ X Y Z, HexR b' X Y Z)
    (hu : ∀ X, b X (𝟙_ _) = b' X (𝟙_ _)) (hu' : ∀ X, b (𝟙_ _) X = b' (𝟙_ _) X)
    (h1 : b (obj δ 1) (obj δ 1) = b' (obj δ 1) (obj δ 1)) (X Y : TLCat K δ) :
    b X Y = b' X Y := by
  have hX : ∀ X, b X (obj δ 1) = b' X (obj δ 1) :=
    obj_induction (P := fun X => b X (obj δ 1) = b' X (obj δ 1)) (hu' _)
      fun Z (h : b Z (obj δ 1) = b' Z (obj δ 1)) => by
      change b (Z ⊗ obj δ 1) (obj δ 1) = b' (Z ⊗ obj δ 1) (obj δ 1)
      rw [hR Z (obj δ 1) (obj δ 1), hR' Z (obj δ 1) (obj δ 1), h, h1]
  exact obj_induction (P := fun Y => b X Y = b' X Y) (hu X) (fun Z (h : b X Z = b' X Z) => by
    change b X (Z ⊗ obj δ 1) = b' X (Z ⊗ obj δ 1)
    rw [hF X Z (obj δ 1), hF' X Z (obj δ 1), h, hX]) Y

variable (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

include hδ in
/-- The loop value does not change when the variable is inverted. -/
theorem loop_inv : δ = -(((A⁻¹ : Kˣ) : K) ^ 2 + (((A⁻¹)⁻¹ : Kˣ) : K) ^ 2) := by
  rw [inv_inv, hδ]; ring

/-- **Inverting the variable reverses every crossing.** -/
-- Ref: [kauffman1987]
theorem bK_inv (X Y : TLCat K δ) :
    bK A⁻¹ (loop_inv A hδ) X Y = (brIso A hδ Y.n X.n).inv := by
  letI := kaufBraided A hδ
  refine bK_unique (b' := fun X Y => (β_ Y X).inv) (hexF_all _ _) (fun X Y Z => ?_)
    (hexR_all _ _) (fun X Y Z => ?_) (fun X => ?_) (fun X => ?_) ?_ X Y
  · unfold HexF
    simp
  · unfold HexR
    simp
  · rw [bK_unit_right]
    simp
  · rw [bK_unit_left]
    simp
  · rw [bK_I_I, ← cancel_epi (β_ (obj δ 1) (obj δ 1)).hom, Iso.hom_inv_id]
    exact (congrArg (· ≫ kauf δ A⁻¹) (kaufBraided_one_one A hδ)).trans (kauf_comp_kauf_inv A hδ)

end Mirror

section Coeff

variable {K L : Type u} [CommRing K] [CommRing L] (φ : K →+* L) {δ : K} {ε : L} (hε : φ δ = ε)

/-- Apply `φ` to the coefficient of every diagram. -/
def coeffHom {n m : ℕ} (f : obj δ n ⟶ obj δ m) : obj ε n ⟶ obj ε m := fun d => φ (f d)

theorem coeffHom_add {n m : ℕ} (f g : obj δ n ⟶ obj δ m) :
    coeffHom (ε := ε) φ (f + g) = coeffHom φ f + coeffHom φ g := funext fun _ => map_add φ _ _

theorem coeffHom_smul {n m : ℕ} (r : K) (f : obj δ n ⟶ obj δ m) :
    coeffHom (ε := ε) φ (r • f) = φ r • coeffHom φ f := funext fun _ => map_mul φ _ _

theorem coeffHom_sum {n m : ℕ} {ι : Type*} (s : Finset ι) (f : ι → (obj δ n ⟶ obj δ m)) :
    coeffHom (ε := ε) φ (∑ i ∈ s, f i) = ∑ i ∈ s, coeffHom φ (f i) :=
  map_sum (AddMonoidHom.mk' (coeffHom (δ := δ) (ε := ε) φ (n := n) (m := m))
    (coeffHom_add φ)) f s

/-- Change of coefficients fixes every diagram. -/
theorem coeffHom_dg {n m : ℕ} (d : RTL.TLDiagram n m) :
    coeffHom (ε := ε) φ (dg (δ := δ) d) = dg d := funext fun e => by
  change φ (if e = d then 1 else 0) = if e = d then 1 else 0
  split_ifs
  · exact map_one φ
  · exact map_zero φ

theorem coeffHom_tensL {n m n' m' : ℕ} (f : obj δ n ⟶ obj δ m) (g : obj δ n' ⟶ obj δ m') :
    coeffHom (ε := ε) φ (tensL δ f g) = tensL ε (coeffHom φ f) (coeffHom φ g) := by
  simp only [tensL_apply, coeffHom_sum, coeffHom_smul, coeffHom_dg]
  rfl

include hε in
theorem coeffHom_comp {n m k : ℕ} (f : obj δ n ⟶ obj δ m) (g : obj δ m ⟶ obj δ k) :
    coeffHom (ε := ε) φ (f ≫ g) = coeffHom φ f ≫ coeffHom φ g := by
  subst hε
  funext e
  change φ (RTL.compLin δ f g e) =
    RTL.compLin (φ δ) (coeffHom (ε := φ δ) φ f) (coeffHom (ε := φ δ) φ g) e
  simp only [RTL.compLin, map_sum, map_mul]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  congr 1
  unfold RTL.coef
  rcases RTL.TLDiagram.comp a b with _ | ⟨e', L⟩
  · exact map_zero φ
  · change φ (if e' = e then δ ^ L else 0) = if e' = e then φ δ ^ L else 0
    split_ifs
    · exact map_pow φ _ _
    · exact map_zero φ

/-- **Change of coefficients** along `φ`, as a functor: it fixes objects and diagrams. -/
def coeff : TLCat K δ ⥤ TLCat L ε where
  obj X := ⟨X.n⟩
  map f := coeffHom φ f
  map_id X := (congrArg (coeffHom φ) (id_eq_dg X.n)).trans (coeffHom_dg φ _)
  map_comp f g := coeffHom_comp φ hε f g

/-- Change of coefficients takes identities of strand counts to identities of strand counts. -/
theorem coeffHom_eqToHom {n m : ℕ} (h : n = m) :
    coeffHom (ε := ε) φ (eqToHom (congrArg (obj δ) h)) = eqToHom (congrArg (obj ε) h) := by
  subst h
  exact (congrArg (coeffHom φ) (id_eq_dg n)).trans (coeffHom_dg φ _)

/-- Change of coefficients as a monoidal functor: the tensor comparison is the identity. -/
noncomputable instance : (coeff φ hε).Monoidal :=
  Functor.CoreMonoidal.toMonoidal
    { εIso := Iso.refl _
      μIso := fun X Y => Iso.refl (obj ε (X.n + Y.n))
      μIso_hom_natural_left := fun f Z => by
        refine (Category.comp_id _).trans (Eq.trans ?_ (Category.id_comp _).symm)
        exact ((coeffHom_tensL φ f (𝟙 (obj δ Z.n))).trans (by rw [id_eq_dg, coeffHom_dg]; rfl)).symm
      μIso_hom_natural_right := fun Z f => by
        refine (Category.comp_id _).trans (Eq.trans ?_ (Category.id_comp _).symm)
        exact ((coeffHom_tensL φ (𝟙 (obj δ Z.n)) f).trans (by rw [id_eq_dg, coeffHom_dg]; rfl)).symm
      associativity := fun X Y Z => by
        have h : (coeff φ hε).map (α_ X Y Z).hom = (α_ (obj ε X.n) (obj ε Y.n) (obj ε Z.n)).hom :=
          coeffHom_eqToHom φ (Nat.add_assoc X.n Y.n Z.n)
        rw [h]
        erw [MonoidalCategory.id_whiskerRight, MonoidalCategory.whiskerLeft_id]
        erw [Category.id_comp, Category.id_comp, Category.comp_id, Category.comp_id]
        rfl
      left_unitality := fun X => by
        have h : (coeff φ hε).map (λ_ X).hom = (λ_ (obj ε X.n)).hom :=
          coeffHom_eqToHom φ (Nat.zero_add X.n)
        rw [h]
        erw [MonoidalCategory.id_whiskerRight, Category.id_comp, Category.id_comp]
        rfl
      right_unitality := fun X => by
        have h : (coeff φ hε).map (ρ_ X).hom = (ρ_ (obj ε X.n)).hom :=
          (coeff φ hε).map_id X
        rw [h]
        erw [MonoidalCategory.whiskerLeft_id, Category.id_comp, Category.id_comp]
        rfl }

variable (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

include hε hδ in
theorem loop_map : ε = -(((Units.map (φ : K →* L) A : Lˣ) : L) ^ 2 +
    (((Units.map (φ : K →* L) A)⁻¹ : Lˣ) : L) ^ 2) := by
  rw [← hε, hδ, map_neg, map_add, map_pow, map_pow]; rfl

theorem coeffHom_whiskerRight {X Y : TLCat K δ} (f : X ⟶ Y) (Z : TLCat K δ) :
    coeffHom (ε := ε) φ (f ▷ Z) = coeffHom (ε := ε) φ f ▷ obj ε Z.n :=
  (coeffHom_tensL φ f (𝟙 (obj δ Z.n))).trans (by rw [id_eq_dg, coeffHom_dg]; rfl)

theorem coeffHom_whiskerLeft (Z : TLCat K δ) {X Y : TLCat K δ} (f : X ⟶ Y) :
    coeffHom (ε := ε) φ (Z ◁ f) = obj ε Z.n ◁ coeffHom (ε := ε) φ f :=
  (coeffHom_tensL φ (𝟙 (obj δ Z.n)) f).trans (by rw [id_eq_dg, coeffHom_dg]; rfl)

/-- Change of coefficients takes the crossing at `A` to the crossing at `φ A`. -/
theorem coeffHom_kauf :
    coeffHom (ε := ε) φ (kauf δ A) = kauf ε (Units.map (φ : K →* L) A) := by
  rw [kauf, coeffHom_add, coeffHom_smul, coeffHom_smul, coeffHom_dg, id_eq_dg, coeffHom_dg]
  rfl

theorem coeffHom_colIso : ∀ n : ℕ, coeffHom (ε := ε) φ (colIso A hδ n).hom =
    (colIso (Units.map (φ : K →* L) A) (loop_map φ hε A hδ) n).hom
  | 0 => by
    change coeffHom φ ((λ_ (obj δ 1)).hom ≫ (ρ_ (obj δ 1)).inv) = _
    rw [coeffHom_comp φ hε]
    exact congrArg₂ (· ≫ ·) (coeffHom_eqToHom φ (Nat.zero_add 1))
      (coeffHom_eqToHom φ (Nat.add_zero 1).symm)
  | n + 1 => by
    change coeffHom φ ((α_ (obj δ n) (obj δ 1) (obj δ 1)).hom ≫ obj δ n ◁ kauf δ A ≫
      (α_ (obj δ n) (obj δ 1) (obj δ 1)).inv ≫ (colIso A hδ n).hom ▷ obj δ 1 ≫
      (α_ (obj δ 1) (obj δ n) (obj δ 1)).hom) = _
    rw [coeffHom_comp φ hε, coeffHom_comp φ hε, coeffHom_comp φ hε, coeffHom_comp φ hε]
    refine congrArg₂ (· ≫ ·) (coeffHom_eqToHom φ (Nat.add_assoc n 1 1)) (congrArg₂ (· ≫ ·) ?_
      (congrArg₂ (· ≫ ·) (coeffHom_eqToHom φ (Nat.add_assoc n 1 1).symm)
        (congrArg₂ (· ≫ ·) ?_ (coeffHom_eqToHom φ (Nat.add_assoc 1 n 1)))))
    · exact (coeffHom_whiskerLeft φ _ _).trans (congrArg (obj ε n ◁ ·) (coeffHom_kauf φ A))
    · exact (coeffHom_whiskerRight φ _ _).trans (congrArg (· ▷ obj ε 1) (coeffHom_colIso n))

/-- **Change of coefficients takes the braiding at `A` to the braiding at `φ A`.** -/
theorem coeffHom_brIso (n : ℕ) : ∀ m : ℕ, coeffHom (ε := ε) φ (brIso A hδ n m).hom =
    (brIso (Units.map (φ : K →* L) A) (loop_map φ hε A hδ) n m).hom
  | 0 => by
    change coeffHom φ ((ρ_ (obj δ n)).hom ≫ (λ_ (obj δ n)).inv) = _
    rw [coeffHom_comp φ hε]
    exact congrArg₂ (· ≫ ·) (coeffHom_eqToHom φ (Nat.add_zero n))
      (coeffHom_eqToHom φ (Nat.zero_add n).symm)
  | m + 1 => by
    change coeffHom φ ((α_ (obj δ n) (obj δ m) (obj δ 1)).inv ≫ (brIso A hδ n m).hom ▷ obj δ 1 ≫
      (α_ (obj δ m) (obj δ n) (obj δ 1)).hom ≫ obj δ m ◁ (colIso A hδ n).hom ≫
      (α_ (obj δ m) (obj δ 1) (obj δ n)).inv) = _
    rw [coeffHom_comp φ hε, coeffHom_comp φ hε, coeffHom_comp φ hε, coeffHom_comp φ hε]
    refine congrArg₂ (· ≫ ·) (coeffHom_eqToHom φ (Nat.add_assoc n m 1).symm)
      (congrArg₂ (· ≫ ·) ?_ (congrArg₂ (· ≫ ·) (coeffHom_eqToHom φ (Nat.add_assoc m n 1))
        (congrArg₂ (· ≫ ·) ?_ (coeffHom_eqToHom φ (Nat.add_assoc m 1 n).symm))))
    · exact (coeffHom_whiskerRight φ _ _).trans (congrArg (· ▷ obj ε 1) (coeffHom_brIso n m))
    · exact (coeffHom_whiskerLeft φ _ _).trans
        (congrArg (obj ε m ◁ ·) (coeffHom_colIso φ hε A hδ n))

end Coeff

end QOU.HeckeTemperleyLieb.TLRect
