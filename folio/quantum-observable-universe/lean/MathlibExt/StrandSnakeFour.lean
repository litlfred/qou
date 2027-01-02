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

omit [Preadditive C] [MonoidalPreadditive C] in
theorem firstCrossingInv_comp (Y : C) (k : ℕ) :
    firstCrossingInv Y k ≫ firstCrossing Y k = 𝟙 _ := by
  simp [firstCrossing, firstCrossingInv]

omit [Preadditive C] [MonoidalPreadditive C] in
theorem ew_firstCrossingInv (Y : C) (i k : ℕ) :
    ew i (firstCrossingInv Y k) = firstCrossingInv Y (i + k) := by
  simp only [ew, app, firstCrossingInv, Iso.trans_inv, Iso.trans_hom, whiskerLeftIso_inv,
    whiskerLeftIso_hom, Category.assoc, MonoidalCategory.whiskerLeft_comp, comp_whiskerRight]
  rw [← ew_aux (β_ Y Y).inv (app Y i k)]
  monoidal

omit [Preadditive C] [MonoidalPreadditive C] in
theorem wr_firstCrossingInv (Y : C) (k : ℕ) : wr (firstCrossingInv Y k) = firstCrossingInv Y (k + 1) := by
  simp only [wr, snoc, firstCrossingInv, Iso.trans_inv, Iso.trans_hom, whiskerLeftIso_inv,
    whiskerLeftIso_hom, Category.assoc, MonoidalCategory.whiskerLeft_comp, comp_whiskerRight]
  rw [← wr_aux (β_ Y Y).inv (snoc Y k)]
  monoidal

omit [BraidedCategory C] [Preadditive C] [MonoidalPreadditive C] in
theorem app_hom_iw {m : ℕ} (g : copies Y m ⟶ copies Y m) (i : ℕ) :
    copies Y i ◁ g ≫ (app Y m i).hom = (app Y m i).hom ≫ iw g i := by
  rw [← cancel_epi (app Y m i).inv, ← Category.assoc, app_inv_whiskerLeft]; simp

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

/-- The relation read with the volume form and coform, two input strands. -/
def phi2 (g : copies Y 5 ⟶ copies Y 5) : copies Y 2 ⟶ copies Y 2 :=
  (ρ_ (copies Y 2)).inv ≫ copies Y 2 ◁ S.covol ≫ (app Y 4 2).hom ≫ wr g ≫ (app Y 2 4).inv ≫
    S.vol ▷ copies Y 2 ≫ (λ_ _).hom

theorem phi2_id : S.phi2 (𝟙 _) = S.snakeM 2 2 rfl rfl := by
  rw [phi2, wr_id]
  simp only [snakeM, covolSplit, volSplit, castIso, eqToIso_refl, Iso.refl_hom, Iso.refl_inv,
    app, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv, Category.id_comp,
    Category.comp_id]
  monoidal

theorem phi2_wr_antisymmetriser (hu : ∀ i, 0 < i → i ≤ 4 → IsUnit (qnum a b i))
    (g : copies Y 5 ⟶ copies Y 5) : S.phi2 (g ≫ wr (antisymmetriser a b Y 4)) = S.phi2 g := by
  have e : wr (wr (antisymmetriser a b Y 4)) ≫ (app Y 2 4).inv ≫ S.vol ▷ copies Y 2
      = (app Y 2 4).inv ≫ (antisymmetriser a b Y 4 ≫ S.vol) ▷ copies Y 2 := by
    simp only [wr, snoc, app, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv,
      Iso.symm_hom, Iso.symm_inv, comp_whiskerRight, Category.assoc]
    monoidal
  simp only [phi2, wr_comp, Category.assoc]
  rw [reassoc_of% e, antisymmetriser_comp hu S.anti]

theorem phi2_whiskerLeft (h : copies Y 3 ⟶ copies Y 3) (c : R) (hc : S.covol ≫ wr h = c • S.covol) :
    S.phi2 (Y ◁ Y ◁ h) = c • S.snakeM 2 2 rfl rfl := by
  have w : wr (k := 5) (Y ◁ Y ◁ h : copies Y 5 ⟶ copies Y 5) = Y ◁ Y ◁ wr h := by
    have e1 := wr_whiskerLeft (Y := Y) (k := 4) (Y ◁ h)
    have e2 := wr_whiskerLeft (Y := Y) (k := 3) h
    rw [e2] at e1; exact e1
  rw [← phi2_id, phi2, phi2, wr_id]
  erw [w]
  have e := app_hom_iw (Y := Y) (wr h) 2
  simp only [iw] at e
  rw [← reassoc_of% e, ← MonoidalCategory.whiskerLeft_comp_assoc, hc, MonoidalLinear.whiskerLeft_smul]
  simp

theorem phi2_firstCrossingInv (g : copies Y 5 ⟶ copies Y 5) :
    S.phi2 (firstCrossingInv Y 3 ≫ g) = firstCrossingInv Y 0 ≫ S.phi2 g := by
  have e : (app Y 4 2).hom ≫ firstCrossingInv Y 4 = firstCrossingInv Y 0 ▷ copies Y 4 ≫ (app Y 4 2).hom := by
    rw [← ew_firstCrossingInv Y 4 0, ew]; simp
  simp only [phi2, wr_comp, wr_firstCrossingInv, Category.assoc]
  rw [reassoc_of% e, whisker_exchange_assoc, ← rightUnitor_inv_naturality_assoc]

theorem phi2_carry : S.phi2 (carry Y 4) = Y ◁ S.snakeM 1 3 rfl rfl := by
  have H1 : (snoc Y 4).hom ▷ Y ≫ (snoc Y 5).hom ≫ (app Y 2 4).inv
      = (α_ (copies Y 4) Y Y).hom ≫ copies Y 4 ◁ (Y ◁ (ρ_ Y).inv) := by
    simp only [snoc, app, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv,
      Iso.symm_hom, Iso.symm_inv, comp_whiskerRight, Category.assoc]
    monoidal
  simp only [phi2, wr, carry, comp_whiskerRight, Category.assoc]
  rw [reassoc_of% H1, whisker_exchange_assoc]
  rw [← associator_naturality_left_assoc, ← comp_whiskerRight_assoc,
    ← braiding_naturality_right, braiding_tensorUnit_right]
  simp only [snakeM, covolSplit, volSplit, castIso, eqToIso_refl, Iso.refl_hom, Iso.refl_inv,
    app, snoc, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv, Category.id_comp,
    Category.comp_id, Iso.symm_hom, Iso.symm_inv, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp,
    Category.assoc]
  monoidal

/-- **The snake over two strands at degree four is a unit times the antisymmetriser.** -/
theorem snake_two (h : TwoEigenvalues a b Y) {a' b' : R} (ha : a * a' = 1) (hb : b * b' = 1)
    (hu : ∀ i, 0 < i → i ≤ 4 → IsUnit (qnum a b i))
    (top : ∀ {Z : C} (f : copies Y 5 ⟶ Z), Antisymm (-b) f → f = 0) :
    (a ^ 3 * qnum a b 4 * qnum a b 3) • S.snakeM 2 2 rfl rfl
      = (b' * qnum a b 2) • antisymmetriser a b Y 2 := by
  have z := congrArg S.phi2 (laplaceR_top h hu top)
  rw [S.phi2_wr_antisymmetriser hu, laplaceR_four] at z
  have w0 : wr (0 : copies Y 5 ⟶ copies Y 5) = 0 := by simp [wr]
  have wa : ∀ g g' : copies Y 5 ⟶ copies Y 5, wr (g + g') = wr g + wr g' := by
    intro g g'
    have e : (g + g') ▷ Y = g ▷ Y + g' ▷ Y := (tensorRight Y).map_add
    rw [wr, wr, wr, e, Preadditive.add_comp, Preadditive.comp_add]
  have e0 : S.phi2 0 = 0 := by rw [phi2, w0]; simp
  rw [e0] at z
  have L : ∀ g g' : copies Y 5 ⟶ copies Y 5, S.phi2 (g + g') = S.phi2 g + S.phi2 g' := by
    intro g g'; rw [phi2, phi2, phi2, wa]; simp [Preadditive.add_comp, Preadditive.comp_add]
  have Ls : ∀ g g' : copies Y 5 ⟶ copies Y 5, S.phi2 (g - g') = S.phi2 g - S.phi2 g' := by
    intro g g'; rw [phi2, phi2, phi2, wr_sub]; simp [Preadditive.sub_comp, Preadditive.comp_sub]
  have Lm : ∀ (t : R) (g : copies Y 5 ⟶ copies Y 5), S.phi2 (t • g) = t • S.phi2 g := by
    intro t g; rw [phi2, phi2, wr_smul]; simp
  rw [L, Ls, L, Ls, Lm, Lm, Lm, Lm, phi2_carry, phi2_id] at z
  have k1 : S.covol ≫ Y ◁ firstCrossing Y 1 = (-b) • S.covol := S.coanti _ (.later (.first 1))
  have k2 : S.covol ≫ firstCrossing Y 2 = (-b) • S.covol := S.coanti _ (.first 2)
  have t1 : S.phi2 (Y ◁ Y ◁ Y ◁ firstCrossing Y 0) = (-b) • S.snakeM 2 2 rfl rfl := by
    refine S.phi2_whiskerLeft _ _ ?_
    have w := wr_whiskerLeft (Y := Y) (k := 2) (firstCrossing Y 0)
    rw [wr_firstCrossing] at w
    erw [w]; exact k1
  have t2 : S.phi2 (Y ◁ Y ◁ firstCrossing Y 1 ≫ Y ◁ Y ◁ Y ◁ firstCrossing Y 0)
      = (-b) ^ 2 • S.snakeM 2 2 rfl rfl := by
    simp only [← MonoidalCategory.whiskerLeft_comp]
    refine S.phi2_whiskerLeft _ _ ?_
    have w := wr_whiskerLeft (Y := Y) (k := 2) (firstCrossing Y 0)
    rw [wr_firstCrossing] at w
    rw [wr_comp, wr_firstCrossing]
    erw [w]
    rw [← Category.assoc, k2, Linear.smul_comp, k1, smul_smul]; ring_nf
  have c4 : carry Y 4 = firstCrossing Y 3 ≫ Y ◁ firstCrossing Y 2 ≫ Y ◁ Y ◁ firstCrossing Y 1 ≫
      Y ◁ Y ◁ Y ◁ firstCrossing Y 0 := by
    simp only [carry_succ, carry_zero, MonoidalCategory.whiskerLeft_id, Category.comp_id,
      MonoidalCategory.whiskerLeft_comp]
  have t3 : Y ◁ firstCrossing Y 2 ≫ Y ◁ Y ◁ firstCrossing Y 1 ≫ Y ◁ Y ◁ Y ◁ firstCrossing Y 0
      = firstCrossingInv Y 3 ≫ carry Y 4 := by
    rw [c4, ← Category.assoc (firstCrossingInv Y 3), firstCrossingInv_comp, Category.id_comp]
  rw [t1, t2, t3, phi2_firstCrossingInv, phi2_carry] at z
  -- the snake over one strand
  have s1 := S.snake_one h hu top
  set Sn1 := S.snakeM 1 3 rfl rfl
  set Sn2 := S.snakeM 2 2 rfl rfl
  set X := Y ◁ Sn1
  set u := a * qnum a b 4
  have W : u • X = -𝟙 _ := by
    rw [← MonoidalLinear.whiskerLeft_smul, s1]
    have e : Y ◁ (-𝟙 (copies Y 1)) = -(Y ◁ 𝟙 (copies Y 1)) := (tensorLeft Y).map_neg
    rw [e]; simp
  have zz : (a ^ 4 + a ^ 3 * b + a ^ 2 * b ^ 2) • Sn2 = a • (firstCrossingInv Y 0 ≫ X) - X := by
    apply eq_of_sub_eq_zero
    rw [← z]
    module
  have fi := firstCrossingInv_eq h ha hb 0
  have p2 : qnum a b 2 • antisymmetriser a b Y 2 = a • 𝟙 _ - firstCrossing Y 0 := by
    have : antisymmetriser a b Y 2
        = Ring.inverse (qnum a b 2) • (a ^ 1 • Y ◁ antisymmetriser a b Y 1 - qnum a b 1 •
          (Y ◁ antisymmetriser a b Y 1 ≫ firstCrossing Y 0 ≫ Y ◁ antisymmetriser a b Y 1)) := rfl
    rw [this, antisymmetriser_one, smul_smul,
      Ring.mul_inverse_cancel _ (hu 2 (by norm_num) (by norm_num))]
    simp [qnum]
  calc (a ^ 3 * qnum a b 4 * qnum a b 3) • Sn2
      = u • ((a ^ 4 + a ^ 3 * b + a ^ 2 * b ^ 2) • Sn2) := by
        rw [smul_smul]; congr 1; simp only [u, qnum]; ring
    _ = u • (a • (firstCrossingInv Y 0 ≫ X) - X) := by rw [zz]
    _ = a • (firstCrossingInv Y 0 ≫ (u • X)) - u • X := by rw [Linear.comp_smul]; module
    _ = (a * (a' * b')) • (a - b) • 𝟙 _ + 𝟙 _ - (a * (a' * b')) • firstCrossing Y 0 := by
        rw [W, fi]
        simp only [Preadditive.comp_neg, Category.comp_id]
        module
    _ = (b' * qnum a b 2) • antisymmetriser a b Y 2 := by
        rw [show (b' * qnum a b 2) • antisymmetriser a b Y 2
            = b' • (qnum a b 2 • antisymmetriser a b Y 2) from (smul_smul _ _ _).symm, p2]
        match_scalars
        all_goals first
          | linear_combination (a - b) * b' * ha - hb
          | linear_combination b' * ha
          | linear_combination (-b') * ha
          | linear_combination (b - a) * b' * ha + hb

end VolumePair

end MathlibExt.ForceOfAStrand
