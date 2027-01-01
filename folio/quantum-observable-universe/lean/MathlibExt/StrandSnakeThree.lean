import MathlibExt.StrandPairingFour

/-!
# The snake over three strands at degree four, and the pairing of level one with level three

For a volume pair of degree `4` the snake over three strands is a unit times the antisymmetriser
`p₃` (`snake_three`). As for two strands it comes from the braided Plücker relation on five copies
read term by term: one term is absorbed by the coform, two carry inverse crossings of the inputs
in front of the full carry, and the full carry slides over the volume form to the snake over two
strands. With the swap lemma and the snake over one strand this gives the perfect pairing of
level one with level three (`pairing_one_three`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- Three copies carried over one. -/
theorem blockBraid_three_one (Y : C) :
    (app Y 1 3).inv ≫ (β_ (copies Y 3) (copies Y 1)).hom ≫ (app Y 3 1).hom
      = Y ◁ Y ◁ firstCrossing Y 0 ≫ Y ◁ firstCrossing Y 1 ≫ firstCrossing Y 2 := by
  simp only [app, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv,
    braiding_tensor_left_hom, braiding_tensor_right_hom, braiding_tensorUnit_left,
    braiding_tensorUnit_right, firstCrossing, copies, Category.assoc]
  monoidal

/-- One copy carried over three. -/
theorem blockBraid_one_three (Y : C) :
    (app Y 3 1).inv ≫ (β_ (copies Y 1) (copies Y 3)).hom ≫ (app Y 1 3).hom
      = firstCrossing Y 2 ≫ Y ◁ firstCrossing Y 1 ≫ Y ◁ Y ◁ firstCrossing Y 0 := by
  simp only [app, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv,
    braiding_tensor_left_hom, braiding_tensor_right_hom, braiding_tensorUnit_left,
    braiding_tensorUnit_right, firstCrossing, copies, Category.assoc]
  monoidal

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]
variable {a b : R} {Y : C}

namespace VolumePair

variable (S : VolumePair a b Y 4)

/-- Three input strands in front of the coform, a map on the first five strands, then the volume
form on the first four. -/
def phi3 (g : copies Y 5 ⟶ copies Y 5) : copies Y 3 ⟶ copies Y 3 :=
  (ρ_ (copies Y 3)).inv ≫ copies Y 3 ◁ S.covol ≫ (app Y 4 3).hom ≫ wr (wr g) ≫ (app Y 3 4).inv ≫
    S.vol ▷ copies Y 3 ≫ (λ_ _).hom

theorem phi3_id : S.phi3 (𝟙 _) = S.snakeM 3 1 rfl rfl := by
  rw [phi3, wr_id, wr_id]
  simp only [snakeM, covolSplit, volSplit, castIso, eqToIso_refl, Iso.refl_hom, Iso.refl_inv,
    app, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv, Category.id_comp,
    Category.comp_id]
  monoidal

theorem phi3_wr_antisymmetriser (hu : ∀ i, 0 < i → i ≤ 4 → IsUnit (qnum a b i))
    (g : copies Y 5 ⟶ copies Y 5) : S.phi3 (g ≫ wr (antisymmetriser a b Y 4)) = S.phi3 g := by
  have e : wr (wr (wr (antisymmetriser a b Y 4))) ≫ (app Y 3 4).inv ≫ S.vol ▷ copies Y 3
      = (app Y 3 4).inv ≫ (antisymmetriser a b Y 4 ≫ S.vol) ▷ copies Y 3 := by
    simp only [wr, snoc, app, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv,
      Iso.symm_hom, Iso.symm_inv, comp_whiskerRight, Category.assoc]
    monoidal
  simp only [phi3, wr_comp, Category.assoc]
  rw [reassoc_of% e, antisymmetriser_comp hu S.anti]

theorem phi3_whiskerLeft (h : copies Y 2 ⟶ copies Y 2) (c : R)
    (hc : S.covol ≫ wr (wr h) = c • S.covol) :
    S.phi3 (Y ◁ Y ◁ Y ◁ h) = c • S.snakeM 3 1 rfl rfl := by
  have w : wr (k := 6) (wr (k := 5) (Y ◁ Y ◁ Y ◁ h : copies Y 5 ⟶ copies Y 5))
      = Y ◁ Y ◁ Y ◁ wr (wr h) := by
    have e1 := wr_whiskerLeft (Y := Y) (k := 4) (Y ◁ Y ◁ h)
    have e2 := wr_whiskerLeft (Y := Y) (k := 3) (Y ◁ h)
    have e3 := wr_whiskerLeft (Y := Y) (k := 2) h
    have f1 := wr_whiskerLeft (Y := Y) (k := 5) (Y ◁ Y ◁ wr h)
    have f2 := wr_whiskerLeft (Y := Y) (k := 4) (Y ◁ wr h)
    have f3 := wr_whiskerLeft (Y := Y) (k := 3) (wr h)
    rw [e3] at e2; rw [e2] at e1; rw [e1, f1, f2, f3]
  rw [← phi3_id, phi3, phi3, wr_id, wr_id]
  erw [w]
  have e := app_hom_iw (Y := Y) (wr (wr h)) 3
  simp only [iw] at e
  rw [← reassoc_of% e, ← MonoidalCategory.whiskerLeft_comp_assoc, hc, MonoidalLinear.whiskerLeft_smul]
  simp

theorem phi3_front (g₀ g : copies Y 5 ⟶ copies Y 5) (e₀ : copies Y 3 ⟶ copies Y 3)
    (he : (app Y 4 3).hom ≫ wr (wr g₀) = e₀ ▷ copies Y 4 ≫ (app Y 4 3).hom) :
    S.phi3 (g₀ ≫ g) = e₀ ≫ S.phi3 g := by
  simp only [phi3, wr_comp, Category.assoc]
  rw [reassoc_of% he, whisker_exchange_assoc, ← rightUnitor_inv_naturality_assoc]

theorem phi3_firstCrossingInv (g : copies Y 5 ⟶ copies Y 5) :
    S.phi3 (firstCrossingInv Y 3 ≫ g) = firstCrossingInv Y 1 ≫ S.phi3 g := by
  refine S.phi3_front _ _ _ ?_
  rw [wr_firstCrossingInv, wr_firstCrossingInv, ← ew_firstCrossingInv Y 4 1, ew]; simp

theorem phi3_whiskerLeft_firstCrossingInv (g : copies Y 5 ⟶ copies Y 5) :
    S.phi3 (Y ◁ firstCrossingInv Y 2 ≫ g) = Y ◁ firstCrossingInv Y 0 ≫ S.phi3 g := by
  refine S.phi3_front _ _ _ ?_
  rw [wr_whiskerLeft, wr_whiskerLeft, wr_firstCrossingInv, wr_firstCrossingInv]
  have e := ew_whiskerLeft (Y := Y) 4 (firstCrossingInv Y 0)
  rw [ew_firstCrossingInv] at e
  erw [← e]
  rw [ew]; simp

/-- Five copies and two more on the right are seven copies. -/
def snoc2 (Y : C) : copies Y 5 ⊗ (Y ⊗ Y) ≅ copies Y 7 :=
  (α_ (copies Y 5) Y Y).symm ≪≫ whiskerRightIso (snoc Y 5) Y ≪≫ snoc Y 6

omit [Preadditive C] [MonoidalPreadditive C] in
theorem wr_wr (g : copies Y 5 ⟶ copies Y 5) :
    wr (wr g) = (snoc2 Y).inv ≫ g ▷ (Y ⊗ Y) ≫ (snoc2 Y).hom := by
  simp only [wr, snoc2, Iso.trans_hom, Iso.trans_inv, Iso.symm_hom, Iso.symm_inv,
    whiskerRightIso_hom, whiskerRightIso_inv, comp_whiskerRight, Category.assoc]
  simp [whiskerRight_tensor]

theorem phi3_carry : S.phi3 (carry Y 4) = Y ◁ S.snakeM 2 2 rfl rfl := by
  have H : (snoc Y 4).hom ▷ (Y ⊗ Y) ≫ (snoc2 Y).hom ≫ (app Y 3 4).inv
      = (α_ (copies Y 4) Y (Y ⊗ Y)).hom ≫ copies Y 4 ◁ (Y ◁ Y ◁ (ρ_ Y).inv) := by
    simp only [snoc2, snoc, app, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv,
      Iso.symm_hom, Iso.symm_inv, whiskerRightIso_hom, comp_whiskerRight, Category.assoc]
    monoidal
  rw [phi3, wr_wr, carry, comp_whiskerRight]
  simp only [Category.assoc]
  rw [reassoc_of% H, whisker_exchange_assoc, ← associator_naturality_left_assoc,
    ← comp_whiskerRight_assoc, ← braiding_naturality_right, braiding_tensorUnit_right]
  simp only [snakeM, covolSplit, volSplit, castIso, eqToIso_refl, Iso.refl_hom, Iso.refl_inv,
    app, snoc, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv, Category.id_comp,
    Category.comp_id, Iso.symm_hom, Iso.symm_inv, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp,
    Category.assoc, snoc2, whiskerRightIso_hom, whiskerRightIso_inv]
  monoidal

/-- **The snake over three strands at degree four is a unit times the antisymmetriser.** -/
theorem snake_three (h : TwoEigenvalues a b Y) {a' b' : R} (ha : a * a' = 1) (hb : b * b' = 1)
    (hu : ∀ i, 0 < i → i ≤ 4 → IsUnit (qnum a b i))
    (top : ∀ {Z : C} (f : copies Y 5 ⟶ Z), Antisymm (-b) f → f = 0) :
    (a ^ 3 * qnum a b 2 * (a ^ 3 * qnum a b 4 * qnum a b 3)) • S.snakeM 3 1 rfl rfl
      = (-(b' ^ 3 * qnum a b 2 * qnum a b 3)) • antisymmetriser a b Y 3 := by
  have z := congrArg S.phi3 (laplaceR_top h hu top)
  rw [S.phi3_wr_antisymmetriser hu, laplaceR_four] at z
  have w0 : wr (wr (0 : copies Y 5 ⟶ copies Y 5)) = 0 := by simp [wr]
  have wra : ∀ {k : ℕ} (g g' : copies Y k ⟶ copies Y k), wr (g + g') = wr g + wr g' := by
    intro k g g'
    have e : (g + g') ▷ Y = g ▷ Y + g' ▷ Y := (tensorRight Y).map_add
    rw [wr, wr, wr, e, Preadditive.add_comp, Preadditive.comp_add]
  have wa : ∀ g g' : copies Y 5 ⟶ copies Y 5, wr (wr (g + g')) = wr (wr g) + wr (wr g') := by
    intro g g'; rw [wra, wra]
  have e0 : S.phi3 0 = 0 := by rw [phi3, w0]; simp
  rw [e0] at z
  have L : ∀ g g' : copies Y 5 ⟶ copies Y 5, S.phi3 (g + g') = S.phi3 g + S.phi3 g' := by
    intro g g'; rw [phi3, phi3, phi3, wa]; simp [Preadditive.add_comp, Preadditive.comp_add]
  have Ls : ∀ g g' : copies Y 5 ⟶ copies Y 5, S.phi3 (g - g') = S.phi3 g - S.phi3 g' := by
    intro g g'; rw [phi3, phi3, phi3, wr_sub, wr_sub]; simp [Preadditive.sub_comp, Preadditive.comp_sub]
  have Lm : ∀ (t : R) (g : copies Y 5 ⟶ copies Y 5), S.phi3 (t • g) = t • S.phi3 g := by
    intro t g; rw [phi3, phi3, wr_smul, wr_smul]; simp
  rw [L, Ls, L, Ls, Lm, Lm, Lm, Lm, phi3_carry, phi3_id] at z
  have k2 : S.covol ≫ firstCrossing Y 2 = (-b) • S.covol := S.coanti _ (.first 2)
  have t1 : S.phi3 (Y ◁ Y ◁ Y ◁ firstCrossing Y 0) = (-b) • S.snakeM 3 1 rfl rfl := by
    refine S.phi3_whiskerLeft _ _ ?_
    rw [wr_firstCrossing, wr_firstCrossing]; exact k2
  have c4 : carry Y 4 = firstCrossing Y 3 ≫ Y ◁ firstCrossing Y 2 ≫ Y ◁ Y ◁ firstCrossing Y 1 ≫
      Y ◁ Y ◁ Y ◁ firstCrossing Y 0 := by
    simp only [carry_succ, carry_zero, MonoidalCategory.whiskerLeft_id, Category.comp_id,
      MonoidalCategory.whiskerLeft_comp]
  have t3 : Y ◁ firstCrossing Y 2 ≫ Y ◁ Y ◁ firstCrossing Y 1 ≫ Y ◁ Y ◁ Y ◁ firstCrossing Y 0
      = firstCrossingInv Y 3 ≫ carry Y 4 := by
    rw [c4, ← Category.assoc (firstCrossingInv Y 3), firstCrossingInv_comp, Category.id_comp]
  have t2 : Y ◁ Y ◁ firstCrossing Y 1 ≫ Y ◁ Y ◁ Y ◁ firstCrossing Y 0
      = Y ◁ firstCrossingInv Y 2 ≫ firstCrossingInv Y 3 ≫ carry Y 4 := by
    conv_rhs => rw [← t3, ← Category.assoc, ← MonoidalCategory.whiskerLeft_comp,
      firstCrossingInv_comp, MonoidalCategory.whiskerLeft_id, Category.id_comp]
  rw [t1, t3, t2, phi3_whiskerLeft_firstCrossingInv, phi3_firstCrossingInv,
    phi3_carry] at z
  -- the snake over two strands
  have s2 := S.snake_two h ha hb hu top
  set c := a ^ 3 * qnum a b 4 * qnum a b 3
  set d := b' * qnum a b 2
  set Sn3 := S.snakeM 3 1 rfl rfl
  set P := Y ◁ antisymmetriser a b Y 2
  set σ1 := firstCrossing Y 1
  set σ2 := Y ◁ firstCrossing Y 0
  have cX : c • (Y ◁ S.snakeM 2 2 rfl rfl) = d • P := by
    rw [← MonoidalLinear.whiskerLeft_smul, s2, MonoidalLinear.whiskerLeft_smul]
  have Pa := (isAntisymmetriser h (k := 2) (fun i h0 hi => hu i h0 (by omega))).left
  have sP : σ2 ≫ P = (-b) • P := by
    rw [← MonoidalCategory.whiskerLeft_comp, Pa (firstCrossing Y 0) (.first 0),
      MonoidalLinear.whiskerLeft_smul]
  have fi := firstCrossingInv_eq h ha hb
  have wsub : ∀ {X Z : C} (f g : X ⟶ Z), Y ◁ (f - g) = Y ◁ f - Y ◁ g :=
    fun f g => (tensorLeft Y).map_sub
  have fi0 : Y ◁ firstCrossingInv Y 0 = (a' * b') • (σ2 - (a - b) • 𝟙 _) := by
    rw [fi 0, MonoidalLinear.whiskerLeft_smul, wsub, MonoidalLinear.whiskerLeft_smul]; simp [σ2]
  have fi1 : firstCrossingInv Y 1 = (a' * b') • (σ1 - (a - b) • 𝟙 _) := fi 1
  have p2 : qnum a b 2 • antisymmetriser a b Y 2 = a • 𝟙 _ - firstCrossing Y 0 := by
    have : antisymmetriser a b Y 2
        = Ring.inverse (qnum a b 2) • (a ^ 1 • Y ◁ antisymmetriser a b Y 1 - qnum a b 1 •
          (Y ◁ antisymmetriser a b Y 1 ≫ firstCrossing Y 0 ≫ Y ◁ antisymmetriser a b Y 1)) := rfl
    rw [this, antisymmetriser_one, smul_smul,
      Ring.mul_inverse_cancel _ (hu 2 (by norm_num) (by norm_num))]
    simp [qnum]
  have qP : qnum a b 2 • P = a • 𝟙 _ - σ2 := by
    rw [← MonoidalLinear.whiskerLeft_smul, p2, wsub, MonoidalLinear.whiskerLeft_smul]; simp [σ2]
  have p3 : qnum a b 3 • antisymmetriser a b Y 3 = a ^ 2 • P - a • (σ1 ≫ P) + σ2 ≫ σ1 ≫ P := by
    have : antisymmetriser a b Y 3
        = Ring.inverse (qnum a b 3) • (a ^ 2 • P - qnum a b 2 • (P ≫ σ1 ≫ P)) := rfl
    rw [this, smul_smul, Ring.mul_inverse_cancel _ (hu 3 (by norm_num) (by norm_num)),
      one_smul, ← Linear.smul_comp, qP]
    simp only [Preadditive.sub_comp, Linear.smul_comp, Category.id_comp]
    abel
  have z' := congrArg (fun t => c • t) z
  simp only [smul_add, smul_sub, smul_zero, smul_smul] at z'
  rw [show ∀ t : R, (c * t) • (Y ◁ firstCrossingInv Y 0 ≫ firstCrossingInv Y 1 ≫ Y ◁ S.snakeM 2 2 rfl rfl)
      = t • (Y ◁ firstCrossingInv Y 0 ≫ firstCrossingInv Y 1 ≫ (c • Y ◁ S.snakeM 2 2 rfl rfl)) by
        intro t; rw [Linear.comp_smul, Linear.comp_smul, smul_smul, mul_comm],
    show ∀ t : R, (c * t) • (firstCrossingInv Y 1 ≫ Y ◁ S.snakeM 2 2 rfl rfl)
      = t • (firstCrossingInv Y 1 ≫ (c • Y ◁ S.snakeM 2 2 rfl rfl)) by
        intro t; rw [Linear.comp_smul, smul_smul, mul_comm], cX, fi0, fi1] at z'
  simp only [Linear.comp_smul, Linear.smul_comp, Preadditive.sub_comp, Preadditive.comp_sub,
    Category.id_comp, sP, smul_sub, smul_smul] at z'
  have goal : (a ^ 3 * qnum a b 2 * c) • Sn3 + (b' ^ 3 * qnum a b 2) • (qnum a b 3 • antisymmetriser a b Y 3) = 0 := by
    rw [p3, ← z']
    simp only [qnum, c, d]
    match_scalars
    · ring
    · linear_combination (-b' ^ 2 * (a - b) * (a + b) * (a ^ 2 * a' * b' + a * b' + 1)) * ha
        + (b' * (a + b) * (a * b' + 1)) * hb
    · linear_combination (b' ^ 2 * (a + b) * (a ^ 2 * a' * b' - a * a' * b * b' + a * b' - b * b' + 1)) * ha
        + (-b' ^ 2 * (a + b)) * hb
    · linear_combination (-b' ^ 3 * (a + b) * (a * a' + 1)) * ha
  rw [smul_smul] at goal
  rw [neg_smul, eq_neg_iff_add_eq_zero]
  convert goal using 3

/-- The zigzag on one strand of the volume pair split as three and one is the snake over one
strand. -/
theorem zigzagL_one_three {b' : R} (hb : b * b' = 1) :
    zigzagL (S.covolSplit 3 1 rfl) (S.volSplit 3 1 rfl) = S.snakeM 1 3 rfl rfl := by
  set s : R := (-b) * ((-b) * (-b))
  have A31 : Acts (-b) Y 4 (Y ◁ Y ◁ firstCrossing Y 0 ≫ Y ◁ firstCrossing Y 1 ≫ firstCrossing Y 2) s :=
    .comp (.crossing (.later (.later (.first 0)))) (.comp (.crossing (.later (.first 1)))
      (.crossing (.first 2)))
  have A13 : Acts (-b) Y 4 (firstCrossing Y 2 ≫ Y ◁ firstCrossing Y 1 ≫ Y ◁ Y ◁ firstCrossing Y 0) s :=
    .comp (.crossing (.first 2)) (.comp (.crossing (.later (.first 1)))
      (.crossing (.later (.later (.first 0)))))
  rw [← blockBraid_three_one] at A31
  rw [← blockBraid_one_three] at A13
  have h1 : S.covolSplit 1 3 rfl ≫ (β_ (copies Y 3) (copies Y 1)).hom = s • S.covolSplit 3 1 rfl := by
    have e := A31.antisymm_comp S.coanti
    have e' := e =≫ (app Y 3 1).inv
    simp only [Category.assoc, Iso.hom_inv_id, Category.comp_id, Linear.smul_comp] at e'
    simp only [covolSplit, castIso, eqToIso_refl, Iso.refl_inv, Category.id_comp, Category.assoc,
      Linear.smul_comp]
    exact e'
  have h2 : (β_ (copies Y 1) (copies Y 3)).hom ≫ S.volSplit 3 1 rfl = s • S.volSplit 1 3 rfl := by
    have e := A13.comp_antisymm S.anti
    have e' := (app Y 3 1).hom ≫= e
    simp only [Category.assoc, Iso.hom_inv_id_assoc, Linear.comp_smul] at e'
    simp only [volSplit, castIso, eqToIso_refl, Iso.refl_hom, Category.id_comp, Linear.comp_smul]
    exact e'
  have z := zigzag_swap _ _ _ _ s s h1 h2
  have hs : (-b') ^ 3 * s = 1 := by
    simp only [s]; linear_combination (b ^ 2 * b' ^ 2 + b * b' + 1) * hb
  have z' := congrArg (fun f => ((-b') ^ 3) • f) z
  simp only [smul_smul, hs, one_smul] at z'
  exact z'

/-- **The perfect pairing of level one with level three at degree four.** The volume form and the
coform split as three strands and one pair `Λ³ Y` with `Y`: after scaling the pairing by a unit the
zigzag on `Y` is the identity `p₁` and the zigzag on three copies is `p₃`. -/
theorem pairing_one_three (h : TwoEigenvalues a b Y) {a' b' : R} (ha : a * a' = 1)
    (hb : b * b' = 1) (hu : ∀ i, 0 < i → i ≤ 4 → IsUnit (qnum a b i))
    (top : ∀ {Z : C} (f : copies Y 5 ⟶ Z), Antisymm (-b) f → f = 0) :
    ∃ r : R, zigzagL (S.covolSplit 3 1 rfl) (r • S.volSplit 3 1 rfl) = antisymmetriser a b Y 1 ∧
      zigzagR (S.covolSplit 3 1 rfl) (r • S.volSplit 3 1 rfl) = antisymmetriser a b Y 3 := by
  refine ⟨-(a * qnum a b 4), ?_, ?_⟩
  · rw [zigzagL_smul, S.zigzagL_one_three hb, neg_smul, S.snake_one h hu top, antisymmetriser_one,
      neg_neg]
  · rw [zigzagR_smul]
    change (-(a * qnum a b 4)) • S.snakeM 3 1 rfl rfl = _
    have s3 := S.snake_three h ha hb hu top
    obtain ⟨v, hv⟩ := ((hu 2 (by norm_num) (by norm_num)).mul (hu 3 (by norm_num) (by norm_num))).mul
      (hu 4 (by norm_num) le_rfl) |>.exists_right_inv
    have e1 : (-(a * qnum a b 4)) • S.snakeM 3 1 rfl rfl
        = (a' ^ 6 * v * (-(a * qnum a b 4))) •
          ((a ^ 3 * qnum a b 2 * (a ^ 3 * qnum a b 4 * qnum a b 3)) • S.snakeM 3 1 rfl rfl) := by
      rw [smul_smul]; congr 1
      linear_combination (a * qnum a b 2 * qnum a b 3 * qnum a b 4 ^ 2 * v * (a * a' + 1) *
        (a ^ 2 * a' ^ 2 - a * a' + 1) * (a ^ 2 * a' ^ 2 + a * a' + 1)) * ha + (a * qnum a b 4) * hv
    have hsc := S.scale (k := 3) h ha hb hu top
    have tp : (a ^ 5 * b ^ 3) • antisymmetriser a b Y 3 = antisymmetriser a b Y 3 := by
      have w : (a ^ 5 * b ^ 3) • 𝟙 (copies Y 3) = 𝟙 (copies Y 3) := by
        have := congrArg (fun f => f ▷ copies Y 2) hsc
        simpa [MonoidalLinear.smul_whiskerRight] using this
      rw [← Category.id_comp (antisymmetriser a b Y 3), ← Linear.smul_comp, w]
    have tp' : (a' ^ 5 * b' ^ 3) • antisymmetriser a b Y 3 = antisymmetriser a b Y 3 := by
      conv_lhs => rw [← tp]
      rw [smul_smul, show a' ^ 5 * b' ^ 3 * (a ^ 5 * b ^ 3) = 1 by
        linear_combination (b ^ 3 * b' ^ 3 * (a ^ 4 * a' ^ 4 + a ^ 3 * a' ^ 3 + a ^ 2 * a' ^ 2
          + a * a' + 1)) * ha + (b ^ 2 * b' ^ 2 + b * b' + 1) * hb, one_smul]
    rw [e1, s3, smul_smul]
    conv_rhs => rw [← tp']
    congr 1
    linear_combination (a' ^ 5 * b' ^ 3 * qnum a b 2 * qnum a b 3 * qnum a b 4 * v) * ha
      + (a' ^ 5 * b' ^ 3) * hv

end VolumePair

end MathlibExt.ForceOfAStrand
