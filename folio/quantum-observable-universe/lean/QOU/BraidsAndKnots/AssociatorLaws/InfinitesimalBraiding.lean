import QOU.BraidsAndKnots.AssociatorLaws
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# Infinitesimal braidings of a symmetric monoidal category

Bean `qou-tnz5`. An **infinitesimal braiding** (`InfBraiding`) of an additive symmetric monoidal
category is a natural endomorphism `t` of `X ⊗ Y` that is invariant under the symmetry and additive
in each argument: `t_{X⊗Y,Z} = t₁₃ + t₂₃`. The standard example is the action of the Casimir
element on tensor products of modules over a metric Lie algebra.

On `(X ⊗ Y) ⊗ Z` it gives three endomorphisms `t12`, `t23`, `t13`. The file proves the infinitesimal
braid relations: each of the three commutes with the sum of the other two (`comm12`, `comm23`,
`comm13`). Naturality of `t` against `t_{X,Y}` gives the first, additivity and symmetry the rest.

Base ring (§7c): none; `C` is an additive category. Sorry-free.

-- Ref: [kassel1995] Quantum Groups, Ch. XX
-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe v u

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory QOU.KZ.FuchsianFormal QOU.KZ.KZ4

variable {C : Type u} [Category.{v} C] [Preadditive C]

/-- Conjugation of an endomorphism by an isomorphism. -/
def conj {X Y : C} (i : X ≅ Y) (f : End Y) : End X := i.hom ≫ f ≫ i.inv

theorem conj_add {X Y : C} (i : X ≅ Y) (f g : End Y) : conj i (f + g) = conj i f + conj i g := by
  change i.hom ≫ (_ + _) ≫ i.inv = _ ≫ _ ≫ _ + _ ≫ _ ≫ _
  rw [Preadditive.add_comp, Preadditive.comp_add]

omit [Preadditive C] in
theorem conj_mul {X Y : C} (i : X ≅ Y) (f g : End Y) : conj i (f * g) = conj i f * conj i g := by
  simp [conj, End.mul_def]

omit [Preadditive C] in
theorem conj_comm {X Y : C} (i : X ≅ Y) {f g : End Y} (h : Commute f g) :
    Commute (conj i f) (conj i g) := by
  change _ * _ = _ * _
  rw [← conj_mul, ← conj_mul, h.eq]

omit [Preadditive C] in
theorem conj_conj {X Y Z : C} (i : X ≅ Y) (j : Y ≅ Z) (f : End Z) :
    conj i (conj j f) = conj (i ≪≫ j) f := by
  simp [conj]

variable [MonoidalCategory C]

variable (C) [SymmetricCategory C] in
/-- An **infinitesimal braiding** of an additive symmetric monoidal category. -/
structure InfBraiding where
  /-- The endomorphism `t_{X,Y}` of `X ⊗ Y`. -/
  t : ∀ X Y : C, End (X ⊗ Y)
  /-- Naturality in both arguments. -/
  natural : ∀ {X X' Y Y' : C} (f : X ⟶ X') (g : Y ⟶ Y'),
    (f ⊗ₘ g) ≫ t X' Y' = (show X ⊗ Y ⟶ X ⊗ Y from t X Y) ≫ (f ⊗ₘ g)
  /-- Invariance under the symmetry. -/
  symm : ∀ X Y : C, conj (β_ X Y) (t Y X) = t X Y
  /-- Additivity in the first argument: `t_{X⊗Y,Z} = t₁₃ + t₂₃`. -/
  tensor_left : ∀ X Y Z : C, t (X ⊗ Y) Z =
    conj (whiskerRightIso (β_ X Y) Z ≪≫ α_ Y X Z) (Y ◁ t X Z) + conj (α_ X Y Z) (X ◁ t Y Z)

namespace InfBraiding

variable [SymmetricCategory C] (I : InfBraiding C)

/-- `t` on the first two factors. -/
def t12 (X Y Z : C) : End ((X ⊗ Y) ⊗ Z) := I.t X Y ▷ Z
/-- `t` on the last two factors. -/
def t23 (X Y Z : C) : End ((X ⊗ Y) ⊗ Z) := conj (α_ X Y Z) (X ◁ I.t Y Z)
/-- `t` on the outer factors, moved past `Y` by the symmetry. -/
def t13 (X Y Z : C) : End ((X ⊗ Y) ⊗ Z) :=
  conj (whiskerRightIso (β_ X Y) Z ≪≫ α_ Y X Z) (Y ◁ I.t X Z)

/-- Additivity in the first argument. -/
theorem t_left (X Y Z : C) : I.t (X ⊗ Y) Z = I.t13 X Y Z + I.t23 X Y Z := I.tensor_left X Y Z

/-- `t₁₃` can also be moved past `Y` on the right. -/
theorem t13_eq (X Y Z : C) : I.t13 X Y Z =
    conj (α_ X Y Z ≪≫ whiskerLeftIso X (β_ Y Z) ≪≫ (α_ X Z Y).symm) (I.t12 X Z Y) := by
  have h : I.t12 X Z Y = conj (β_ (X ⊗ Z) Y) (Y ◁ I.t X Z) := by
    simp only [t12, conj]
    rw [← BraidedCategory.braiding_naturality_left_assoc]
    simp
  rw [h, conj_conj, t13]
  congr 1
  ext
  simp [BraidedCategory.braiding_tensor_left_hom, ← MonoidalCategory.whiskerLeft_comp_assoc]

/-- Additivity in the second argument: `t_{X,Y⊗Z} = t₁₂ + t₁₃`. -/
theorem t_right (X Y Z : C) : conj (α_ X Y Z) (I.t X (Y ⊗ Z)) = I.t12 X Y Z + I.t13 X Y Z := by
  have h12 : I.t12 X Y Z =
      conj (β_ (X ⊗ Y) Z ≪≫ whiskerLeftIso Z (β_ X Y)) (Z ◁ I.t Y X) := by
    rw [t12, ← I.symm X Y]
    simp only [conj, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv,
      Category.assoc, ← MonoidalCategory.whiskerLeft_comp_assoc]
    rw [← BraidedCategory.braiding_naturality_left_assoc]
    simp
  have h13 : I.t13 X Y Z =
      conj (whiskerRightIso (β_ X Y) Z ≪≫ α_ Y X Z ≪≫ whiskerLeftIso Y (β_ X Z))
        (Y ◁ I.t Z X) := by
    rw [t13, ← I.symm X Z]
    simp [conj]
  rw [← I.symm X (Y ⊗ Z), I.tensor_left Y Z X, conj_conj, conj_add, conj_conj, conj_conj, h12, h13]
  congr 2
  · ext
    simp only [Iso.trans_hom, whiskerRightIso_hom, whiskerLeftIso_hom]
    rw [← BraidedCategory.braiding_naturality_left]
    simp
  · ext
    simp

/-- `t₁₂` commutes with `t₁₃ + t₂₃`. -/
theorem comm12 (X Y Z : C) : Commute (I.t12 X Y Z) (I.t13 X Y Z + I.t23 X Y Z) := by
  rw [← t_left]
  have := I.natural (I.t X Y) (𝟙 Z)
  simpa [t12, Commute, SemiconjBy, End.mul_def, tensorHom_id] using this.symm

/-- `t₂₃` commutes with `t₁₂ + t₁₃`. -/
theorem comm23 (X Y Z : C) : Commute (I.t23 X Y Z) (I.t12 X Y Z + I.t13 X Y Z) := by
  rw [← t_right]
  apply conj_comm
  have := I.natural (𝟙 X) (I.t Y Z)
  simpa [Commute, SemiconjBy, End.mul_def, id_tensorHom] using this.symm

/-- `t₁₃` commutes with `t₁₂ + t₂₃`, by adding the other two relations. -/
theorem comm13 (X Y Z : C) : Commute (I.t13 X Y Z) (I.t12 X Y Z + I.t23 X Y Z) := by
  have h1 := (I.comm12 X Y Z).eq
  have h2 := (I.comm23 X Y Z).eq
  simp only [mul_add, add_mul] at h1 h2
  change _ * _ = _ * _
  simp only [mul_add, add_mul]
  have := congrArg₂ (· + ·) h1 h2
  simp only at this
  have e : ∀ a b c d p q : End ((X ⊗ Y) ⊗ Z),
      a + b + (c + d) = p + c + (b + q) → p + q = a + d := by
    intro a b c d p q h
    have h' : a + d + (b + c) = p + q + (b + c) := by
      rw [show a + d + (b + c) = a + b + (c + d) by abel, h]; abel
    exact (add_right_cancel h').symm
  apply e _ _ _ _ _ _ this

end InfBraiding

end QOU.KZ.AssociatorLaws
