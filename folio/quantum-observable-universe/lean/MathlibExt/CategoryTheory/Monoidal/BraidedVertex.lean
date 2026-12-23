import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Linear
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

end CategoryTheory.BraidedVertex
