import HeckeTemperleyLieb.MeanderDeterminant
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.Tactic.CategoryTheory.Monoidal.PureCoherence
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

/-!
# The universal Temperley–Lieb category and its planar states, every item

`universal_temperley_lieb_every_item` states the page `ex:universal-temperley-lieb-vacuum-ring`: the endomorphisms of the empty object,
the two snake identities and the loop in the Temperley–Lieb category; the four-strand Gram matrix in every linear monoidal category with
a snake sign; the independence of the two states; and the meander determinant for every number of strands.
-/

set_option autoImplicit false

universe v u w

namespace QOU.HeckeTemperleyLieb.Meander

open CategoryTheory MonoidalCategory RTL QOU.HeckeTemperleyLieb.TLRect Polynomial
open MathlibExt.QuantumSL2 (Arc)

section FourStrands

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {X : C} (η : 𝟙_ C ⟶ X ⊗ X) (e : X ⊗ X ⟶ 𝟙_ C)

/-- `∪ ⊗ ∪`. -/
def stateS : 𝟙_ C ⟶ (X ⊗ X) ⊗ (X ⊗ X) := (λ_ (𝟙_ C)).inv ≫ (η ⊗ₘ η)

/-- `(id ⊗ ∪ ⊗ id) ∘ ∪`. -/
def stateT : 𝟙_ C ⟶ (X ⊗ X) ⊗ (X ⊗ X) :=
  η ≫ X ◁ ((λ_ X).inv ≫ η ▷ X) ≫ X ◁ (α_ X X X).hom ≫ (α_ X X (X ⊗ X)).inv

/-- `∩ ⊗ ∩`. -/
def costateS : (X ⊗ X) ⊗ (X ⊗ X) ⟶ 𝟙_ C := (e ⊗ₘ e) ≫ (λ_ (𝟙_ C)).hom

/-- `∩ ∘ (id ⊗ ∩ ⊗ id)`. -/
def costateT : (X ⊗ X) ⊗ (X ⊗ X) ⟶ 𝟙_ C :=
  (α_ X X (X ⊗ X)).hom ≫ X ◁ (α_ X X X).inv ≫ X ◁ (e ▷ X ≫ (λ_ X).hom) ≫ e

/-- `(∩ ⊗ id)(id ⊗ ∪)`. -/
def zigzag : X ⟶ X := (ρ_ X).inv ≫ X ◁ η ≫ (α_ X X X).inv ≫ e ▷ X ≫ (λ_ X).hom

theorem stateT_costateS : stateT η ≫ costateS e = η ≫ zigzag η e ▷ X ≫ e := by
  rw [stateT, costateS, zigzag, tensorHom_def]
  monoidal

theorem stateS_costateT : stateS η ≫ costateT e = η ≫ X ◁ zigzag η e ≫ e := by
  rw [stateS, costateT, zigzag, tensorHom_def]
  monoidal

variable {R : Type w} [CommRing R] [Preadditive C] [Linear R C] [MonoidalPreadditive C] [MonoidalLinear R C]

/-- **The four-strand Gram matrix** in a linear monoidal category with loop value `d` and snake sign `ν`. -/
theorem four_strands {d ν : R} (hd : η ≫ e = d • 𝟙 _) (hν : zigzag η e = ν • 𝟙 X) :
    stateS η ≫ costateS e = d ^ 2 • 𝟙 _ ∧ stateT η ≫ costateS e = (ν * d) • 𝟙 _ ∧ stateS η ≫ costateT e = (ν * d) • 𝟙 _ ∧
      stateT η ≫ costateT e = d ^ 2 • 𝟙 _ := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [stateS, costateS, Category.assoc, ← Category.assoc (η ⊗ₘ η), tensorHom_comp_tensorHom, hd, tensorHom_def,
      MonoidalLinear.smul_whiskerRight, id_whiskerRight, MonoidalLinear.whiskerLeft_smul, whiskerLeft_id, Linear.smul_comp,
      Category.id_comp, smul_smul, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Iso.inv_hom_id, sq]
  · rw [stateT_costateS, hν, MonoidalLinear.smul_whiskerRight, id_whiskerRight, Linear.smul_comp, Category.id_comp, Linear.comp_smul, hd,
      smul_smul]
  · rw [stateS_costateT, hν, MonoidalLinear.whiskerLeft_smul, whiskerLeft_id, Linear.smul_comp, Category.id_comp, Linear.comp_smul, hd,
      smul_smul]
  · have h : stateT η ≫ costateT e = η ≫ X ◁ ((λ_ X).inv ≫ (η ≫ e) ▷ X ≫ (λ_ X).hom) ≫ e := by
      rw [stateT, costateT]
      monoidal
    rw [h, hd, MonoidalLinear.smul_whiskerRight, id_whiskerRight, Linear.smul_comp, Category.id_comp, Linear.comp_smul, Iso.inv_hom_id,
      MonoidalLinear.whiskerLeft_smul, whiskerLeft_id, Linear.smul_comp, Category.id_comp, Linear.comp_smul, hd, smul_smul, sq]

/-- **Independence.** If scalars act faithfully on the unit object and the determinant is a unit, a combination of the two states that
pairs to zero with both costates is zero in both coefficients. -/
theorem states_independent {d ν : R} (hd : η ≫ e = d • 𝟙 _) (hν : zigzag η e = ν • 𝟙 X) (hsq : ν ^ 2 = 1)
    (hf : ∀ a : R, a • 𝟙 (𝟙_ C) = 0 → a = 0) (hu : IsUnit (d * (d ^ 2 - 1))) (x y : R)
    (hS : (x • stateS η + y • stateT η) ≫ costateS e = 0) (hT : (x • stateS η + y • stateT η) ≫ costateT e = 0) :
    x = 0 ∧ y = 0 := by
  obtain ⟨g1, g2, g3, g4⟩ := four_strands η e hd hν
  have h1 : x * d ^ 2 + y * (ν * d) = 0 := hf _ (by
    simpa only [Preadditive.add_comp, Linear.smul_comp, g1, g2, smul_smul, ← add_smul] using hS)
  have h2 : x * (ν * d) + y * d ^ 2 = 0 := hf _ (by
    simpa only [Preadditive.add_comp, Linear.smul_comp, g3, g4, smul_smul, ← add_smul] using hT)
  obtain ⟨w, hw⟩ := hu.exists_right_inv
  constructor
  · linear_combination (w * d) * h1 - (w * ν) * h2 - x * hw + (w * d * x) * hsq
  · linear_combination (w * d) * h2 - (w * ν) * h1 - y * hw + (w * d * y) * hsq

end FourStrands

/-- **Every item of the page.** -/
theorem universal_temperley_lieb_every_item :
    -- the Temperley–Lieb category over `K` with loop value `δ`; the universal one is `K = ℤ[X]`, `δ = X`
    (∀ (K : Type u) [CommRing K] (δ : K),
      (∀ f : obj δ 0 ⟶ obj δ 0, ∃! a : K, f = a • 𝟙 (obj δ 0)) ∧ cupH (δ := δ) 0 ≫ capH 0 = δ • 𝟙 (obj δ 0) ∧
        cupH (δ := δ) 1 ≫ addMap δ (capH 0) = 𝟙 (obj δ 1) ∧ addMap δ (cupH 0) ≫ capH (δ := δ) 1 = 𝟙 (obj δ 1)) ∧
    -- four strands, in every linear monoidal category with a snake sign
    (∀ (C : Type u) [Category.{v} C] [MonoidalCategory C] (R : Type w) [CommRing R] [Preadditive C] [Linear R C] [MonoidalPreadditive C]
      [MonoidalLinear R C] (X : C) (η : 𝟙_ C ⟶ X ⊗ X) (e : X ⊗ X ⟶ 𝟙_ C) (d ν : R), η ≫ e = d • 𝟙 _ → zigzag η e = ν • 𝟙 X → ν ^ 2 = 1 →
      (stateS η ≫ costateS e = d ^ 2 • 𝟙 _ ∧ stateT η ≫ costateS e = (ν * d) • 𝟙 _ ∧ stateS η ≫ costateT e = (ν * d) • 𝟙 _ ∧
        stateT η ≫ costateT e = d ^ 2 • 𝟙 _) ∧ d ^ 2 * d ^ 2 - (ν * d) * (ν * d) = d ^ 2 * (d ^ 2 - 1) ∧
      ((∀ a : R, a • 𝟙 (𝟙_ C) = 0 → a = 0) → IsUnit (d * (d ^ 2 - 1)) →
        IsUnit (d ^ 2 * (d ^ 2 - 1)) ∧ ∀ x y : R, (x • stateS η + y • stateT η) ≫ costateS e = 0 →
          (x • stateS η + y • stateT η) ≫ costateT e = 0 → x = 0 ∧ y = 0)) ∧
    -- `2 n` strands
    (∀ (R : Type w) [CommRing R] (δ : R) (n : ℕ),
      (∀ D E : TLDiagram 0 (2 * n), dg (δ := δ) D ≫ dg (reflect E) = δ ^ loops D E • 𝟙 (obj δ 0)) ∧
      (∀ (v : TLDiagram 0 (2 * n) → R) (D : TLDiagram 0 (2 * n)), meanderOp δ (2 * n) v D = ∑ E, δ ^ loops D E * v E) ∧
      LinearMap.det (meanderOp δ (2 * n)) * ∏ i ∈ Finset.range n, (Chebyshev.S R i).eval δ ^ Fintype.card (Arc (2 * n) (2 * i + 2)) =
        ∏ i ∈ Finset.range n, (Chebyshev.S R (i + 1 : ℕ)).eval δ ^ Fintype.card (Arc (2 * n) (2 * i + 2)) ∧
      ∀ i < n, Fintype.card (Arc (2 * n) (2 * i + 2)) + (if i + 1 < n then (2 * n).choose (n - i - 2) else 0) =
        (2 * n).choose (n - i - 1)) := by
  refine ⟨fun K _ δ => ⟨fun f => ⟨f (TLDiagram.id 0), KaroubiTLWedderburn.end0_eq_smul f, fun a h => ?_⟩, cupH_capH 0, cup_snake δ 0,
    cap_snake δ 0⟩, fun C _ _ R _ _ _ _ _ X η e d ν hd hν hsq => ⟨four_strands η e hd hν, by linear_combination (-(d ^ 2)) * hsq,
      fun hf hu => ⟨?_, states_independent η e hd hν hsq hf hu⟩⟩, fun R _ δ n => ⟨fun D E => ?_, meanderOp_apply δ _, meander_det δ n,
        card_arc n⟩⟩
  · rw [h, hom_smul_apply, id_eq_dg]; simp [dg]
  · rw [show d ^ 2 * (d ^ 2 - 1) = d * (d * (d ^ 2 - 1)) by ring]
    exact (isUnit_of_mul_isUnit_left hu).mul hu
  · obtain ⟨x, L, hx, -⟩ := RTL.Assoc.comp_planar D (reflect E)
    rw [dg_comp hx, RTL.Assoc.comp_snd hx, show x = TLDiagram.id 0 from TLDiagram.ext' (List.eq_nil_of_length_eq_zero x.len), ← id_eq_dg]
    rfl

end QOU.HeckeTemperleyLieb.Meander
