import MathlibExt.StrandDuality
import MathlibExt.StrandBraidStep

/-!
# Adding a strand on the right

`wr g` is `g` on the first `k` of `k + 1` copies, through `snoc`. It sends crossings of neighbours
to crossings of neighbours (`Crossing.wr`), and every crossing of `k + 2` copies is either the last
one or comes from the first `k + 1` copies (`crossing_cases_right`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- `g` on the first `k` of `k + 1` copies. -/
def wr {Y : C} {k : ℕ} (g : copies Y k ⟶ copies Y k) : copies Y (k + 1) ⟶ copies Y (k + 1) :=
  (snoc Y k).inv ≫ g ▷ Y ≫ (snoc Y k).hom

theorem wr_id {Y : C} {k : ℕ} : wr (𝟙 (copies Y k)) = 𝟙 _ := by simp [wr]

theorem wr_comp {Y : C} {k : ℕ} (g g' : copies Y k ⟶ copies Y k) : wr (g ≫ g') = wr g ≫ wr g' := by
  simp [wr]

theorem wr_whiskerLeft {Y : C} {k : ℕ} (g : copies Y k ⟶ copies Y k) :
    wr (Y ◁ g) = Y ◁ wr g := by
  simp only [wr, snoc, Iso.trans_inv, Iso.trans_hom, whiskerLeftIso_inv, whiskerLeftIso_hom,
    Category.assoc, MonoidalCategory.whiskerLeft_comp]
  rw [← associator_inv_naturality_middle_assoc, Iso.inv_hom_id_assoc]

omit [BraidedCategory C] in
theorem wr_aux {Y Z W : C} (b : Y ⊗ Y ⟶ Y ⊗ Y) (s : Z ⊗ Y ≅ W) :
    Y ◁ Y ◁ s.inv ≫ (α_ Y Y (Z ⊗ Y)).inv ≫ b ▷ (Z ⊗ Y) ≫ (α_ Y Y (Z ⊗ Y)).hom ≫ Y ◁ Y ◁ s.hom
      = (α_ Y Y W).inv ≫ b ▷ W ≫ (α_ Y Y W).hom := by
  rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc,
    associator_naturality_right_assoc, ← MonoidalCategory.whiskerLeft_comp,
    ← MonoidalCategory.whiskerLeft_comp, Iso.inv_hom_id]
  simp

theorem wr_firstCrossing (Y : C) (k : ℕ) : wr (firstCrossing Y k) = firstCrossing Y (k + 1) := by
  simp only [wr, snoc, firstCrossing, Iso.trans_inv, Iso.trans_hom, whiskerLeftIso_inv,
    whiskerLeftIso_hom, Category.assoc, MonoidalCategory.whiskerLeft_comp, comp_whiskerRight]
  rw [← wr_aux (β_ Y Y).hom (snoc Y k)]
  monoidal

/-- The crossing of the last two of `n + 2` copies. -/
def lastCrossing (Y : C) : ∀ n, copies Y (n + 2) ⟶ copies Y (n + 2)
  | 0 => firstCrossing Y 0
  | n + 1 => Y ◁ lastCrossing Y n

theorem Crossing.wr {Y : C} : ∀ {n : ℕ} {g : copies Y n ⟶ copies Y n}, Crossing Y n g →
    Crossing Y (n + 1) (MathlibExt.ForceOfAStrand.wr g)
  | _, _, .first k => by
    have := wr_firstCrossing Y k
    simp only [firstCrossing] at this
    rw [this]; exact .first (k + 1)
  | _, _, .later h => by rw [wr_whiskerLeft]; exact .later (Crossing.wr h)

theorem lastCrossing_crossing (Y : C) : ∀ n, Crossing Y (n + 2) (lastCrossing Y n)
  | 0 => .first 0
  | n + 1 => .later (lastCrossing_crossing Y n)

/-- A crossing of neighbours is the last one or comes from the first copies. -/
theorem crossing_cases_right {Y : C} : ∀ {n : ℕ} {g : copies Y (n + 2) ⟶ copies Y (n + 2)},
    Crossing Y (n + 2) g →
      g = lastCrossing Y n ∨ ∃ g', Crossing Y (n + 1) g' ∧ g = MathlibExt.ForceOfAStrand.wr g'
  | 0, _, .first 0 => .inl rfl
  | 0, _, .later h => (no_crossing_one h).elim
  | n + 1, _, .first _ => .inr ⟨_, .first n, by
      have := wr_firstCrossing Y n
      simp only [firstCrossing] at this
      exact this.symm⟩
  | n + 1, _, .later h => by
    rcases crossing_cases_right h with e | ⟨g', hg', e⟩
    · exact .inl (by rw [e]; rfl)
    · exact .inr ⟨Y ◁ g', .later hg', by rw [e, wr_whiskerLeft]⟩

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

theorem wr_sub {Y : C} {k : ℕ} (g g' : copies Y k ⟶ copies Y k) : wr (g - g') = wr g - wr g' := by
  have e : (g - g') ▷ Y = g ▷ Y - g' ▷ Y := (tensorRight Y).map_sub
  rw [wr, e, Preadditive.sub_comp, Preadditive.comp_sub]; rfl

theorem wr_smul {Y : C} {k : ℕ} (t : R) (g : copies Y k ⟶ copies Y k) : wr (t • g) = t • wr g := by
  simp [wr, MonoidalLinear.smul_whiskerRight]

theorem Acts.wr {c z : R} {Y : C} {k : ℕ} {g : copies Y k ⟶ copies Y k} (h : Acts c Y k g z) :
    Acts c Y (k + 1) (MathlibExt.ForceOfAStrand.wr g) z := by
  induction h with
  | id => rw [wr_id]; exact .id _
  | crossing h => exact .crossing h.wr
  | comp _ _ h h' => rw [wr_comp]; exact .comp h h'
  | sub _ _ h h' => rw [wr_sub]; exact .sub h h'
  | smul t _ h => rw [wr_smul]; exact .smul t h

end MathlibExt.ForceOfAStrand
