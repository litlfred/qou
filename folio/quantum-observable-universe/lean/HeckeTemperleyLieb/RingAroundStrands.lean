import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic
import Mathlib.Tactic.Module

/-!
# A ring around a bundle of strands

`I` is a self-dual object of a braided monoidal category, with cup `η` and cap `ε`. `ringAt η ε W : W ⟶ W` is a closed
`I`-strand that goes once around `W`.

* `ringAt_natural`: the ring slides along every morphism.
* `ringAt_tensor`: if the crossing of `I` with itself is `A·1 + B·(ε ≫ η)` and a closed loop is `δ`, then
  `ring(W ⊗ I) = (A²δ + 2AB)·M_W + B²·(ring(W) ⊗ I)`, with `M_W` the double crossing of `W` and `I`.
* `mono_tensor`: the double crossing of `W ⊗ I` with `I` is `M_W` between two crossings.

-- Ref: [habiro2000] §5 (the Hopf pairing); [kauffman-lins1994] ch. 9.
-/

open CategoryTheory MonoidalCategory

namespace QOU.HeckeTemperleyLieb.RingAround

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] {I : C}

/-- The double crossing of `W` with `I`. -/
def mono (W I : C) : W ⊗ I ⟶ W ⊗ I := (β_ W I).hom ≫ (β_ I W).hom

/-- A closed `I`-strand around `W`. -/
def ringAt (η : 𝟙_ C ⟶ I ⊗ I) (ε : I ⊗ I ⟶ 𝟙_ C) (W : C) : W ⟶ W :=
  𝟙 _ ⊗≫ W ◁ η ⊗≫ mono W I ▷ I ⊗≫ W ◁ ε ⊗≫ 𝟙 _

theorem mono_natural {W W' : C} (f : W ⟶ W') (I : C) : f ▷ I ≫ mono W' I = mono W I ≫ f ▷ I := by
  simp [mono]

theorem ringAt_natural (η : 𝟙_ C ⟶ I ⊗ I) (ε : I ⊗ I ⟶ 𝟙_ C) {W W' : C} (f : W ⟶ W') :
    f ≫ ringAt η ε W' = ringAt η ε W ≫ f := by
  unfold ringAt
  calc _ = 𝟙 _ ⊗≫ (f ▷ 𝟙_ C ≫ W' ◁ η) ⊗≫ mono W' I ▷ I ⊗≫ W' ◁ ε ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ W ◁ η ⊗≫ (f ▷ I ≫ mono W' I) ▷ I ⊗≫ W' ◁ ε ⊗≫ 𝟙 _ := by
      rw [← whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ W ◁ η ⊗≫ mono W I ▷ I ⊗≫ (f ▷ (I ⊗ I) ≫ W' ◁ ε) ⊗≫ 𝟙 _ := by
      rw [mono_natural]; monoidal
    _ = _ := by rw [← whisker_exchange]; monoidal

/-- The double crossing of `W ⊗ I` with `I`. -/
theorem mono_tensor (W I : C) :
    mono (W ⊗ I) I = 𝟙 _ ⊗≫ W ◁ (β_ I I).hom ⊗≫ mono W I ▷ I ⊗≫ W ◁ (β_ I I).hom ⊗≫ 𝟙 _ := by
  unfold mono
  rw [BraidedCategory.braiding_tensor_left_hom, BraidedCategory.braiding_tensor_right_hom]
  monoidal

/-- Around the unit object the ring is a closed loop. -/
theorem ringAt_unit (η : 𝟙_ C ⟶ I ⊗ I) (ε : I ⊗ I ⟶ 𝟙_ C) : ringAt η ε (𝟙_ C) = η ≫ ε := by
  have h : mono (𝟙_ C) I = 𝟙 _ := by simp [mono]
  unfold ringAt; rw [h]; monoidal

section Linear

variable {K : Type*} [CommRing K] [Preadditive C] [Linear K C] [MonoidalPreadditive C] [MonoidalLinear K C]

/-- **The ring around one more strand.** -/
theorem ringAt_tensor {η : 𝟙_ C ⟶ I ⊗ I} {ε : I ⊗ I ⟶ 𝟙_ C} {δ A B : K} (hloop : η ≫ ε = δ • 𝟙 _)
    (h1 : I ◁ η ⊗≫ ε ▷ I = (ρ_ I).hom ≫ (λ_ I).inv) (h2 : η ▷ I ⊗≫ I ◁ ε = (λ_ I).hom ≫ (ρ_ I).inv)
    (hσ : (β_ I I).hom = A • 𝟙 _ + B • (ε ≫ η)) (W : C) :
    ringAt η ε (W ⊗ I) = (A * A * δ + 2 * (A * B)) • mono W I + (B * B) • ringAt η ε W ▷ I := by
  have key : ringAt η ε (W ⊗ I) = 𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ W ◁ (β_ I I).hom ▷ I ⊗≫ mono W I ▷ (I ⊗ I) ⊗≫
      W ◁ (β_ I I).hom ▷ I ⊗≫ (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I) := by
    unfold ringAt; rw [mono_tensor]; monoidal
  have t1 : 𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ mono W I ▷ (I ⊗ I) ⊗≫ (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I) = δ • mono W I := by
    calc _ = 𝟙 (W ⊗ I) ⊗≫ ((W ⊗ I) ◁ η ≫ mono W I ▷ (I ⊗ I)) ⊗≫ (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I) := by monoidal
      _ = mono W I ⊗≫ (W ⊗ I) ◁ (η ≫ ε) ⊗≫ 𝟙 (W ⊗ I) := by rw [whisker_exchange]; monoidal
      _ = _ := by
        rw [hloop]; simp only [monoidalComp, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul]
        congr 1; monoidal
  have s1 : 𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ W ◁ ε ▷ I ⊗≫ 𝟙 (W ⊗ I) = 𝟙 (W ⊗ I) := by
    calc _ = 𝟙 (W ⊗ I) ⊗≫ W ◁ (I ◁ η ⊗≫ ε ▷ I) ⊗≫ 𝟙 (W ⊗ I) := by monoidal
      _ = _ := by rw [h1]; monoidal
  have s2 : 𝟙 (W ⊗ I) ⊗≫ W ◁ η ▷ I ⊗≫ (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I) = 𝟙 (W ⊗ I) := by
    calc _ = 𝟙 (W ⊗ I) ⊗≫ W ◁ (η ▷ I ⊗≫ I ◁ ε) ⊗≫ 𝟙 (W ⊗ I) := by monoidal
      _ = _ := by rw [h2]; monoidal
  have t2 : 𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ W ◁ (ε ≫ η) ▷ I ⊗≫ mono W I ▷ (I ⊗ I) ⊗≫ (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I) = mono W I := by
    calc _ = (𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ W ◁ ε ▷ I ⊗≫ 𝟙 (W ⊗ I)) ⊗≫ W ◁ η ▷ I ⊗≫
          (mono W I ▷ (I ⊗ I) ≫ (W ⊗ I) ◁ ε) ⊗≫ 𝟙 (W ⊗ I) := by monoidal
      _ = (𝟙 (W ⊗ I) ⊗≫ W ◁ η ▷ I ⊗≫ (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I)) ⊗≫ mono W I := by
        rw [s1, ← whisker_exchange]; monoidal
      _ = _ := by rw [s2]; monoidal
  have t3 : 𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ mono W I ▷ (I ⊗ I) ⊗≫ W ◁ (ε ≫ η) ▷ I ⊗≫ (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I) = mono W I := by
    calc _ = 𝟙 (W ⊗ I) ⊗≫ ((W ⊗ I) ◁ η ≫ mono W I ▷ (I ⊗ I)) ⊗≫ W ◁ ε ▷ I ⊗≫
          (𝟙 (W ⊗ I) ⊗≫ W ◁ η ▷ I ⊗≫ (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I)) := by monoidal
      _ = mono W I ⊗≫ (𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ W ◁ ε ▷ I ⊗≫ 𝟙 (W ⊗ I)) := by
        rw [s2, whisker_exchange]; monoidal
      _ = _ := by rw [s1]; monoidal
  have t4 : 𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ W ◁ (ε ≫ η) ▷ I ⊗≫ mono W I ▷ (I ⊗ I) ⊗≫ W ◁ (ε ≫ η) ▷ I ⊗≫
      (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I) = ringAt η ε W ▷ I := by
    calc _ = (𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ W ◁ ε ▷ I ⊗≫ 𝟙 (W ⊗ I)) ⊗≫ ringAt η ε W ▷ I ⊗≫
          (𝟙 (W ⊗ I) ⊗≫ W ◁ η ▷ I ⊗≫ (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I)) := by unfold ringAt; monoidal
      _ = _ := by rw [s1, s2]; monoidal
  have t1' : 𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ W ◁ 𝟙 (I ⊗ I) ▷ I ⊗≫ mono W I ▷ (I ⊗ I) ⊗≫ W ◁ 𝟙 (I ⊗ I) ▷ I ⊗≫
      (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I) = δ • mono W I := by rw [← t1]; monoidal
  have t2' : 𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ W ◁ (ε ≫ η) ▷ I ⊗≫ mono W I ▷ (I ⊗ I) ⊗≫ W ◁ 𝟙 (I ⊗ I) ▷ I ⊗≫
      (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I) = mono W I := by refine Eq.trans ?_ t2; monoidal
  have t3' : 𝟙 (W ⊗ I) ⊗≫ (W ⊗ I) ◁ η ⊗≫ W ◁ 𝟙 (I ⊗ I) ▷ I ⊗≫ mono W I ▷ (I ⊗ I) ⊗≫ W ◁ (ε ≫ η) ▷ I ⊗≫
      (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I) = mono W I := by refine Eq.trans ?_ t3; monoidal
  rw [key, hσ]
  simp only [monoidalComp, MonoidalPreadditive.whiskerLeft_add, MonoidalPreadditive.add_whiskerRight,
    MonoidalLinear.whiskerLeft_smul, MonoidalLinear.smul_whiskerRight, Preadditive.add_comp, Preadditive.comp_add,
    Linear.smul_comp, Linear.comp_smul] at t1' t2' t3' t4 ⊢
  rw [t1', t2', t3', t4]
  module

end Linear

end QOU.HeckeTemperleyLieb.RingAround
