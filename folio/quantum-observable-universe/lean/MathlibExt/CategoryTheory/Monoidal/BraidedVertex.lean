import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

/-!
# Eigenvalues of the braiding on trivalent vertices

A morphism `z : Z ⟶ M ⊗ M` with `z ≫ β = s • z` is a vertex with braiding eigenvalue `s`. Insert a
cup `N : 1 ⟶ J ⊗ J` in the middle and project `M ⊗ J` and `J ⊗ M` onto an object `I`. The result is
a vertex `Z ⟶ I ⊗ I`, and its braiding eigenvalue is `s * r / κ`, where `r` is the eigenvalue of
the cup and `κ` the monodromy of `M` and `J` on `I`.

* `half_twist`: the identity between the two ways to write the half twist of four strands;
* `insertCup`, `insertCup_braiding`: the vertex and its eigenvalue.

-- Ref: [kirillov-ostrik2002] §3 and §6
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory BraidedCategory

namespace CategoryTheory.BraidedVertex

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The half twist of the four strands `M, J, J', M'`, in two ways. -/
theorem half_twist (M J J' M' : C) :
    (β_ (M ⊗ J) (J' ⊗ M')).hom ≫ ((β_ J' M').hom ⊗ₘ (β_ M J).hom) =
      (α_ M J (J' ⊗ M')).hom ≫ M ◁ (α_ J J' M').inv ≫ M ◁ (β_ J J').hom ▷ M' ≫
        M ◁ (β_ (J' ⊗ J) M').hom ≫ (α_ M M' (J' ⊗ J)).inv ≫ (β_ M M').hom ▷ (J' ⊗ J) ≫
        (α_ M' M (J' ⊗ J)).hom ≫ M' ◁ (β_ M (J' ⊗ J)).hom ≫ M' ◁ (α_ J' J M).hom ≫
        (α_ M' J' (J ⊗ M)).inv := by
  simp only [braiding_tensor_left_hom, braiding_tensor_right_hom, tensorHom_def]
  calc _ = 𝟙 _ ⊗≫ M ◁ (β_ J J').hom ▷ M' ⊗≫ ((β_ M J').hom ▷ (J ⊗ M') ≫
          (J' ⊗ M) ◁ (β_ J M').hom) ⊗≫ J' ◁ (β_ M M').hom ▷ J ⊗≫ (β_ J' M').hom ▷ M ▷ J ⊗≫
          M' ◁ J' ◁ (β_ M J).hom ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ M ◁ (β_ J J').hom ▷ M' ⊗≫ M ◁ J' ◁ (β_ J M').hom ⊗≫
          ((β_ M J').hom ▷ M' ⊗≫ J' ◁ (β_ M M').hom ⊗≫ (β_ J' M').hom ▷ M) ▷ J ⊗≫
          M' ◁ J' ◁ (β_ M J).hom ⊗≫ 𝟙 _ := by rw [← whisker_exchange]; monoidal
    _ = _ := by rw [yang_baxter']; monoidal

variable {M J I Z : C}

/-- Insert the cup `N` in the middle of the vertex `z` and project `M ⊗ J` and `J ⊗ M` to `I`. The
projection of `J ⊗ M` is the braiding followed by the projection of `M ⊗ J`. -/
def insertCup (z : Z ⟶ M ⊗ M) (N : 𝟙_ C ⟶ J ⊗ J) (P : M ⊗ J ⟶ I) : Z ⟶ I ⊗ I :=
  z ≫ M ◁ (λ_ M).inv ≫ M ◁ N ▷ M ≫ M ◁ (α_ J J M).hom ≫ (α_ M J (J ⊗ M)).inv ≫
    (P ⊗ₘ ((β_ J M).hom ≫ P))

section Linear

variable {K : Type*} [CommRing K] [Preadditive C] [Linear K C] [MonoidalPreadditive C]
  [MonoidalLinear K C]

/-- **The braiding eigenvalue of the vertex with an inserted cup.** -/
theorem insertCup_braiding {z : Z ⟶ M ⊗ M} {N : 𝟙_ C ⟶ J ⊗ J} {P : M ⊗ J ⟶ I} {s r κ : K}
    (hz : z ≫ (β_ M M).hom = s • z) (hN : N ≫ (β_ J J).hom = r • N)
    (hP : (β_ M J).hom ≫ (β_ J M).hom ≫ P = κ • P) :
    κ • (insertCup z N P ≫ (β_ I I).hom) = (s * r) • insertCup z N P := by
  have h1 : κ • ((P ⊗ₘ ((β_ J M).hom ≫ P)) ≫ (β_ I I).hom) =
      (β_ (M ⊗ J) (J ⊗ M)).hom ≫ ((β_ J M).hom ⊗ₘ (β_ M J).hom) ≫
        (P ⊗ₘ ((β_ J M).hom ≫ P)) := by
    rw [braiding_naturality, tensorHom_comp_tensorHom, hP, ← Linear.comp_smul]
    congr 1
    rw [tensorHom_def, tensorHom_def, MonoidalLinear.whiskerLeft_smul, Linear.comp_smul]
  have h2 : N ▷ M ≫ (β_ (J ⊗ J) M).hom = (λ_ M).hom ≫ (ρ_ M).inv ≫ M ◁ N := by
    rw [braiding_naturality_left, braiding_tensorUnit_left]; simp
  have h3 : M ◁ N ≫ (β_ M (J ⊗ J)).hom = (ρ_ M).hom ≫ (λ_ M).inv ≫ N ▷ M := by
    rw [braiding_naturality_right, braiding_tensorUnit_right]; simp
  unfold insertCup
  generalize (P ⊗ₘ ((β_ J M).hom ≫ P)) = Q at h1 ⊢
  calc _ = z ≫ M ◁ (λ_ M).inv ≫ M ◁ N ▷ M ≫ M ◁ (α_ J J M).hom ≫ (α_ M J (J ⊗ M)).inv ≫
          (κ • (Q ≫ (β_ I I).hom)) := by simp only [Category.assoc, Linear.comp_smul]
    _ = z ≫ M ◁ (λ_ M).inv ≫ M ◁ (N ≫ (β_ J J).hom) ▷ M ≫ M ◁ (β_ (J ⊗ J) M).hom ≫
          (α_ M M (J ⊗ J)).inv ≫ (β_ M M).hom ▷ (J ⊗ J) ≫ (α_ M M (J ⊗ J)).hom ≫
          M ◁ (β_ M (J ⊗ J)).hom ≫ M ◁ (α_ J J M).hom ≫ (α_ M J (J ⊗ M)).inv ≫ Q := by
        rw [h1, reassoc_of% half_twist M J J M]
        simp
    _ = r • (z ≫ M ◁ (λ_ M).inv ≫ M ◁ (N ▷ M ≫ (β_ (J ⊗ J) M).hom) ≫
          (α_ M M (J ⊗ J)).inv ≫ (β_ M M).hom ▷ (J ⊗ J) ≫ (α_ M M (J ⊗ J)).hom ≫
          M ◁ (β_ M (J ⊗ J)).hom ≫ M ◁ (α_ J J M).hom ≫ (α_ M J (J ⊗ M)).inv ≫ Q) := by
        rw [hN]
        simp only [MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul,
          Linear.smul_comp, Linear.comp_smul, MonoidalCategory.whiskerLeft_comp, Category.assoc]
    _ = r • ((z ≫ (β_ M M).hom) ≫ M ◁ (ρ_ M).inv ≫ M ◁ (M ◁ N ≫ (β_ M (J ⊗ J)).hom) ≫
          M ◁ (α_ J J M).hom ≫ (α_ M J (J ⊗ M)).inv ≫ Q) := by
        rw [h2]
        congr 1
        calc _ = z ≫ (ρ_ (M ⊗ M)).inv ≫ ((M ⊗ M) ◁ N ≫ (β_ M M).hom ▷ (J ⊗ J)) ≫
              (α_ M M (J ⊗ J)).hom ≫ M ◁ (β_ M (J ⊗ J)).hom ≫ M ◁ (α_ J J M).hom ≫
              (α_ M J (J ⊗ M)).inv ≫ Q := by monoidal
          _ = _ := by rw [whisker_exchange]; monoidal
    _ = _ := by
        rw [h3, hz]
        simp only [Linear.smul_comp, smul_smul, mul_comm r s]
        congr 2
        monoidal

end Linear

/-! ### Closing the inserted cup again -/

section Close

variable {V V' W : C} [ExactPairing J J]

/-- Split off the two middle strands and close them. -/
def closeCup (ι : W ⟶ V ⊗ J) (y : Z ⟶ W ⊗ W) : Z ⟶ V ⊗ V :=
  y ≫ (ι ⊗ₘ (ι ≫ (β_ J V).inv)) ⊗≫ V ◁ ε_ J J ▷ V ⊗≫ 𝟙 _

/-- The two halves of the idempotent of the cup: the cap half. -/
def capHalf (ι : V ⟶ V' ⊗ J) : V ⊗ J ⟶ V' := ι ▷ J ⊗≫ V' ◁ ε_ J J ⊗≫ 𝟙 _

/-- The cup half. -/
def cupHalf (P : V' ⊗ J ⟶ V) : V' ⟶ V ⊗ J := 𝟙 _ ⊗≫ V' ◁ η_ J J ⊗≫ P ▷ J

/-- The mirror of the cap half. -/
def capHalf' (ι : V ⟶ V' ⊗ J) : J ⊗ V ⟶ V' :=
  J ◁ (ι ≫ (β_ J V').inv) ⊗≫ ε_ J J ▷ V' ⊗≫ 𝟙 _

/-- The mirror of the cup half. -/
def cupHalf' (P : V' ⊗ J ⟶ V) : V' ⟶ J ⊗ V :=
  𝟙 _ ⊗≫ η_ J J ▷ V' ⊗≫ J ◁ ((β_ J V').hom ≫ P)

omit [BraidedCategory C] in
theorem cup_capHalf (ι : V ⟶ V' ⊗ J) :
    V ◁ η_ J J ⊗≫ capHalf ι ▷ J = 𝟙 _ ⊗≫ ι := by
  unfold capHalf
  calc _ = 𝟙 _ ⊗≫ (V ◁ η_ J J ≫ ι ▷ (J ⊗ J)) ⊗≫ V' ◁ ε_ J J ▷ J ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ ι ⊗≫ V' ◁ (J ◁ η_ J J ⊗≫ ε_ J J ▷ J) ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
    _ = _ := by rw [ExactPairing.coevaluation_evaluation'']; monoidal

theorem cup_capHalf' (ι : V ⟶ V' ⊗ J) :
    η_ J J ▷ V ⊗≫ J ◁ capHalf' ι = 𝟙 _ ⊗≫ (ι ≫ (β_ J V').inv) := by
  unfold capHalf'
  generalize ι ≫ (β_ J V').inv = ι'
  calc _ = 𝟙 _ ⊗≫ (η_ J J ▷ V ≫ (J ⊗ J) ◁ ι') ⊗≫ J ◁ ε_ J J ▷ V' ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ ι' ⊗≫ (η_ J J ▷ J ⊗≫ J ◁ ε_ J J) ▷ V' ⊗≫ 𝟙 _ := by
        rw [← whisker_exchange]; monoidal
    _ = _ := by rw [ExactPairing.evaluation_coevaluation'']; monoidal

omit [BraidedCategory C] in
theorem cupHalf_cap (P : V' ⊗ J ⟶ V) :
    cupHalf P ▷ J ⊗≫ V ◁ ε_ J J = P ⊗≫ 𝟙 _ := by
  unfold cupHalf
  calc _ = 𝟙 _ ⊗≫ V' ◁ η_ J J ▷ J ⊗≫ (P ▷ (J ⊗ J) ≫ V ◁ ε_ J J) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ V' ◁ (η_ J J ▷ J ⊗≫ J ◁ ε_ J J) ⊗≫ P ⊗≫ 𝟙 _ := by
        rw [← whisker_exchange]; monoidal
    _ = _ := by rw [ExactPairing.evaluation_coevaluation'']; monoidal

theorem cupHalf_cap' (P : V' ⊗ J ⟶ V) :
    J ◁ cupHalf' P ⊗≫ ε_ J J ▷ V = ((β_ J V').hom ≫ P) ⊗≫ 𝟙 _ := by
  unfold cupHalf'
  generalize (β_ J V').hom ≫ P = P'
  calc _ = 𝟙 _ ⊗≫ J ◁ η_ J J ▷ V' ⊗≫ ((J ⊗ J) ◁ P' ≫ ε_ J J ▷ V) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ (J ◁ η_ J J ⊗≫ ε_ J J ▷ J) ▷ V' ⊗≫ P' ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
    _ = _ := by rw [ExactPairing.coevaluation_evaluation'']; monoidal

/-- Insert the cup, apply `f` and `g` to the two halves, and close the cup. -/
def between (z : Z ⟶ V ⊗ V) (f : V ⊗ J ⟶ V ⊗ J) (g : J ⊗ V ⟶ J ⊗ V) : Z ⟶ V ⊗ V :=
  z ⊗≫ V ◁ η_ J J ▷ V ⊗≫ (f ⊗ₘ g) ⊗≫ V ◁ ε_ J J ▷ V ⊗≫ 𝟙 _

omit [BraidedCategory C] in
theorem between_left (z : Z ⟶ V ⊗ V) (ι : V ⟶ V' ⊗ J) (P : V' ⊗ J ⟶ V) (hι : ι ≫ P = 𝟙 V) :
    between z (capHalf ι ≫ cupHalf P) (𝟙 _) = z := by
  unfold between
  calc _ = z ⊗≫ (V ◁ η_ J J ⊗≫ capHalf ι ▷ J) ▷ V ⊗≫
        (cupHalf P ▷ J ⊗≫ V ◁ ε_ J J) ▷ V ⊗≫ 𝟙 _ := by rw [tensorHom_id]; monoidal
    _ = z ≫ (ι ≫ P) ▷ V := by rw [cup_capHalf, cupHalf_cap]; monoidal
    _ = _ := by rw [hι]; simp

theorem between_right (z : Z ⟶ V ⊗ V) (ι : V ⟶ V' ⊗ J) (P : V' ⊗ J ⟶ V) (hι : ι ≫ P = 𝟙 V) :
    between z (𝟙 _) (capHalf' ι ≫ cupHalf' P) = z := by
  unfold between
  calc _ = z ⊗≫ V ◁ (η_ J J ▷ V ⊗≫ J ◁ capHalf' ι) ⊗≫
        V ◁ (J ◁ cupHalf' P ⊗≫ ε_ J J ▷ V) ⊗≫ 𝟙 _ := by rw [id_tensorHom]; monoidal
    _ = z ≫ V ◁ (ι ≫ (β_ J V').inv ≫ (β_ J V').hom ≫ P) := by
        rw [cup_capHalf', cupHalf_cap']; monoidal
    _ = _ := by rw [Iso.inv_hom_id_assoc, hι]; simp

theorem between_both (z : Z ⟶ V ⊗ V) (ι : V ⟶ V' ⊗ J) (P : V' ⊗ J ⟶ V) :
    between z (capHalf ι ≫ cupHalf P) (capHalf' ι ≫ cupHalf' P) =
      insertCup (closeCup ι z) (η_ J J) P := by
  have h1 : V ◁ η_ J J ▷ V ⊗≫ (capHalf ι ⊗ₘ capHalf' ι) =
      𝟙 _ ⊗≫ (ι ⊗ₘ (ι ≫ (β_ J V').inv)) ⊗≫ V' ◁ ε_ J J ▷ V' ⊗≫ 𝟙 _ := by
    calc _ = 𝟙 _ ⊗≫ (V ◁ η_ J J ⊗≫ capHalf ι ▷ J) ▷ V ⊗≫ V' ◁ capHalf' ι := by
          rw [tensorHom_def]; monoidal
      _ = _ := by rw [cup_capHalf, capHalf', tensorHom_def]; monoidal
  have h2 : (cupHalf P ⊗ₘ cupHalf' P) ⊗≫ V ◁ ε_ J J ▷ V =
      𝟙 _ ⊗≫ V' ◁ η_ J J ▷ V' ⊗≫ (P ⊗ₘ ((β_ J V').hom ≫ P)) ⊗≫ 𝟙 _ := by
    calc _ = V' ◁ cupHalf' P ⊗≫ (cupHalf P ▷ J ⊗≫ V ◁ ε_ J J) ▷ V ⊗≫ 𝟙 _ := by
          rw [tensorHom_def']; monoidal
      _ = _ := by rw [cupHalf_cap, cupHalf', tensorHom_def']; monoidal
  unfold between
  rw [← tensorHom_comp_tensorHom]
  calc _ = z ⊗≫ (V ◁ η_ J J ▷ V ⊗≫ (capHalf ι ⊗ₘ capHalf' ι)) ≫
        ((cupHalf P ⊗ₘ cupHalf' P) ⊗≫ V ◁ ε_ J J ▷ V) ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [h1, h2, insertCup, closeCup]; monoidal

variable {K : Type*} [CommRing K] [Preadditive C] [Linear K C] [MonoidalPreadditive C]
  [MonoidalLinear K C]

/-- Under the braiding the cap half goes to its mirror, up to the eigenvalue of the cap. -/
theorem braiding_capHalf (ι : V ⟶ V' ⊗ J) {r : K} (hE : (β_ J J).hom ≫ ε_ J J = r • ε_ J J) :
    (β_ J V).hom ≫ capHalf ι = r • capHalf' ι := by
  obtain ⟨ι', rfl⟩ : ∃ ι', ι = ι' ≫ (β_ J V').hom := ⟨ι ≫ (β_ J V').inv, by simp⟩
  have h : (β_ (J ⊗ J) V').hom ≫ V' ◁ ε_ J J = ε_ J J ▷ V' ≫ (β_ (𝟙_ C) V').hom :=
    (braiding_naturality_left _ _).symm
  rw [braiding_tensorUnit_left] at h
  unfold capHalf capHalf'
  calc _ = ((β_ J V).hom ≫ (ι' ≫ (β_ J V').hom) ▷ J) ⊗≫ V' ◁ ε_ J J ⊗≫ 𝟙 _ := by monoidal
    _ = J ◁ (ι' ≫ (β_ J V').hom) ⊗≫ (β_ J V').hom ▷ J ⊗≫ V' ◁ ((β_ J J).hom ≫ ε_ J J) ⊗≫
          𝟙 _ := by
        rw [← braiding_naturality_right, braiding_tensor_right_hom]; monoidal
    _ = r • (J ◁ (ι' ≫ (β_ J V').hom) ⊗≫ (β_ J V').hom ▷ J ⊗≫ V' ◁ ε_ J J ⊗≫ 𝟙 _) := by
        rw [hE]
        simp only [monoidalComp, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp,
          Linear.comp_smul]
    _ = r • (J ◁ ι' ⊗≫ ((β_ (J ⊗ J) V').hom ≫ V' ◁ ε_ J J) ⊗≫ 𝟙 _) := by
        rw [braiding_tensor_left_hom]; congr 1; monoidal
    _ = _ := by rw [h, Category.assoc, Iso.hom_inv_id, Category.comp_id]; congr 1; monoidal

/-- Under the inverse braiding the cup half goes to its mirror. -/
theorem cupHalf_braiding (P : V' ⊗ J ⟶ V) {r : K} (hN : η_ J J ≫ (β_ J J).hom = r • η_ J J) :
    cupHalf' P ≫ (β_ J V).hom = r • cupHalf P := by
  have h : η_ J J ▷ V' ≫ (β_ (J ⊗ J) V').hom = (β_ (𝟙_ C) V').hom ≫ V' ◁ η_ J J :=
    braiding_naturality_left _ _
  rw [braiding_tensorUnit_left] at h
  unfold cupHalf cupHalf'
  calc _ = 𝟙 _ ⊗≫ η_ J J ▷ V' ⊗≫ J ◁ (β_ J V').hom ⊗≫ (J ◁ P ≫ (β_ J V).hom) := by monoidal
    _ = 𝟙 _ ⊗≫ (η_ J J ▷ V' ≫ (β_ (J ⊗ J) V').hom) ⊗≫ V' ◁ (β_ J J).hom ⊗≫ P ▷ J := by
        rw [braiding_naturality_right, braiding_tensor_right_hom, braiding_tensor_left_hom]
        monoidal
    _ = 𝟙 _ ⊗≫ V' ◁ (η_ J J ≫ (β_ J J).hom) ⊗≫ P ▷ J := by rw [h]; monoidal
    _ = _ := by
        rw [hN]
        simp only [monoidalComp, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp,
          Linear.comp_smul]

omit [BraidedCategory C] in
theorem between_sub (z : Z ⟶ V ⊗ V) (f : V ⊗ J ⟶ V ⊗ J) (g : J ⊗ V ⟶ J ⊗ V) (a : K) :
    between z (𝟙 (V ⊗ J) - a • f) (𝟙 (J ⊗ V) - a • g) =
      between z (𝟙 (V ⊗ J)) (𝟙 (J ⊗ V)) - a • between z f (𝟙 (J ⊗ V)) -
        a • between z (𝟙 (V ⊗ J)) g + a ^ 2 • between z f g := by
  unfold between
  simp only [sub_eq_add_neg, ← neg_smul, monoidalComp, tensorHom_def,
    MonoidalPreadditive.whiskerLeft_add, MonoidalPreadditive.add_whiskerRight,
    Preadditive.comp_add, Preadditive.add_comp, MonoidalLinear.whiskerLeft_smul,
    MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul, smul_add, smul_smul,
    pow_two, neg_mul_neg]
  abel

omit [BraidedCategory C] in
theorem between_one_one (z : Z ⟶ V ⊗ V) {δ : K} (hδ : η_ J J ≫ ε_ J J = δ • 𝟙 (𝟙_ C)) :
    between z (𝟙 (V ⊗ J)) (𝟙 (J ⊗ V)) = δ • z := by
  unfold between
  calc _ = z ⊗≫ V ◁ (η_ J J ≫ ε_ J J) ▷ V ⊗≫ 𝟙 _ := by
        rw [id_tensorHom_id]; monoidal
    _ = _ := by
        rw [hδ]
        simp only [monoidalComp, MonoidalLinear.whiskerLeft_smul, MonoidalLinear.smul_whiskerRight,
          Linear.smul_comp, Linear.comp_smul]
        congr 1
        monoidal

/-- **Closing the inserted cup.** If `V'`, `V`, `W` are three consecutive objects of the tower,
the idempotent of `W` in `V ⊗ J` being `1 - a • e`, then closing the cup that was inserted in `z`
gives `(δ - 2 a) z` and `a ^ 2` times the vertex that is obtained one step lower. -/
theorem closeCup_insertCup (z : Z ⟶ V ⊗ V) (ι : V ⟶ V' ⊗ J) (P : V' ⊗ J ⟶ V)
    (hι : ι ≫ P = 𝟙 V) (ι₁ : W ⟶ V ⊗ J) (P₁ : V ⊗ J ⟶ W) {a δ r : K}
    (h : P₁ ≫ ι₁ = 𝟙 _ - a • (capHalf ι ≫ cupHalf P))
    (hδ : η_ J J ≫ ε_ J J = δ • 𝟙 (𝟙_ C)) (hE : (β_ J J).hom ≫ ε_ J J = r • ε_ J J)
    (hN : η_ J J ≫ (β_ J J).hom = r • η_ J J) :
    closeCup ι₁ (insertCup z (η_ J J) P₁) =
      (δ - 2 * a) • z + a ^ 2 • insertCup (closeCup ι z) (η_ J J) P := by
  have h' : ((β_ J V).hom ≫ P₁) ≫ ι₁ ≫ (β_ J V).inv =
      𝟙 _ - a • (capHalf' ι ≫ cupHalf' P) := by
    have h3 : r • (cupHalf P ≫ (β_ J V).inv) = cupHalf' P := by
      rw [← Linear.smul_comp, ← cupHalf_braiding P hN]; simp
    calc _ = (β_ J V).hom ≫ (P₁ ≫ ι₁) ≫ (β_ J V).inv := by simp
      _ = 𝟙 _ - a • (((β_ J V).hom ≫ capHalf ι) ≫ cupHalf P ≫ (β_ J V).inv) := by
          rw [h]
          simp only [Preadditive.sub_comp, Preadditive.comp_sub, Linear.smul_comp,
            Linear.comp_smul, Category.id_comp, Iso.hom_inv_id, Category.assoc]
      _ = _ := by rw [braiding_capHalf ι hE, Linear.smul_comp, ← Linear.comp_smul, h3]
  have h1 : closeCup ι₁ (insertCup z (η_ J J) P₁) =
      between z (P₁ ≫ ι₁) (((β_ J V).hom ≫ P₁) ≫ ι₁ ≫ (β_ J V).inv) := by
    unfold closeCup insertCup between
    rw [← tensorHom_comp_tensorHom]
    monoidal
  rw [h1, h, h', between_sub, between_one_one z hδ, between_left z ι P hι, between_right z ι P hι,
    between_both, sub_smul, two_mul, add_smul]
  abel

omit [BraidedCategory C] in
/-- The two halves compose to a scalar, one step up the tower. -/
theorem cupHalf_capHalf (ι : V ⟶ V' ⊗ J) (P : V' ⊗ J ⟶ V) (hι : ι ≫ P = 𝟙 V) (ι₁ : W ⟶ V ⊗ J)
    (P₁ : V ⊗ J ⟶ W) {a δ : K} (h : P₁ ≫ ι₁ = 𝟙 _ - a • (capHalf ι ≫ cupHalf P))
    (hδ : η_ J J ≫ ε_ J J = δ • 𝟙 (𝟙_ C)) :
    cupHalf P₁ ≫ capHalf ι₁ = (δ - a) • 𝟙 V := by
  have h1 : 𝟙 _ ⊗≫ V ◁ (η_ J J ≫ ε_ J J) ⊗≫ 𝟙 _ = δ • 𝟙 V := by
    rw [hδ]
    simp only [monoidalComp, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul]
    congr 1
    monoidal
  have h2 : 𝟙 _ ⊗≫ V ◁ η_ J J ⊗≫ (capHalf ι ≫ cupHalf P) ▷ J ⊗≫ V ◁ ε_ J J ⊗≫ 𝟙 _ = 𝟙 V := by
    calc _ = 𝟙 _ ⊗≫ (V ◁ η_ J J ⊗≫ capHalf ι ▷ J) ⊗≫ (cupHalf P ▷ J ⊗≫ V ◁ ε_ J J) ⊗≫
          𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ (ι ≫ P) ⊗≫ 𝟙 _ := by rw [cup_capHalf, cupHalf_cap]; monoidal
      _ = _ := by rw [hι]; monoidal
  calc _ = 𝟙 _ ⊗≫ V ◁ η_ J J ⊗≫ (P₁ ≫ ι₁) ▷ J ⊗≫ V ◁ ε_ J J ⊗≫ 𝟙 _ := by
        unfold cupHalf capHalf; monoidal
    _ = 𝟙 _ ⊗≫ V ◁ (η_ J J ≫ ε_ J J) ⊗≫ 𝟙 _ - a • (𝟙 _ ⊗≫ V ◁ η_ J J ⊗≫
          (capHalf ι ≫ cupHalf P) ▷ J ⊗≫ V ◁ ε_ J J ⊗≫ 𝟙 _) := by
        rw [h, sub_eq_add_neg, ← neg_smul, sub_eq_add_neg, ← neg_smul]
        simp only [monoidalComp, MonoidalPreadditive.add_whiskerRight, Preadditive.comp_add,
          Preadditive.add_comp, MonoidalLinear.smul_whiskerRight, Linear.smul_comp,
          Linear.comp_smul]
        congr 1
        monoidal
    _ = _ := by rw [h1, h2, sub_smul]

omit [BraidedCategory C] [MonoidalPreadditive C] [MonoidalLinear K C] in
/-- **The recursion of the tower.** Let `V ⊗ J` be the direct sum of `W` and `V'`, without
morphisms between `W` and `V'` and with scalar endomorphisms of `V'`. If the two halves on `V'`
compose to the unit `t`, the idempotent of `W` is `1 - t⁻¹ e`. -/
theorem idem_eq (ι : V ⟶ V' ⊗ J) (P : V' ⊗ J ⟶ V) (ι₁ : W ⟶ V ⊗ J) (P₁ : V ⊗ J ⟶ W)
    (i₂ : V' ⟶ V ⊗ J) (r₂ : V ⊗ J ⟶ V') (h2 : i₂ ≫ r₂ = 𝟙 V') (hs : P₁ ≫ ι₁ + r₂ ≫ i₂ = 𝟙 _)
    (hz : ∀ f : W ⟶ V', f = 0) (hz' : ∀ f : V' ⟶ W, f = 0)
    (he : ∀ f : V' ⟶ V', ∃ c : K, f = c • 𝟙 V')
    (hi : Function.Injective fun c : K => c • 𝟙 V') {a t : K} (hat : a * t = 1)
    (ht : cupHalf P ≫ capHalf ι = t • 𝟙 V') :
    P₁ ≫ ι₁ = 𝟙 _ - a • (capHalf ι ≫ cupHalf P) := by
  obtain ⟨x, hx⟩ := he (i₂ ≫ capHalf ι)
  obtain ⟨y, hy⟩ := he (cupHalf P ≫ r₂)
  have h3 : capHalf ι = x • r₂ := by
    rw [← Category.id_comp (capHalf ι), ← hs, Preadditive.add_comp, Category.assoc, hz (ι₁ ≫ _),
      Limits.comp_zero, zero_add, Category.assoc, hx, Linear.comp_smul, Category.comp_id]
  have h4 : cupHalf P = y • i₂ := by
    rw [← Category.comp_id (cupHalf P), ← hs, Preadditive.comp_add, ← Category.assoc,
      hz' (_ ≫ P₁), Limits.zero_comp, zero_add, ← Category.assoc, hy, Linear.smul_comp,
      Category.id_comp]
  have h5 : x * y = t := hi (by
    show (x * y) • 𝟙 V' = t • 𝟙 V'
    rw [← ht, h3, h4, Linear.smul_comp, Linear.comp_smul, h2, smul_smul, mul_comm])
  rw [h3, h4, Linear.smul_comp, Linear.comp_smul, smul_smul, smul_smul, mul_assoc, h5, hat,
    one_smul, ← hs]
  abel

omit [BraidedCategory C] [MonoidalPreadditive C] [MonoidalLinear K C] in
/-- At the bottom of the tower the two halves are the cup and the cap. -/
theorem cupHalf_capHalf_unit {δ : K} (hδ : η_ J J ≫ ε_ J J = δ • 𝟙 (𝟙_ C)) :
    cupHalf (λ_ J).hom ≫ capHalf (λ_ J).inv = δ • 𝟙 (𝟙_ C) := by
  calc _ = 𝟙 _ ⊗≫ (η_ J J ≫ ε_ J J) ⊗≫ 𝟙 _ := by unfold cupHalf capHalf; monoidal
    _ = _ := by
        rw [hδ]
        simp only [monoidalComp, Linear.smul_comp, Linear.comp_smul]
        congr 1
        monoidal

/-- Closing a cup inserted in the vertex of the unit object. -/
theorem closeCup_insertCup_unit (z : Z ⟶ 𝟙_ C ⊗ 𝟙_ C) {δ : K}
    (hδ : η_ J J ≫ ε_ J J = δ • 𝟙 (𝟙_ C)) :
    closeCup (λ_ J).inv (insertCup z (η_ J J) (λ_ J).hom) = δ • z := by
  rw [← between_one_one z hδ]
  unfold closeCup insertCup between
  have h : ((β_ J (𝟙_ C)).hom ≫ (λ_ J).hom) ≫ (λ_ J).inv ≫ (β_ J (𝟙_ C)).inv = 𝟙 _ := by simp
  rw [← h, ← (λ_ J).hom_inv_id, ← tensorHom_comp_tensorHom]
  monoidal

omit [MonoidalPreadditive C] [MonoidalLinear K C] in
theorem closeCup_smul (ι : W ⟶ V ⊗ J) (c : K) (y : Z ⟶ W ⊗ W) :
    closeCup ι (c • y) = c • closeCup ι y := by
  simp only [closeCup, monoidalComp, Linear.smul_comp]

omit [ExactPairing J J] [MonoidalPreadditive C] [MonoidalLinear K C] in
theorem insertCup_smul (N : 𝟙_ C ⟶ J ⊗ J) (P : V ⊗ J ⟶ W) (c : K) (z : Z ⟶ V ⊗ V) :
    insertCup (c • z) N P = c • insertCup z N P := by
  simp only [insertCup, Linear.smul_comp]

end Close

end CategoryTheory.BraidedVertex
