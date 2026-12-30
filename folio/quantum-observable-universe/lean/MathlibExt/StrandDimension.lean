import MathlibExt.StrandAntisymmetriser

/-!
# The dimension of a strand of degree `k` and of its exterior states

`Y` is a strand whose crossing has the two eigenvalues `a` and `-b`, as in
`MathlibExt.StrandAntisymmetriser`. A loop of `Y` is given by an object `L` with
`u : 𝟙 ⟶ L ⊗ Y` and `v : L ⊗ Y ⟶ 𝟙`; its value is `d`, and a loop around one crossing is the
identity (`Loop`).

* `Loop.close_candidate`: closing the first strand of the next antisymmetriser gives
  `a^k d - qnum a b k` times the antisymmetriser on `k` copies.
* `Loop.dimension`: if `Y` has degree `k` with trivial determinant, then `a^k d = qnum a b k`.
  For `a = r q`, `b = r q⁻¹` this is `d = r⁻¹ q⁻ᵏ [k]`.
* `Loop.closeAll_antisymmetriser`: the closed `i`-th exterior state, as a product of `i` factors.
* `factor_eq`: in degree `k` the `j`-th factor is `b^j qnum a b (k - j)` divided by `a^(k-j)`, which
  gives the Gaussian binomial coefficient.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- Close the first strand of `f`. -/
def closeFirst {L Y : C} (c : 𝟙_ C ⟶ L ⊗ Y) (e : L ⊗ Y ⟶ 𝟙_ C) {A B : C} (f : Y ⊗ A ⟶ Y ⊗ B) :
    A ⟶ B :=
  (λ_ A).inv ≫ c ▷ A ≫ (α_ L Y A).hom ≫ L ◁ f ≫ (α_ L Y B).inv ≫ e ▷ B ≫ (λ_ B).hom

section
variable {L Y : C} (c : 𝟙_ C ⟶ L ⊗ Y) (e : L ⊗ Y ⟶ 𝟙_ C)

omit [BraidedCategory C] in
theorem closeFirst_natural {A A' B B' : C} (g : A' ⟶ A) (f : Y ⊗ A ⟶ Y ⊗ B) (g' : B ⟶ B') :
    closeFirst c e (Y ◁ g ≫ f ≫ Y ◁ g') = g ≫ closeFirst c e f ≫ g' := by
  simp only [closeFirst, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc, leftUnitor_naturality,
    ← associator_naturality_right_assoc, ← whisker_exchange_assoc, leftUnitor_inv_naturality_assoc]

omit [BraidedCategory C] in
theorem closeFirst_whiskerRight {A B : C} (f : Y ⊗ A ⟶ Y ⊗ B) (K : C) :
    closeFirst c e ((α_ Y A K).inv ≫ f ▷ K ≫ (α_ Y B K).hom) = closeFirst c e f ▷ K := by
  simp only [closeFirst]; monoidal

theorem closeFirst_firstCrossing (k : ℕ) :
    closeFirst c e (firstCrossing Y k) = closeFirst c e (β_ Y Y).hom ▷ copies Y k :=
  closeFirst_whiskerRight c e _ _
end

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **A loop** of the strand `Y` with the value `d`, framed so that the loop around one crossing is
the identity. -/
structure Loop (Y : C) (d : R) where
  /-- the strand that goes back -/
  back : C
  /-- the lower end of the loop -/
  cup : 𝟙_ C ⟶ back ⊗ Y
  /-- the upper end of the loop -/
  cap : back ⊗ Y ⟶ 𝟙_ C
  value : cup ≫ cap = d • 𝟙 _
  curl : closeFirst cup cap (β_ Y Y).hom = 𝟙 Y

namespace Loop

variable {a b d : R} {Y : C} (O : Loop Y d)

/-- Close the first strand with the loop `O`. -/
def close {A B : C} (f : Y ⊗ A ⟶ Y ⊗ B) : A ⟶ B := closeFirst O.cup O.cap f

theorem close_sub {A B : C} (f g : Y ⊗ A ⟶ Y ⊗ B) : O.close (f - g) = O.close f - O.close g := by
  simp only [close, closeFirst, whiskerLeft_sub', Preadditive.sub_comp, Preadditive.comp_sub]

theorem close_smul {A B : C} (t : R) (f : Y ⊗ A ⟶ Y ⊗ B) : O.close (t • f) = t • O.close f := by
  simp only [close, closeFirst, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul]

theorem close_whisker {A B : C} (g : A ⟶ B) : O.close (Y ◁ g) = d • g := by
  have h : O.close (𝟙 (Y ⊗ A)) = d • 𝟙 A := by
    have : closeFirst O.cup O.cap (𝟙 (Y ⊗ A)) = (λ_ A).inv ≫ (O.cup ≫ O.cap) ▷ A ≫ (λ_ A).hom := by
      simp [closeFirst]
    rw [close, this, O.value]
    simp [MonoidalLinear.smul_whiskerRight]
  have n := closeFirst_natural O.cup O.cap (𝟙 A) (𝟙 (Y ⊗ A)) g
  simp only [MonoidalCategory.whiskerLeft_id, Category.id_comp] at n
  change closeFirst _ _ _ = _
  rw [n]; change O.close _ ≫ g = _
  rw [h, Linear.smul_comp, Category.id_comp]

theorem close_firstCrossing (k : ℕ) : O.close (firstCrossing Y k) = 𝟙 _ := by
  rw [close, closeFirst_firstCrossing, O.curl]; simp [copies]

/-- **Closing the first strand of the next antisymmetriser** gives a multiple of the one before. -/
theorem close_candidate {k : ℕ} {p : copies Y k ⟶ copies Y k} (hp : p ≫ p = p) (h0 : k = 0 → p = 𝟙 _) :
    O.close (candidate a b p) = (a ^ k * d - qnum a b k) • p := by
  cases k with
  | zero =>
    have := O.close_whisker (𝟙 (copies Y 0))
    rw [MonoidalCategory.whiskerLeft_id] at this
    change O.close (𝟙 _) = _
    rw [h0 rfl]; simpa [qnum] using this
  | succ k =>
    have n := closeFirst_natural O.cup O.cap p (firstCrossing Y k) p
    have n' : O.close (Y ◁ p ≫ firstCrossing Y k ≫ Y ◁ p) = p := by
      change closeFirst _ _ _ = _
      rw [n]; change p ≫ O.close _ ≫ p = _
      rw [close_firstCrossing]; exact (congrArg _ (Category.id_comp p)).trans hp
    change O.close (_ • _ - _ • _) = _
    rw [close_sub, close_smul, close_smul, close_whisker, n', smul_smul, sub_smul]

theorem close_antisymmetriser (h : TwoEigenvalues a b Y) {k : ℕ}
    (hu : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) :
    O.close (candidate a b (antisymmetriser a b Y k))
      = (a ^ k * d - qnum a b k) • antisymmetriser a b Y k :=
  O.close_candidate (antisymmetriser_comp hu (isAntisymmetriser h hu).left)
    (by rintro rfl; rfl)

include O in
/-- **The dimension of a strand of degree `k`** with trivial determinant: `a^k d = qnum a b k`. -/
theorem dimension (h : TwoEigenvalues a b Y) {k : ℕ}
    (hu : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) (S : VolumePair a b Y k)
    (top : ∀ {Z : C} (f : copies Y (k + 1) ⟶ Z), Antisymm (-b) f → f = 0) :
    (a ^ k * d) • 𝟙 (𝟙_ C) = qnum a b k • 𝟙 (𝟙_ C) := by
  have z := O.close_antisymmetriser h hu
  rw [top _ (candidate_antisymm h hu)] at z
  have z0 : O.close (0 : Y ⊗ copies Y k ⟶ Y ⊗ copies Y k) = 0 := by
    simpa using O.close_smul (0 : R) (0 : Y ⊗ copies Y k ⟶ Y ⊗ copies Y k)
  have e := congrArg (fun t => S.covol ≫ t ≫ S.vol) (z0.symm.trans z)
  simp only [Limits.zero_comp, Limits.comp_zero, Linear.smul_comp, Linear.comp_smul] at e
  rw [antisymmetriser_comp hu S.anti, S.covol_vol, sub_smul] at e
  exact sub_eq_zero.1 e.symm

/-- Close all strands, from the first to the last. -/
def closeAll : ∀ {k : ℕ}, (copies Y k ⟶ copies Y k) → (𝟙_ C ⟶ 𝟙_ C)
  | 0, f => f
  | _ + 1, f => closeAll (O.close f)

theorem closeAll_smul (t : R) : ∀ {k : ℕ} (f : copies Y k ⟶ copies Y k),
    O.closeAll (t • f) = t • O.closeAll f
  | 0, _ => rfl
  | _ + 1, f => by
    change O.closeAll (O.close (t • f)) = t • O.closeAll (O.close f)
    rw [close_smul, closeAll_smul]

/-- **The closed `i`-th exterior state**, multiplied by `qnum a b 1 ⋯ qnum a b i`, is the product of
the factors `a^j d - qnum a b j` for `j < i`. -/
theorem closeAll_antisymmetriser (h : TwoEigenvalues a b Y) : ∀ {i : ℕ},
    (∀ j, 0 < j → j ≤ i → IsUnit (qnum a b j)) →
    (∏ j ∈ Finset.range i, qnum a b (j + 1)) • O.closeAll (antisymmetriser a b Y i)
      = (∏ j ∈ Finset.range i, (a ^ j * d - qnum a b j)) • 𝟙 (𝟙_ C)
  | 0, _ => by simp [closeAll, antisymmetriser, copies]
  | i + 1, hu => by
    have hu' : ∀ j, 0 < j → j ≤ i → IsUnit (qnum a b j) :=
      fun j h0 hj => hu j h0 (hj.trans (Nat.le_succ i))
    have e : qnum a b (i + 1) • O.closeAll (antisymmetriser a b Y (i + 1))
        = (a ^ i * d - qnum a b i) • O.closeAll (antisymmetriser a b Y i) := by
      rw [← closeAll_smul, antisymmetriser, smul_smul,
        Ring.mul_inverse_cancel _ (hu _ i.succ_pos le_rfl), one_smul]
      change O.closeAll (O.close _) = _
      rw [O.close_antisymmetriser h hu', closeAll_smul]
    rw [Finset.prod_range_succ, Finset.prod_range_succ, mul_smul, e, smul_comm,
      closeAll_antisymmetriser h hu', smul_smul, mul_comm]

end Loop

/-- `qnum a b (m + j) = a^m qnum a b j + b^j qnum a b m`. -/
theorem qnum_add (a b : R) (m j : ℕ) :
    qnum a b (m + j) = a ^ m * qnum a b j + b ^ j * qnum a b m := by
  induction m with
  | zero => simp [qnum]
  | succ m ih =>
    rw [show m + 1 + j = (m + j) + 1 by omega, qnum_succ' a b (m + j), ih, qnum_succ' a b m]
    ring

/-- **The factors in degree `k = m + j`**: with `a^k d = qnum a b k`, the factor of the `j`-th step
is `b^j qnum a b (k - j)` divided by `a^(k-j)`. -/
theorem factor_eq {a b d : R} {m j : ℕ} (hd : a ^ (m + j) * d = qnum a b (m + j)) :
    a ^ m * (a ^ j * d - qnum a b j) = b ^ j * qnum a b m := by
  rw [mul_sub, ← mul_assoc, ← pow_add, hd, qnum_add]; ring

end MathlibExt.ForceOfAStrand
