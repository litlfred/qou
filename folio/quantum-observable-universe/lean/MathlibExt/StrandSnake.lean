import MathlibExt.StrandOneStrandLaplace

/-!
# The snake over `m` strands

For a volume pair `S` of degree `n` split as `n = m + i = i + m`, the snake on `m` copies puts the
coform on the right, feeds the input and the first `i` strands of the coform to the volume form,
and keeps the last `m` strands of the coform:

  `x ↦ covol = (A, B)`, then `vol (x, A)`, output `B`.

`app m k : copies k ⊗ copies m ≅ copies (m + k)` puts copies side by side. The two splits of the
coform and of the volume form differ by the order of `m` and `i`, so they go through `castIso`.

This file proves that the snake is antisymmetric on both sides.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- `k` copies next to `m` copies are `m + k` copies. -/
def app (Y : C) (m : ℕ) : ∀ k, copies Y k ⊗ copies Y m ≅ copies Y (m + k)
  | 0 => λ_ _
  | k + 1 => α_ _ _ _ ≪≫ whiskerLeftIso Y (app Y m k)

/-- Equal numbers of copies. -/
def castIso (Y : C) {p q : ℕ} (h : p = q) : copies Y p ≅ copies Y q := eqToIso (congrArg _ h)

theorem Crossing.cast {Y : C} {p q : ℕ} (h : p = q) {g : copies Y p ⟶ copies Y p}
    (hg : Crossing Y p g) : Crossing Y q ((castIso Y h).inv ≫ g ≫ (castIso Y h).hom) := by
  subst h; simpa [castIso] using hg

/-- `g` on the last `m` of `m + i` copies. -/
def iw {Y : C} {m : ℕ} (g : copies Y m ⟶ copies Y m) : ∀ i, copies Y (m + i) ⟶ copies Y (m + i)
  | 0 => g
  | i + 1 => Y ◁ iw g i

theorem Crossing.iw {Y : C} {m : ℕ} {g : copies Y m ⟶ copies Y m} (hg : Crossing Y m g) :
    ∀ i, Crossing Y (m + i) (MathlibExt.ForceOfAStrand.iw g i)
  | 0 => hg
  | i + 1 => .later (Crossing.iw hg i)

omit [BraidedCategory C] in
theorem app_inv_whiskerLeft {Y : C} {m : ℕ} (g : copies Y m ⟶ copies Y m) : ∀ i,
    (app Y m i).inv ≫ copies Y i ◁ g = iw g i ≫ (app Y m i).inv
  | 0 => by simp [app, iw]
  | i + 1 => by
    simp only [app, iw, Iso.trans_inv, whiskerLeftIso_inv, Category.assoc]
    rw [← associator_inv_naturality_right, ← MonoidalCategory.whiskerLeft_comp_assoc,
      app_inv_whiskerLeft g i, MonoidalCategory.whiskerLeft_comp_assoc]

/-- `g` on the first `m` of `i + m` copies. -/
def ew {Y : C} {m : ℕ} (i : ℕ) (g : copies Y m ⟶ copies Y m) : copies Y (i + m) ⟶ copies Y (i + m) :=
  (app Y i m).inv ≫ g ▷ copies Y i ≫ (app Y i m).hom

omit [BraidedCategory C] in
theorem ew_whiskerLeft {Y : C} {m : ℕ} (i : ℕ) (g : copies Y m ⟶ copies Y m) :
    ew (m := m + 1) i (Y ◁ g) = Y ◁ ew i g := by
  simp only [ew, app, Iso.trans_inv, Iso.trans_hom, whiskerLeftIso_inv, whiskerLeftIso_hom,
    Category.assoc, MonoidalCategory.whiskerLeft_comp]
  rw [← associator_inv_naturality_middle_assoc, Iso.inv_hom_id_assoc]

omit [BraidedCategory C] in
theorem ew_aux {Y T Z W : C} (b : Y ⊗ Y ⟶ Y ⊗ Y) (s : Z ⊗ T ≅ W) :
    Y ◁ Y ◁ s.inv ≫ (α_ Y Y (Z ⊗ T)).inv ≫ b ▷ (Z ⊗ T) ≫ (α_ Y Y (Z ⊗ T)).hom ≫ Y ◁ Y ◁ s.hom
      = (α_ Y Y W).inv ≫ b ▷ W ≫ (α_ Y Y W).hom := by
  rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc,
    associator_naturality_right_assoc, ← MonoidalCategory.whiskerLeft_comp,
    ← MonoidalCategory.whiskerLeft_comp, Iso.inv_hom_id]
  simp

theorem ew_firstCrossing (Y : C) (i k : ℕ) : ew i (firstCrossing Y k) = firstCrossing Y (i + k) := by
  simp only [ew, app, firstCrossing, Iso.trans_inv, Iso.trans_hom, whiskerLeftIso_inv,
    whiskerLeftIso_hom, Category.assoc, MonoidalCategory.whiskerLeft_comp, comp_whiskerRight]
  rw [← ew_aux (β_ Y Y).hom (app Y i k)]
  monoidal

theorem Crossing.ew {Y : C} (i : ℕ) : ∀ {m : ℕ} {g : copies Y m ⟶ copies Y m}, Crossing Y m g →
    Crossing Y (i + m) (MathlibExt.ForceOfAStrand.ew i g)
  | _, _, .first k => by
    have := ew_firstCrossing Y i k
    simp only [firstCrossing] at this
    rw [this]; exact .first (i + k)
  | _, _, .later h => by rw [ew_whiskerLeft]; exact .later (Crossing.ew i h)

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]
variable {a b : R} {Y : C}

namespace VolumePair

variable {n : ℕ} (S : VolumePair a b Y n)

/-- The coform split as `i` strands and then `m` strands. -/
def covolSplit (m i : ℕ) (h : m + i = n) : 𝟙_ C ⟶ copies Y i ⊗ copies Y m :=
  S.covol ≫ (castIso Y h).inv ≫ (app Y m i).inv

/-- The volume form split as `m` strands and then `i` strands. -/
def volSplit (m i : ℕ) (h : i + m = n) : copies Y m ⊗ copies Y i ⟶ 𝟙_ C :=
  (app Y i m).hom ≫ (castIso Y h).hom ≫ S.vol

/-- **The snake over `m` strands.** -/
def snakeM (m i : ℕ) (h₁ : m + i = n) (h₂ : i + m = n) : copies Y m ⟶ copies Y m :=
  (ρ_ _).inv ≫ copies Y m ◁ S.covolSplit m i h₁ ≫ (α_ _ _ _).inv ≫ S.volSplit m i h₂ ▷ copies Y m ≫
    (λ_ _).hom

theorem volSplit_crossing {m i : ℕ} (h : i + m = n) {g : copies Y m ⟶ copies Y m}
    (hg : Crossing Y m g) : g ▷ copies Y i ≫ S.volSplit m i h = (-b) • S.volSplit m i h := by
  have e : g ▷ copies Y i ≫ (app Y i m).hom = (app Y i m).hom ≫ ew i g := by simp [ew]
  have c := S.anti _ ((hg.ew i).cast h)
  simp only [Category.assoc] at c
  rw [volSplit, reassoc_of% e]
  have : ew i g ≫ (castIso Y h).hom ≫ S.vol = (castIso Y h).hom ≫ ((-b) • S.vol) := by
    rw [← c]; simp
  rw [this, Linear.comp_smul, Linear.comp_smul]

theorem covolSplit_crossing {m i : ℕ} (h : m + i = n) {g : copies Y m ⟶ copies Y m}
    (hg : Crossing Y m g) : S.covolSplit m i h ≫ copies Y i ◁ g = (-b) • S.covolSplit m i h := by
  have c := S.coanti _ ((hg.iw i).cast h)
  have this := c =≫ (castIso Y h).inv
  simp only [Category.assoc, Iso.hom_inv_id, Category.comp_id, Linear.smul_comp] at this
  rw [covolSplit, Category.assoc, Category.assoc, app_inv_whiskerLeft]
  simp only [← Category.assoc] at this ⊢
  rw [this, Linear.smul_comp]

/-- The snake is antisymmetric on the input. -/
theorem snakeM_antisymm {m i : ℕ} (h₁ : m + i = n) (h₂ : i + m = n) :
    Antisymm (-b) (S.snakeM m i h₁ h₂) := by
  intro g hg
  simp only [snakeM]
  rw [rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc,
    associator_inv_naturality_left_assoc, ← comp_whiskerRight_assoc, S.volSplit_crossing h₂ hg,
    MonoidalLinear.smul_whiskerRight]
  simp only [Linear.smul_comp, Linear.comp_smul]

/-- The snake is antisymmetric on the output. -/
theorem snakeM_coantisymm {m i : ℕ} (h₁ : m + i = n) (h₂ : i + m = n) :
    CoAntisymm (-b) (S.snakeM m i h₁ h₂) := by
  intro g hg
  simp only [snakeM, Category.assoc]
  rw [← leftUnitor_naturality, ← whisker_exchange_assoc, ← associator_inv_naturality_right_assoc,
    ← MonoidalCategory.whiskerLeft_comp_assoc, S.covolSplit_crossing h₁ hg,
    MonoidalLinear.whiskerLeft_smul]
  simp only [Linear.smul_comp, Linear.comp_smul]

end VolumePair

end MathlibExt.ForceOfAStrand
