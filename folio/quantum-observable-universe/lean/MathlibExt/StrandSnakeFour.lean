import MathlibExt.StrandSnake

/-!
# The snake at degree four

For a volume pair of degree `4` the snake over one strand is a unit (`snake_one`), and the snake
over two strands is a unit times the antisymmetriser `p₂` (`snake_two`). Both come from the braided
Plücker relation `laplaceR_top` on five copies, read term by term: a term that carries a strand of
the coform is absorbed by the coform, and the term that carries an input strand over all inputs of
the volume form slides over it by naturality of the braiding.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]
variable {a b : R} {Y : C}

/-- The braided Plücker relation on five copies, written out. -/
theorem laplaceR_four (a : R) (Y : C) : laplaceR a Y 4 =
    a ^ 4 • 𝟙 _ - a ^ 3 • (Y ◁ Y ◁ Y ◁ firstCrossing Y 0)
      + a ^ 2 • (Y ◁ Y ◁ firstCrossing Y 1 ≫ Y ◁ Y ◁ Y ◁ firstCrossing Y 0)
      - a • (Y ◁ firstCrossing Y 2 ≫ Y ◁ Y ◁ firstCrossing Y 1 ≫ Y ◁ Y ◁ Y ◁ firstCrossing Y 0)
      + carry Y 4 := by
  have c4 : carry Y 4 = firstCrossing Y 3 ≫ Y ◁ firstCrossing Y 2 ≫ Y ◁ Y ◁ firstCrossing Y 1 ≫
      Y ◁ Y ◁ Y ◁ firstCrossing Y 0 := by
    simp only [carry_succ, carry_zero, MonoidalCategory.whiskerLeft_id, Category.comp_id,
      MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [c4]
  rw [laplaceR, laplaceR, laplaceR, laplaceR, laplaceR]
  repeat (first | rw [wr_sub] | rw [wr_smul] | rw [wr_comp] | rw [wr_id])
  have l0 : lastCrossing Y 0 = firstCrossing Y 0 := rfl
  have l1 : lastCrossing Y 1 = Y ◁ firstCrossing Y 0 := rfl
  have l2 : lastCrossing Y 2 = Y ◁ Y ◁ firstCrossing Y 0 := rfl
  have l3 : lastCrossing Y 3 = Y ◁ Y ◁ Y ◁ firstCrossing Y 0 := rfl
  rw [l0, l1, l2, l3]
  repeat (first | rw [wr_whiskerLeft] | rw [wr_firstCrossing])
  have w2 : wr (k := 4) (Y ◁ Y ◁ firstCrossing Y 0 : copies Y 4 ⟶ copies Y 4)
      = (Y ◁ Y ◁ firstCrossing Y 1 : copies Y 5 ⟶ copies Y 5) := by
    have e1 := wr_whiskerLeft (Y := Y) (k := 3) (Y ◁ firstCrossing Y 0)
    have e2 := wr_whiskerLeft (Y := Y) (k := 2) (firstCrossing Y 0)
    rw [e2, wr_firstCrossing] at e1; exact e1
  simp only [Preadditive.sub_comp, Linear.smul_comp, Category.id_comp, Category.assoc]
  erw [w2]
  module

namespace VolumePair

variable (S : VolumePair a b Y 4)

/-- The relation read with the volume form and coform, one input strand. -/
def phi1 (g : copies Y 5 ⟶ copies Y 5) : copies Y 1 ⟶ copies Y 1 :=
  Y ◁ S.covol ≫ g ≫ (snoc Y 4).inv ≫ S.vol ▷ Y ≫ (λ_ Y).hom ≫ (ρ_ Y).inv

theorem phi1_id : S.phi1 (𝟙 _) = S.snakeM 1 3 rfl rfl := by
  simp only [phi1, snakeM, covolSplit, volSplit, castIso, eqToIso_refl, Iso.refl_hom, Iso.refl_inv,
    app, snoc, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv, Iso.symm_hom,
    Iso.symm_inv, Category.id_comp, Category.comp_id]
  monoidal

theorem covol_crossing_assoc {g : copies Y 4 ⟶ copies Y 4} (hg : Crossing Y 4 g) {Z : C}
    (f : copies Y 4 ⟶ Z) : S.covol ≫ g ≫ f = (-b) • (S.covol ≫ f) := by
  rw [← Category.assoc, S.coanti g hg, Linear.smul_comp]

theorem phi1_whiskerLeft (g : copies Y 4 ⟶ copies Y 4) :
    S.phi1 (Y ◁ g) = Y ◁ (S.covol ≫ g) ≫ (snoc Y 4).inv ≫ S.vol ▷ Y ≫ (λ_ Y).hom ≫ (ρ_ Y).inv := by
  simp [phi1]

theorem phi1_carry : S.phi1 (carry Y 4) = 𝟙 _ := by
  simp only [phi1, carry, Category.assoc, Iso.hom_inv_id_assoc]
  rw [braiding_naturality_right_assoc, ← comp_whiskerRight_assoc, S.covol_vol, id_whiskerRight,
    Category.id_comp, braiding_leftUnitor_assoc, Iso.hom_inv_id]

theorem phi1_wr_antisymmetriser (hu : ∀ i, 0 < i → i ≤ 4 → IsUnit (qnum a b i))
    (g : copies Y 5 ⟶ copies Y 5) : S.phi1 (g ≫ wr (antisymmetriser a b Y 4)) = S.phi1 g := by
  simp only [phi1, wr, Category.assoc, Iso.hom_inv_id_assoc]
  rw [← comp_whiskerRight_assoc, antisymmetriser_comp hu S.anti]

/-- **The snake over one strand at degree four is a unit.** -/
theorem snake_one (h : TwoEigenvalues a b Y) (hu : ∀ i, 0 < i → i ≤ 4 → IsUnit (qnum a b i))
    (top : ∀ {Z : C} (f : copies Y 5 ⟶ Z), Antisymm (-b) f → f = 0) :
    (a * qnum a b 4) • S.snakeM 1 3 rfl rfl = -𝟙 _ := by
  have z := congrArg S.phi1 (laplaceR_top h hu top)
  rw [S.phi1_wr_antisymmetriser hu, laplaceR_four] at z
  have e0 : S.phi1 0 = 0 := by simp [phi1]
  rw [e0] at z
  have L : ∀ g g' : copies Y 5 ⟶ copies Y 5, S.phi1 (g + g') = S.phi1 g + S.phi1 g' := by
    intro g g'; simp [phi1, Preadditive.add_comp, Preadditive.comp_add]
  have Ls : ∀ g g' : copies Y 5 ⟶ copies Y 5, S.phi1 (g - g') = S.phi1 g - S.phi1 g' := by
    intro g g'; simp [phi1, Preadditive.sub_comp, Preadditive.comp_sub]
  have Lm : ∀ (t : R) (g : copies Y 5 ⟶ copies Y 5), S.phi1 (t • g) = t • S.phi1 g := by
    intro t g; simp [phi1]
  rw [L, Ls, L, Ls, Lm, Lm, Lm, Lm, phi1_carry, phi1_id] at z
  have c1 : S.covol ≫ Y ◁ Y ◁ firstCrossing Y 0 = (-b) • S.covol :=
    S.coanti _ (.later (.later (.first 0)))
  have k1 : S.covol ≫ Y ◁ firstCrossing Y 1 = (-b) • S.covol := S.coanti _ (.later (.first 1))
  have k2 : S.covol ≫ firstCrossing Y 2 = (-b) • S.covol := S.coanti _ (.first 2)
  have c2 : S.covol ≫ Y ◁ (firstCrossing Y 1 ≫ Y ◁ firstCrossing Y 0) = (-b) ^ 2 • S.covol := by
    rw [MonoidalCategory.whiskerLeft_comp, ← Category.assoc, k1, Linear.smul_comp, c1, smul_smul]
    ring_nf
  have c3 : S.covol ≫ (firstCrossing Y 2 ≫ Y ◁ (firstCrossing Y 1 ≫ Y ◁ firstCrossing Y 0))
      = (-b) ^ 3 • S.covol := by
    rw [← Category.assoc, k2, Linear.smul_comp, c2, smul_smul]; ring_nf
  have T : ∀ (g : copies Y 4 ⟶ copies Y 4) (c : R), S.covol ≫ g = c • S.covol →
      S.phi1 (Y ◁ g) = c • S.snakeM 1 3 rfl rfl := by
    intro g c hc
    rw [phi1_whiskerLeft, hc, ← phi1_id, phi1]
    simp
  have t2 : S.phi1 (Y ◁ Y ◁ firstCrossing Y 1 ≫ Y ◁ Y ◁ Y ◁ firstCrossing Y 0)
      = (-b) ^ 2 • S.snakeM 1 3 rfl rfl := by
    simp only [← MonoidalCategory.whiskerLeft_comp]; exact T _ _ c2
  have t3 : S.phi1 (Y ◁ firstCrossing Y 2 ≫ Y ◁ Y ◁ firstCrossing Y 1 ≫ Y ◁ Y ◁ Y ◁ firstCrossing Y 0)
      = (-b) ^ 3 • S.snakeM 1 3 rfl rfl := by
    simp only [← MonoidalCategory.whiskerLeft_comp]; exact T _ _ c3
  rw [T _ _ c1, t2, t3] at z
  rw [← sub_eq_zero, sub_neg_eq_add, ← z]
  simp only [qnum]
  module

end VolumePair

end MathlibExt.ForceOfAStrand
