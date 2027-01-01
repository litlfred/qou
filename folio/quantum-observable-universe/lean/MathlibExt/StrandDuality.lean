import MathlibExt.StrandDimension
import Mathlib.Tactic.LinearCombination

/-!
# Volume duality for a strand of degree `k + 1`

`Y` is a strand whose crossing has the two eigenvalues `a` and `-b`, of degree `k + 1` and with
trivial determinant; `S` is its volume form with the coform.

* `covol_slide`: a strand can be slid across the coform.
* `snake_value`: the volume form and the coform straighten a strand up to the number
  `(-b)^k a^(k+1) / qnum a b (k + 1)`.
* `scale`: sliding over and under gives the same, so `a^(k+2) b^k = 1`. For `a = r q`, `b = r q⁻¹`
  this is `(r^(k+1) q)² = 1`.
* `dual_iso`: the antistrand is the exterior state at level `k`.
* `strand_dimension_duality`: these results and the dimensions together.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- `k` copies of `Y` and one more on the right are `k + 1` copies. -/
def snoc (Y : C) : ∀ k, copies Y k ⊗ Y ≅ copies Y (k + 1)
  | 0 => λ_ Y ≪≫ (ρ_ Y).symm
  | k + 1 => α_ _ _ _ ≪≫ whiskerLeftIso Y (snoc Y k)

/-- Carry the first strand to the end, over all others. -/
def carry (Y : C) (k : ℕ) : copies Y (k + 1) ⟶ copies Y (k + 1) :=
  (β_ Y (copies Y k)).hom ≫ (snoc Y k).hom

theorem carry_succ (Y : C) (k : ℕ) :
    carry Y (k + 1) = firstCrossing Y k ≫ Y ◁ carry Y k := by
  simp only [carry, snoc, firstCrossing, braiding_tensor_right_hom, Iso.trans_hom,
    whiskerLeftIso_hom, MonoidalCategory.whiskerLeft_comp, Category.assoc, Iso.inv_hom_id_assoc]

theorem carry_zero (Y : C) : carry Y 0 = 𝟙 _ := by
  simp [carry, snoc]

/-- Carry the first strand to the end, under all others. -/
def carryUnder (Y : C) (k : ℕ) : copies Y (k + 1) ⟶ copies Y (k + 1) :=
  (β_ (copies Y k) Y).inv ≫ (snoc Y k).hom

/-- The other crossing of the first two copies. -/
def firstCrossingInv (Y : C) (k : ℕ) : copies Y (k + 2) ⟶ copies Y (k + 2) :=
  (α_ Y Y (copies Y k)).inv ≫ (β_ Y Y).inv ▷ copies Y k ≫ (α_ Y Y (copies Y k)).hom

theorem firstCrossing_inv (Y : C) (k : ℕ) : firstCrossing Y k ≫ firstCrossingInv Y k = 𝟙 _ := by
  simp [firstCrossing, firstCrossingInv]

theorem carryUnder_succ (Y : C) (k : ℕ) :
    carryUnder Y (k + 1) = firstCrossingInv Y k ≫ Y ◁ carryUnder Y k := by
  simp only [carryUnder, snoc, firstCrossingInv, braiding_tensor_left_inv, Iso.trans_hom,
    whiskerLeftIso_hom, MonoidalCategory.whiskerLeft_comp, Category.assoc, Iso.inv_hom_id_assoc]

theorem carryUnder_zero (Y : C) : carryUnder Y 0 = 𝟙 _ := by
  simp [carryUnder, snoc]

/-- A strand slides over a map out of the vacuum. -/
theorem slide_over {Y : C} {k : ℕ} (f : 𝟙_ C ⟶ copies Y k) :
    Y ◁ f ≫ carry Y k = (ρ_ Y).hom ≫ (λ_ Y).inv ≫ f ▷ Y ≫ (snoc Y k).hom := by
  rw [carry, ← Category.assoc, braiding_naturality_right]; simp

/-- A strand slides under a map out of the vacuum. -/
theorem slide_under {Y : C} {k : ℕ} (f : 𝟙_ C ⟶ copies Y k) :
    Y ◁ f ≫ carryUnder Y k = (ρ_ Y).hom ≫ (λ_ Y).inv ≫ f ▷ Y ≫ (snoc Y k).hom := by
  rw [carryUnder, ← Category.assoc, braiding_inv_naturality_right]; simp

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

theorem carry_acts (c : R) (Y : C) : ∀ k, Acts c Y (k + 1) (carry Y k) (c ^ k)
  | 0 => by rw [carry_zero, pow_zero]; exact .id _
  | k + 1 => by
    rw [carry_succ, pow_succ']; exact .comp (.crossing (.first k)) (carry_acts c Y k).whisker

theorem firstCrossingInv_eq {a b a' b' : R} {Y : C} (h : TwoEigenvalues a b Y) (ha : a * a' = 1)
    (hb : b * b' = 1) (k : ℕ) :
    firstCrossingInv Y k = (a' * b') • (firstCrossing Y k - (a - b) • 𝟙 _) := by
  have e : firstCrossing Y k ≫ ((a' * b') • (firstCrossing Y k - (a - b) • 𝟙 _)) = 𝟙 _ := by
    rw [Linear.comp_smul, Preadditive.comp_sub, h.first, Linear.comp_smul, Category.comp_id,
      add_sub_cancel_left, smul_smul, show a' * b' * (a * b) = (a * a') * (b * b') by ring, ha, hb]
    simp
  have i : firstCrossingInv Y k ≫ firstCrossing Y k = 𝟙 _ := by
    simp [firstCrossing, firstCrossingInv]
  calc firstCrossingInv Y k = firstCrossingInv Y k ≫ firstCrossing Y k ≫
        ((a' * b') • (firstCrossing Y k - (a - b) • 𝟙 _)) := by rw [e, Category.comp_id]
    _ = _ := by rw [← Category.assoc, i, Category.id_comp]

theorem carryUnder_acts {a b a' b' : R} {Y : C} (h : TwoEigenvalues a b Y) (ha : a * a' = 1)
    (hb : b * b' = 1) : ∀ k, Acts (-b) Y (k + 1) (carryUnder Y k) ((-b') ^ k)
  | 0 => by rw [carryUnder_zero, pow_zero]; exact .id _
  | k + 1 => by
    have t := Acts.smul (a' * b') (.sub (.crossing (c := -b) (Crossing.first (Y := Y) k))
      (.smul (a - b) (.id _)))
    have e : a' * b' * (-b - (a - b) * 1) = -b' := by linear_combination (-b') * ha
    rw [e] at t
    rw [carryUnder_succ, firstCrossingInv_eq h ha hb, pow_succ']
    exact .comp t (carryUnder_acts h ha hb k).whisker

theorem qnum_geom (a b : R) (k : ℕ) : (a - b) * qnum a b k = a ^ k - b ^ k := by
  induction k with
  | zero => simp [qnum]
  | succ k ih => rw [qnum_succ', mul_add, show (a - b) * (a * qnum a b k) = a * ((a - b) * qnum a b k) by ring, ih]; ring

omit [BraidedCategory C] [Preadditive C] [MonoidalPreadditive C] in
theorem curryLeft' {A A' B D Z : C} [ExactPairing B D] (g : A' ⟶ A) (F : A ⊗ B ⟶ Z) :
    tensorRightHomEquiv A' B D Z (g ▷ B ≫ F) = g ≫ tensorRightHomEquiv A B D Z F := by
  rw [← (tensorRightHomEquiv A' B D Z).symm.injective.eq_iff, Equiv.symm_apply_apply,
    tensorRightHomEquiv_symm_naturality, Equiv.symm_apply_apply]

theorem mate_smul {X Y D Z : C} [ExactPairing Y D] (r : R) (F : D ⊗ X ⟶ Z) :
    tensorLeftHomEquiv X Y D Z (r • F) = r • tensorLeftHomEquiv X Y D Z F := by
  simp [tensorLeftHomEquiv, MonoidalLinear.whiskerLeft_smul]

namespace VolumePair

variable {a b : R} {Y : C} {k : ℕ} (S : VolumePair a b Y (k + 1))

/-- Straighten a strand between the coform and the volume form. -/
def snake : Y ⟶ Y ⊗ 𝟙_ C :=
  (λ_ Y).inv ≫ S.covol ▷ Y ≫ (snoc Y (k + 1)).hom ≫ Y ◁ S.vol

/-- **The snake is a number**, found by sliding the strand over the coform. -/
theorem snake_value (h : TwoEigenvalues a b Y)
    (hu : ∀ i, 0 < i → i ≤ k + 1 → IsUnit (qnum a b i))
    (top : ∀ {Z : C} (f : copies Y (k + 2) ⟶ Z), Antisymm (-b) f → f = 0) :
    qnum a b (k + 1) • S.snake = ((-b) ^ k * a ^ (k + 1)) • (ρ_ Y).inv := by
  rw [← cancel_epi (ρ_ Y).hom, Linear.comp_smul, Linear.comp_smul, Iso.hom_inv_id]
  have e : (ρ_ Y).hom ≫ S.snake = (-b) ^ k • (Y ◁ S.covol ≫ firstCrossing Y k ≫ Y ◁ S.vol) := by
    have s := slide_over S.covol =≫ Y ◁ S.vol
    simp only [Category.assoc] at s
    rw [snake, ← s, carry_succ, Category.assoc, ← MonoidalCategory.whiskerLeft_comp,
      (carry_acts (-b) Y k).comp_antisymm S.anti, MonoidalLinear.whiskerLeft_smul]
    simp only [Linear.comp_smul]
  rw [e, smul_comm, S.slide_value h hu top, smul_smul]

/-- The same number, found by sliding under. -/
theorem snake_value_under {a' b' : R} (h : TwoEigenvalues a b Y) (ha : a * a' = 1)
    (hb : b * b' = 1) (hu : ∀ i, 0 < i → i ≤ k + 1 → IsUnit (qnum a b i))
    (top : ∀ {Z : C} (f : copies Y (k + 2) ⟶ Z), Antisymm (-b) f → f = 0) :
    qnum a b (k + 1) • S.snake = ((-1) ^ k * a') • (ρ_ Y).inv := by
  rw [← cancel_epi (ρ_ Y).hom, Linear.comp_smul, Linear.comp_smul, Iso.hom_inv_id]
  have o : Y ◁ S.covol ≫ Y ◁ S.vol = 𝟙 _ := by
    rw [← MonoidalCategory.whiskerLeft_comp, S.covol_vol, MonoidalCategory.whiskerLeft_id]
  have e : (ρ_ Y).hom ≫ S.snake
      = (-b') ^ k • (Y ◁ S.covol ≫ firstCrossingInv Y k ≫ Y ◁ S.vol) := by
    have s := slide_under S.covol =≫ Y ◁ S.vol
    simp only [Category.assoc] at s
    rw [snake, ← s, carryUnder_succ, Category.assoc, ← MonoidalCategory.whiskerLeft_comp,
      (carryUnder_acts h ha hb k).comp_antisymm S.anti, MonoidalLinear.whiskerLeft_smul]
    simp only [Linear.comp_smul]
  have f : qnum a b (k + 1) • (Y ◁ S.covol ≫ firstCrossingInv Y k ≫ Y ◁ S.vol)
      = (a' * b' * b ^ (k + 1)) • 𝟙 _ := by
    rw [firstCrossingInv_eq h ha hb]
    simp only [Linear.smul_comp, Linear.comp_smul, Preadditive.sub_comp, Preadditive.comp_sub,
      Category.id_comp]
    rw [o, smul_comm, smul_sub, S.slide_value h hu top, smul_smul, ← sub_smul, smul_smul]
    congr 1
    linear_combination (-(a' * b')) * qnum_geom a b (k + 1)
  rw [e, smul_comm, f, smul_smul]
  congr 1
  have : b' ^ k * b ^ k = 1 := by rw [← mul_pow, mul_comm b', hb, one_pow]
  rw [neg_pow b' k, pow_succ]
  linear_combination ((-1) ^ k * a' * b' * b) * this + ((-1) ^ k * a') * hb

include S in
/-- **The scale of the crossing is not free**: `a^(k+2) b^k = 1` on `Y`. -/
theorem scale {a' b' : R} (h : TwoEigenvalues a b Y) (ha : a * a' = 1) (hb : b * b' = 1)
    (hu : ∀ i, 0 < i → i ≤ k + 1 → IsUnit (qnum a b i))
    (top : ∀ {Z : C} (f : copies Y (k + 2) ⟶ Z), Antisymm (-b) f → f = 0) :
    (a ^ (k + 2) * b ^ k) • 𝟙 Y = 𝟙 Y := by
  have e := (S.snake_value h hu top).symm.trans (S.snake_value_under h ha hb hu top)
  have e' := congrArg (fun t => ((-1) ^ k * a) • (t ≫ (ρ_ Y).hom)) e
  simp only [Linear.smul_comp, Iso.inv_hom_id, smul_smul] at e'
  have s : ((-1 : R) ^ k) * (-1) ^ k = 1 := by rw [← mul_pow]; simp
  rw [show (-1) ^ k * a * ((-b) ^ k * a ^ (k + 1)) = a ^ (k + 2) * b ^ k by
      rw [neg_pow b k]; linear_combination (a ^ (k + 2) * b ^ k) * s,
    show (-1) ^ k * a * ((-1) ^ k * a') = 1 by linear_combination (a * a') * s + ha,
    one_smul] at e'
  exact e'

variable {d : R} (O : Loop Y d)

/-- Take one strand away from the coform. -/
def fromDual : O.back ⟶ copies Y k :=
  (ρ_ _).inv ≫ O.back ◁ S.covol ≫ (α_ _ _ _).inv ≫ O.cap ▷ copies Y k ≫ (λ_ _).hom

/-- Put `k` strands into the volume form. -/
def toDual : copies Y k ⟶ O.back :=
  (λ_ _).inv ≫ O.cup ▷ copies Y k ≫ (α_ _ _ _).hom ≫ O.back ◁ S.vol ≫ (ρ_ _).hom

theorem toDual_fromDual : S.toDual O ≫ S.fromDual O = O.close (S.vol ≫ S.covol) := by
  simp only [toDual, fromDual, Loop.close, closeFirst, MonoidalCategory.whiskerLeft_comp,
    Category.assoc, Iso.hom_inv_id_assoc]

theorem fromDual_proj (hu : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) :
    S.fromDual O ≫ antisymmetriser a b Y k = S.fromDual O := by
  have e : S.covol ≫ Y ◁ antisymmetriser a b Y k = S.covol := by
    rw [(antisymmetriser_acts Y hu).whisker.antisymm_comp S.coanti, one_smul]
  simp only [fromDual, Category.assoc]
  rw [← leftUnitor_naturality, ← whisker_exchange_assoc, ← associator_inv_naturality_right_assoc,
    ← MonoidalCategory.whiskerLeft_comp_assoc, e]

/-- The volume form as a pairing of the antistrand with one strand. -/
def pairDual : O.back ⊗ Y ⟶ 𝟙_ C :=
  S.fromDual O ▷ Y ≫ (snoc Y k).hom ≫ S.vol

theorem covol_eq [ExactPairing Y O.back] (hc : O.cap = ε_ Y O.back) :
    S.covol = η_ Y O.back ≫ Y ◁ S.fromDual O := by
  have t := (tensorLeftHomEquiv (𝟙_ C) Y O.back (copies Y k)).apply_symm_apply S.covol
  simp only [tensorLeftHomEquiv, Equiv.coe_fn_mk, Equiv.coe_fn_symm_mk] at t
  rw [← hc] at t
  refine t.symm.trans ?_
  simp [fromDual, unitors_inv_equal]

/-- The mate of the pairing is the snake. -/
theorem mate_pairDual [ExactPairing Y O.back] (hc : O.cap = ε_ Y O.back) :
    tensorLeftHomEquiv Y Y O.back (𝟙_ C) (S.pairDual O) = S.snake := by
  simp only [tensorLeftHomEquiv, Equiv.coe_fn_mk, pairDual, snake, S.covol_eq O hc, snoc,
    MonoidalCategory.whiskerLeft_comp, comp_whiskerRight, Category.assoc, Iso.trans_hom,
    whiskerLeftIso_hom, associator_naturality_middle_assoc]

omit [BraidedCategory C] [Preadditive C] [MonoidalPreadditive C] in
theorem mate_ev {L : C} [ExactPairing Y L] :
    tensorLeftHomEquiv Y Y L (𝟙_ C) (ε_ Y L) = (ρ_ Y).inv := by
  simp only [tensorLeftHomEquiv, Equiv.coe_fn_mk]
  rw [ExactPairing.evaluation_coevaluation]; simp

omit [BraidedCategory C] [Preadditive C] [MonoidalPreadditive C] in
/-- An endomorphism of the antistrand is determined by its pairing with the strand. -/
theorem end_eq_id {L : C} [ExactPairing Y L] {θ : L ⟶ L} (h : θ ▷ Y ≫ ε_ Y L = ε_ Y L) :
    θ = 𝟙 L := by
  have e : tensorRightHomEquiv L Y L (𝟙_ C) (ε_ Y L) = (λ_ L).inv := by
    simp only [tensorRightHomEquiv, Equiv.coe_fn_mk]
    rw [ExactPairing.coevaluation_evaluation]; simp
  have t := congrArg (tensorRightHomEquiv L Y L (𝟙_ C)) h
  rw [curryLeft', e] at t
  rw [← cancel_mono (λ_ L).inv, t, Category.id_comp]

variable (E : ExteriorPower (-b) Y k)

/-- The antisymmetriser as a map from the exterior power. -/
noncomputable def incl (h : TwoEigenvalues a b Y) (hu : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) :
    E.obj ⟶ copies Y k :=
  E.desc _ (isAntisymmetriser h hu).left

/-- **The antistrand is the exterior state at level `k`.** The strand has degree `k + 1` and trivial
determinant, and the loop closes on the same side as the evaluation. -/
theorem dual_iso [ExactPairing Y O.back] (hc : O.cap = ε_ Y O.back) {a' b' : R}
    (h : TwoEigenvalues a b Y) (ha : a * a' = 1) (hb : b * b' = 1)
    (hu : ∀ i, 0 < i → i ≤ k + 1 → IsUnit (qnum a b i))
    (hd : a ^ (k + 1) * d = qnum a b (k + 1))
    (top : ∀ {Z : C} (f : copies Y (k + 2) ⟶ Z), Antisymm (-b) f → f = 0) :
    IsIso (S.fromDual O ≫ E.π) := by
  have hu' : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i) := fun i h0 hi => hu i h0 (hi.trans k.le_succ)
  set p := antisymmetriser a b Y k with hp
  set i := incl E h hu' with hi
  have pi : E.π ≫ i = p := E.fac _ _
  have ip : i ≫ E.π = 𝟙 _ := E.uniq _ _ (by
    rw [← Category.assoc, pi, antisymmetriser_comp hu' E.anti, Category.comp_id])
  have U : IsUnit (qnum a b (k + 1)) := hu _ k.succ_pos le_rfl
  have au : IsUnit a := IsUnit.of_mul_eq_one _ ha
  have bu : IsUnit b := IsUnit.of_mul_eq_one _ hb
  -- closing the first strand of the top antisymmetriser
  have cl : (a * qnum a b (k + 1)) • (S.toDual O ≫ S.fromDual O) = b ^ k • p := by
    rw [toDual_fromDual, S.vol_covol, mul_smul, ← Loop.close_smul, antisymmetriser, smul_smul,
      Ring.mul_inverse_cancel _ U, one_smul, O.close_antisymmetriser h hu', smul_smul]
    congr 1
    have := factor_eq (a := a) (b := b) (d := d) (m := 1) (j := k) (by rw [add_comm]; exact hd)
    simpa [qnum] using this
  obtain ⟨t, ht⟩ := (bu.pow k)
  have tb : (↑t⁻¹ : R) * b ^ k = 1 := by rw [← ht]; exact t.inv_mul
  let n : E.obj ⟶ O.back := (↑t⁻¹ * (a * qnum a b (k + 1))) • (i ≫ S.toDual O)
  have nm : n ≫ S.fromDual O ≫ E.π = 𝟙 _ := by
    have : n ≫ S.fromDual O ≫ E.π
        = (↑t⁻¹ : R) • (i ≫ ((a * qnum a b (k + 1)) • (S.toDual O ≫ S.fromDual O)) ≫ E.π) := by
      simp only [n, Linear.smul_comp, Linear.comp_smul, Category.assoc, smul_smul]
    rw [this, cl, Linear.smul_comp, Linear.comp_smul, smul_smul, tb, one_smul, ← pi,
      Category.assoc, ip, Category.comp_id, ip]
  -- the pairing of the antistrand with the strand is the evaluation up to a unit
  have g : qnum a b (k + 1) • S.pairDual O = ((-b) ^ k * a ^ (k + 1)) • ε_ Y O.back := by
    apply (tensorLeftHomEquiv Y Y O.back (𝟙_ C)).injective
    rw [mate_smul, mate_smul, S.mate_pairDual O hc, mate_ev, S.snake_value h hu top]
  have w : IsUnit ((-b) ^ k * a ^ (k + 1)) := (bu.neg.pow k).mul (au.pow _)
  have mn : (S.fromDual O ≫ E.π) ≫ n = 𝟙 _ := by
    apply end_eq_id (Y := Y)
    have q : ((S.fromDual O ≫ E.π) ≫ n) ≫ S.fromDual O = S.fromDual O := by
      have r : n ≫ S.fromDual O ≫ p = i := by
        rw [← pi]
        simp only [← Category.assoc] at nm ⊢
        rw [nm, Category.id_comp]
      have s := S.fromDual_proj O hu'
      rw [← hp] at s
      calc _ = S.fromDual O ≫ E.π ≫ n ≫ S.fromDual O ≫ p := by rw [s]; simp only [Category.assoc]
        _ = _ := by rw [r, pi, s]
    have q' : ((S.fromDual O ≫ E.π) ≫ n) ▷ Y ≫ S.pairDual O = S.pairDual O := by
      rw [pairDual, ← Category.assoc, ← comp_whiskerRight, q]
    refine w.smul_left_cancel.1 ?_
    rw [← Linear.comp_smul, ← g, Linear.comp_smul, q']
  exact ⟨n, mn, nm⟩

end VolumePair

/-- **Dimension and volume duality** for a strand `Y` of degree `k + 1` with trivial determinant
whose crossing has the two eigenvalues `a` and `-b`, where the scalars act faithfully on the vacuum:
the value of the closed strand, the value of its closed exterior states, the antistrand as the
exterior state at level `k`, and the condition on the scale of the crossing. -/
theorem strand_dimension_duality {a b a' b' d : R} {Y : C} {k : ℕ} (h : TwoEigenvalues a b Y)
    (ha : a * a' = 1) (hb : b * b' = 1) (hu : ∀ i, 0 < i → i ≤ k + 1 → IsUnit (qnum a b i))
    (hR : ∀ r s : R, r • 𝟙 (𝟙_ C) = s • 𝟙 (𝟙_ C) → r = s)
    (T : ExteriorPower (-b) Y (k + 1)) (t : T.obj ≅ 𝟙_ C) (E : ExteriorPower (-b) Y k)
    (top : ∀ {Z : C} (f : copies Y (k + 2) ⟶ Z), Antisymm (-b) f → f = 0)
    (O : Loop Y d) [ExactPairing Y O.back] (hc : O.cap = ε_ Y O.back) :
    a ^ (k + 1) * d = qnum a b (k + 1) ∧
    (∀ i, i ≤ k + 1 → (∏ j ∈ Finset.range i, a ^ (k + 1 - j) * qnum a b (j + 1)) •
        O.closeAll (antisymmetriser a b Y i)
      = (∏ j ∈ Finset.range i, b ^ j * qnum a b (k + 1 - j)) • 𝟙 (𝟙_ C)) ∧
    IsIso ((volumePair h hu T t).fromDual O ≫ E.π) ∧
    (a ^ (k + 2) * b ^ k) • 𝟙 Y = 𝟙 Y := by
  have hd : a ^ (k + 1) * d = qnum a b (k + 1) :=
    hR _ _ (O.dimension h hu (volumePair h hu T t) top)
  refine ⟨hd, fun i hi => ?_, VolumePair.dual_iso _ O E hc h ha hb hu hd top,
    VolumePair.scale (volumePair h hu T t) h ha hb hu top⟩
  rw [Finset.prod_mul_distrib, mul_smul,
    O.closeAll_antisymmetriser h fun j h0 hj => hu j h0 (hj.trans hi), smul_smul,
    ← Finset.prod_mul_distrib]
  congr 1
  refine Finset.prod_congr rfl fun j hj => ?_
  have hj' : k + 1 - j + j = k + 1 := by have := Finset.mem_range.1 hj; omega
  exact factor_eq (by rw [hj']; exact hd)

end MathlibExt.ForceOfAStrand
