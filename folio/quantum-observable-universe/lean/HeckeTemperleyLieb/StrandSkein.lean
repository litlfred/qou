import HeckeTemperleyLieb.StrandTangle
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Monoidal.Linear

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The skein relation determines its own coefficient

Bean `qou-kzjb`. Let `X` be its own dual in a braided monoidal category which is linear over a
commutative ring `K`, with unit `η`, counit `ε` and `e = ε ≫ η`. Suppose that `η` is an eigenvector
of the braiding, `η ≫ β = r η` with `r` a unit.

* `braiding_cap`: then `β ≫ ε = r ε`, with the same `r`.
* `strand_ete`: `e_i β_j e_i = r⁻¹ e_i` for neighbouring pairs `i`, `j`.
* `skein_of_cap`: suppose that `β − β⁻¹ = z + a (ε₀ ≫ η)` for some scalars `z`, `a` and **some**
  morphism `ε₀ : X ⊗ X ⟶ 𝟙`, that the loop `η ≫ ε` is a scalar `δ`, and that `1 + δ` is a unit. Then
  `β − β⁻¹ = z − z e`.

So the correct counit and the coefficient need not be computed: both are forced by closing up one
strand. With these relations, those of `StrandTangle.lean` and the braid relations, `β_i` and `e_i`
satisfy all relations of the Birman–Murakami–Wenzl algebra.

Base ring (§7c): an arbitrary commutative ring. Sorry-free.

-- Ref: [birmanwenzl1989] Trans. Amer. Math. Soc. 313 (1989) 249–273
-/

set_option autoImplicit false

universe v u

namespace QOU.HeckeTemperleyLieb.BraidedTensorPowerAction

open CategoryTheory MonoidalCategory

variable {K : Type*} [CommRing K] {C : Type u} [Category.{v} C] [Preadditive C] [Linear K C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C]

/-! ## 1. Closing up a strand -/

section Linearity

variable {X : C}

theorem strand_add (f g : X ⊗ X ⟶ X ⊗ X) : ∀ (n : ℕ) (i : Fin n),
    strand (f + g) n i = strand f n i + strand g n i
  | 0, i => i.elim0
  | n + 1, i => by
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · change head (f + g) _ = head f _ + head g _
        simp [head]
      · exact (congrArg (X ◁ ·) (strand_add f g n i)).trans
          (MonoidalPreadditive.whiskerLeft_add _ _)

theorem strand_smul (a : K) (f : X ⊗ X ⟶ X ⊗ X) : ∀ (n : ℕ) (i : Fin n),
    strand (a • f) n i = a • strand f n i
  | 0, i => i.elim0
  | n + 1, i => by
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · change head (a • f) _ = a • head f _
        simp [head, MonoidalLinear.smul_whiskerRight]
      · exact (congrArg (X ◁ ·) (strand_smul a f n i)).trans
          (MonoidalLinear.whiskerLeft_smul _ _ _)

end Linearity

section Close

variable (X : C) [ExactPairing X X]

/-- `g : X ⊗ X ⟶ 𝟙` on the last two strands, after a cup on the first two. -/
def bend (g : X ⊗ X ⟶ 𝟙_ C) : X ⟶ X :=
  (λ_ X).inv ≫ η_ X X ▷ X ≫ (α_ X X X).hom ≫ X ◁ g ≫ (ρ_ X).hom

omit [Preadditive C] [MonoidalPreadditive C] in
/-- Every `g : X ⊗ X ⟶ 𝟙` is the counit after an endomorphism of the second factor. -/
theorem whiskerLeft_bend (g : X ⊗ X ⟶ 𝟙_ C) : X ◁ bend X g ≫ ε_ X X = g := by
  have h2 := ExactPairing.coevaluation_evaluation X X
  calc X ◁ bend X g ≫ ε_ X X
      = 𝟙 _ ⊗≫ X ◁ η_ X X ▷ X ⊗≫ ((X ⊗ X) ◁ g ≫ ε_ X X ▷ 𝟙_ C) ⊗≫ 𝟙 _ := by
        simp only [bend]; monoidal
    _ = 𝟙 _ ⊗≫ (X ◁ η_ X X ≫ (α_ X X X).inv ≫ ε_ X X ▷ X) ▷ X ⊗≫ g := by
        rw [whisker_exchange]; monoidal
    _ = g := by rw [h2]; monoidal

/-- An endomorphism of `X ⊗ X`, closed up on the first strand. -/
def close (f : X ⊗ X ⟶ X ⊗ X) : X ⟶ X :=
  (λ_ X).inv ≫ η_ X X ▷ X ≫ (α_ X X X).hom ≫ X ◁ f ≫ (α_ X X X).inv ≫ ε_ X X ▷ X ≫ (λ_ X).hom

omit [Linear K C] [MonoidalLinear K C] in
theorem close_add (f g : X ⊗ X ⟶ X ⊗ X) : close X (f + g) = close X f + close X g := by
  simp [close, MonoidalPreadditive.whiskerLeft_add]

omit [Linear K C] [MonoidalLinear K C] in
theorem close_sub (f g : X ⊗ X ⟶ X ⊗ X) : close X (f - g) = close X f - close X g := by
  rw [eq_sub_iff_add_eq, ← close_add, sub_add_cancel]

theorem close_smul (a : K) (f : X ⊗ X ⟶ X ⊗ X) : close X (a • f) = a • close X f := by
  simp [close, MonoidalLinear.whiskerLeft_smul]

omit [Preadditive C] [MonoidalPreadditive C] in
/-- A cup after `g`, closed up. -/
theorem close_cup (g : X ⊗ X ⟶ 𝟙_ C) : close X (g ≫ η_ X X) = bend X g := by
  have h2 := ExactPairing.coevaluation_evaluation X X
  simp only [close, bend, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [reassoc_of% h2]
  simp

omit [Preadditive C] [MonoidalPreadditive C] in
theorem bend_counit : bend X (ε_ X X) = 𝟙 X := by
  have h1 := ExactPairing.evaluation_coevaluation X X
  rw [bend, reassoc_of% h1]; simp

theorem close_id {δ : K} (hδ : η_ X X ≫ ε_ X X = δ • 𝟙 (𝟙_ C)) :
    close X (𝟙 (X ⊗ X)) = δ • 𝟙 X := by
  have : close X (𝟙 (X ⊗ X)) = (λ_ X).inv ≫ (η_ X X ≫ ε_ X X) ▷ X ≫ (λ_ X).hom := by
    simp [close]
  rw [this, hδ]
  simp [MonoidalLinear.smul_whiskerRight]

end Close

/-! ## 2. The braiding -/

variable (X : C) [ExactPairing X X] [BraidedCategory C]

omit [Preadditive C] [MonoidalPreadditive C] in
/-- Closing up a crossing gives a curl. -/
theorem close_braiding : close X (β_ X X).hom =
    (ρ_ X).inv ≫ X ◁ η_ X X ≫ (α_ X X X).inv ≫ ((β_ X X).inv ≫ ε_ X X) ▷ X ≫ (λ_ X).hom := by
  have h : η_ X X ▷ X ≫ (α_ X X X).hom ≫ X ◁ (β_ X X).hom ≫ (α_ X X X).inv =
      (λ_ X).hom ≫ (ρ_ X).inv ≫ X ◁ η_ X X ≫ (α_ X X X).inv ≫ (β_ X X).inv ▷ X := by
    rw [← cancel_mono ((β_ X X).hom ▷ X), ← cancel_mono (α_ X X X).hom]
    simpa [← comp_whiskerRight_assoc] using cup_slide X
  simp only [close]
  rw [reassoc_of% h]
  simp

omit [Preadditive C] [MonoidalPreadditive C] in
theorem close_braiding_inv : close X (β_ X X).inv =
    (ρ_ X).inv ≫ X ◁ η_ X X ≫ (α_ X X X).inv ≫ ((β_ X X).hom ≫ ε_ X X) ▷ X ≫ (λ_ X).hom := by
  have h : η_ X X ▷ X ≫ (α_ X X X).hom ≫ X ◁ (β_ X X).inv =
      (λ_ X).hom ≫ (ρ_ X).inv ≫ X ◁ η_ X X ≫ (α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫
        (α_ X X X).hom := by
    rw [← cancel_mono (X ◁ (β_ X X).hom)]
    have := cup_slide' X
    simp only [Category.assoc, this]
    simp [← MonoidalCategory.whiskerLeft_comp]
  simp only [close]
  rw [reassoc_of% h]
  simp

omit [Preadditive C] [MonoidalPreadditive C] in
/-- A curl on a cap is a curl on a cup. -/
theorem bend_braiding : bend X ((β_ X X).hom ≫ ε_ X X) =
    (ρ_ X).inv ≫ X ◁ (η_ X X ≫ (β_ X X).hom) ≫ (α_ X X X).inv ≫ ε_ X X ▷ X ≫ (λ_ X).hom := by
  have h1 : η_ X X ▷ X ≫ (α_ X X X).hom ≫ X ◁ (β_ X X).hom =
      (λ_ X).hom ≫ (ρ_ X).inv ≫ X ◁ η_ X X ≫ (α_ X X X).inv ≫ (β_ X X).inv ▷ X ≫
        (α_ X X X).hom := by
    rw [← cancel_mono (α_ X X X).inv, ← cancel_mono ((β_ X X).hom ▷ X),
      ← cancel_mono (α_ X X X).hom]
    simpa [← comp_whiskerRight_assoc] using cup_slide X
  have h2 : (β_ X X).inv ▷ X ≫ (α_ X X X).hom ≫ X ◁ ε_ X X ≫ (ρ_ X).hom =
      (α_ X X X).hom ≫ X ◁ (β_ X X).hom ≫ (α_ X X X).inv ≫ ε_ X X ▷ X ≫ (λ_ X).hom := by
    rw [← cancel_epi ((β_ X X).hom ▷ X), ← cancel_epi (α_ X X X).inv]
    have := cap_slide X
    simp only [reassoc_of% this]
    simp [← comp_whiskerRight_assoc]
  simp only [bend, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [reassoc_of% h1, h2]
  simp

variable {r : Kˣ} (hr : η_ X X ≫ (β_ X X).hom = (r : K) • η_ X X)

include hr

/-- **The cap has the eigenvalue of the cup.** -/
theorem braiding_cap : (β_ X X).hom ≫ ε_ X X = (r : K) • ε_ X X := by
  have h2 := ExactPairing.coevaluation_evaluation X X
  have h : bend X ((β_ X X).hom ≫ ε_ X X) = (r : K) • 𝟙 X := by
    rw [bend_braiding, hr]
    simp only [MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul]
    rw [reassoc_of% h2]; simp
  rw [← whiskerLeft_bend X ((β_ X X).hom ≫ ε_ X X), h]
  simp [MonoidalLinear.whiskerLeft_smul]

theorem braiding_inv_cap : (β_ X X).inv ≫ ε_ X X = ((r⁻¹ : Kˣ) : K) • ε_ X X := by
  rw [Iso.inv_comp_eq, Linear.comp_smul, braiding_cap X hr, smul_smul, Units.inv_mul, one_smul]

theorem braiding_capCup : (β_ X X).hom ≫ capCup X = (r : K) • capCup X := by
  rw [capCup, ← Category.assoc, braiding_cap X hr, Linear.smul_comp]

omit [MonoidalPreadditive C] [MonoidalLinear K C] in
theorem capCup_braiding : capCup X ≫ (β_ X X).hom = (r : K) • capCup X := by
  rw [capCup, Category.assoc, hr, Linear.comp_smul]

theorem close_braiding_eq : close X (β_ X X).hom = ((r⁻¹ : Kˣ) : K) • 𝟙 X := by
  have h2 := ExactPairing.coevaluation_evaluation X X
  rw [close_braiding, braiding_inv_cap X hr]
  simp only [MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul]
  rw [reassoc_of% h2]; simp

theorem close_braiding_inv_eq : close X (β_ X X).inv = (r : K) • 𝟙 X := by
  have h2 := ExactPairing.coevaluation_evaluation X X
  rw [close_braiding_inv, braiding_cap X hr]
  simp only [MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul]
  rw [reassoc_of% h2]; simp

/-- **The skein relation.** If `β − β⁻¹` is a scalar plus a multiple of a map through the unit
object that ends in the cup, then it is `z (1 − e)`. -/
theorem skein_of_cap {δ z a : K} (hδ : η_ X X ≫ ε_ X X = δ • 𝟙 (𝟙_ C)) (hu : IsUnit (1 + δ))
    (ε₀ : X ⊗ X ⟶ 𝟙_ C)
    (hs : (β_ X X).hom - (β_ X X).inv = z • 𝟙 (X ⊗ X) + a • (ε₀ ≫ η_ X X)) :
    (β_ X X).hom - (β_ X X).inv = z • 𝟙 (X ⊗ X) - z • capCup X := by
  -- close up one strand
  have h1 : a • bend X ε₀ = (((r⁻¹ : Kˣ) : K) - r - z * δ) • 𝟙 X := by
    have := congrArg (close X) hs
    rw [close_sub, close_add, close_smul, close_smul, close_braiding_eq X hr,
      close_braiding_inv_eq X hr, close_id X hδ, close_cup] at this
    rw [sub_smul, sub_smul, this, smul_smul]; abel
  set κ : K := ((r⁻¹ : Kˣ) : K) - r - z * δ with hκ
  have h2 : a • (ε₀ ≫ η_ X X) = κ • capCup X := by
    have : a • ε₀ = κ • ε_ X X := by
      rw [← whiskerLeft_bend X ε₀, ← Linear.smul_comp, ← MonoidalLinear.whiskerLeft_smul, h1]
      simp [MonoidalLinear.whiskerLeft_smul]
    rw [← Linear.smul_comp, this, Linear.smul_comp, capCup]
  -- evaluate on the cup
  have h3 : η_ X X ≫ (β_ X X).inv = ((r⁻¹ : Kˣ) : K) • η_ X X := by
    rw [Iso.comp_inv_eq, Linear.smul_comp, hr, smul_smul, Units.inv_mul, one_smul]
  have h4 : (z + κ) • η_ X X = 0 := by
    have := congrArg (η_ X X ≫ ·) (hs.trans (congrArg _ h2))
    simp only [Preadditive.comp_sub, Preadditive.comp_add, Linear.comp_smul, hr, h3,
      Category.comp_id, capCup] at this
    rw [← Category.assoc, hδ, Linear.smul_comp, Category.id_comp, smul_smul, ← sub_smul,
      ← add_smul, ← sub_eq_zero, ← sub_smul] at this
    obtain ⟨w, hw⟩ := hu
    have e : (w : K) * (z + κ) = -(((r : K) - ((r⁻¹ : Kˣ) : K)) - (z + κ * δ)) := by
      rw [hw, hκ]; ring
    rw [← one_smul K ((z + κ) • η_ X X), ← Units.inv_mul w, mul_smul, smul_smul (w : K), e,
      neg_smul, this, neg_zero, smul_zero]
  have h5 : z • capCup X + κ • capCup X = 0 := by
    rw [← add_smul, capCup, ← Linear.comp_smul, h4, Limits.comp_zero]
  rw [hs, h2, sub_eq_add_neg, ← eq_neg_of_add_eq_zero_right h5]

/-- **Closing up between two caps**: `e_i β_j e_i = r⁻¹ e_i`. -/
theorem strand_ete {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 1 = j) :
    strand (capCup X) n i ≫ strand (β_ X X).hom n j ≫ strand (capCup X) n i =
        ((r⁻¹ : Kˣ) : K) • strand (capCup X) n i ∧
      strand (capCup X) n j ≫ strand (β_ X X).hom n i ≫ strand (capCup X) n j =
        ((r⁻¹ : Kˣ) : K) • strand (capCup X) n j := by
  have key : ∀ i : Fin n, strand (capCup X) n i =
      ((r⁻¹ : Kˣ) : K) • (strand (β_ X X).hom n i ≫ strand (capCup X) n i) := fun i => by
    rw [strand_comp, braiding_capCup X hr, strand_smul, smul_smul, Units.inv_mul, one_smul]
  obtain ⟨a, b⟩ := capCup_cross_cross X h
  obtain ⟨c, d⟩ := capCup_capCup X h
  constructor
  · refine (congrArg (fun x => strand (capCup X) n i ≫ strand (β_ X X).hom n j ≫ x) (key i)).trans ?_
    simp only [Linear.comp_smul]
    rw [← Category.assoc (strand (β_ X X).hom n j), ← Category.assoc, a, Category.assoc, c]
  · refine (congrArg (fun x => strand (capCup X) n j ≫ strand (β_ X X).hom n i ≫ x) (key j)).trans ?_
    simp only [Linear.comp_smul]
    rw [← Category.assoc (strand (β_ X X).hom n i), ← Category.assoc, b, Category.assoc, d]

end QOU.HeckeTemperleyLieb.BraidedTensorPowerAction
