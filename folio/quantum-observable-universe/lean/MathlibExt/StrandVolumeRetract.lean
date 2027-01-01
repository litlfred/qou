import MathlibExt.StrandDimension

/-!
# Volume duality at every level: the retract half

`Y` is a strand of degree `m + i` whose crossing has the two eigenvalues `a` and `-b`, with a
volume form and coform `S` and a loop `O` of value `d` with `a^(m+i) d = qnum a b (m+i)`
(`Loop.dimension`). Closing the first `i` strands of the top antisymmetriser with `O`:

* `Loop.closeN_antisymmetriser`: gives a product of `i` factors times the antisymmetriser on `m`
  copies;
* `Loop.closeN_comp`: splits, for a map through an object `Z`, into a map into `i` antistrands
  next to `Z` followed by a map out of them.

Since the top antisymmetriser is the volume form followed by the coform, the antisymmetriser on
`m` copies factors through `i` copies of the antistrand `O.back`, up to a unit
(`VolumePair.retract`): the exterior state at level `m = k − i` is a retract of `i` antistrands.
For `i = 1` this is the first half of `VolumePair.dual_iso`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

omit [BraidedCategory C] in
/-- Closing the first strand of a map through `Z` splits at `Z`. -/
theorem closeFirst_comp {L Y : C} (c : 𝟙_ C ⟶ L ⊗ Y) (e : L ⊗ Y ⟶ 𝟙_ C) {A B Z : C}
    (t : Y ⊗ A ⟶ Z) (g : Z ⟶ Y ⊗ B) :
    closeFirst c e (t ≫ g) =
      ((λ_ A).inv ≫ c ▷ A ≫ (α_ L Y A).hom ≫ L ◁ t) ≫
        (L ◁ g ≫ (α_ L Y B).inv ≫ e ▷ B ≫ (λ_ B).hom) := by
  simp only [closeFirst, MonoidalCategory.whiskerLeft_comp, Category.assoc]

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

namespace Loop

variable {a b d : R} {Y : C} (O : Loop Y d)

/-- `i` antistrands of the loop `O` in front of `Z`, nested as the closings produce them. -/
def nest (i : ℕ) (Z : C) : C := Nat.rec (motive := fun _ => C → C) id (fun _ F Z => F (O.back ⊗ Z)) i Z

theorem nest_zero (Z : C) : O.nest 0 Z = Z := rfl
theorem nest_succ (i : ℕ) (Z : C) : O.nest (i + 1) Z = O.nest i (O.back ⊗ Z) := rfl

/-- Close the first `i` of `m + i` strands with the loop `O`. -/
def closeN {m : ℕ} : ∀ i, (copies Y (m + i) ⟶ copies Y (m + i)) → (copies Y m ⟶ copies Y m)
  | 0, f => f
  | i + 1, f => closeN i (O.close f)

theorem closeN_smul {m : ℕ} (t : R) : ∀ i (f : copies Y (m + i) ⟶ copies Y (m + i)),
    O.closeN i (t • f) = t • O.closeN i f
  | 0, _ => rfl
  | i + 1, f => by
    change O.closeN i (O.close (t • f)) = t • O.closeN i (O.close f)
    rw [close_smul, closeN_smul]

/-- **Closing `i` strands of a map through `Z` splits at `i` antistrands next to `Z`.** -/
theorem closeN_comp {m : ℕ} : ∀ i {Z : C} (t : copies Y (m + i) ⟶ Z) (g : Z ⟶ copies Y (m + i)),
    ∃ (T : copies Y m ⟶ O.nest i Z) (G : O.nest i Z ⟶ copies Y m),
      O.closeN i (t ≫ g) = T ≫ G
  | 0, Z, t, g => ⟨t, g, rfl⟩
  | i + 1, Z, t, g => by
    obtain ⟨T, G, e⟩ := closeN_comp i
      ((λ_ _).inv ≫ O.cup ▷ _ ≫ (α_ O.back Y _).hom ≫ O.back ◁ t)
      (O.back ◁ g ≫ (α_ O.back Y _).inv ≫ O.cap ▷ _ ≫ (λ_ _).hom)
    refine ⟨T, G, ?_⟩
    change O.closeN i (closeFirst O.cup O.cap (t ≫ g)) = _
    rw [closeFirst_comp]; exact e

/-- **Closing `i` strands of the antisymmetriser on `m + i` copies** gives the product of the
factors `qnum a b (j + 1)⁻¹ (a^j d − qnum a b j)` for `m ≤ j < m + i` times the antisymmetriser on
`m` copies. -/
theorem closeN_antisymmetriser (h : TwoEigenvalues a b Y) {m : ℕ} : ∀ i,
    (∀ j, 0 < j → j ≤ m + i → IsUnit (qnum a b j)) →
    O.closeN i (antisymmetriser a b Y (m + i)) =
      (∏ j ∈ Finset.range i, Ring.inverse (qnum a b (m + j + 1)) * (a ^ (m + j) * d - qnum a b (m + j)))
        • antisymmetriser a b Y m
  | 0, _ => by simp [closeN]
  | i + 1, hu => by
    have hu' : ∀ j, 0 < j → j ≤ m + i → IsUnit (qnum a b j) :=
      fun j h0 hj => hu j h0 (hj.trans (Nat.le_succ _))
    change O.closeN i (O.close (Ring.inverse (qnum a b (m + i + 1)) •
      candidate a b (antisymmetriser a b Y (m + i)))) = _
    rw [close_smul, O.close_antisymmetriser h hu', smul_smul, closeN_smul,
      closeN_antisymmetriser h i hu', smul_smul, Finset.prod_range_succ, mul_comm]

end Loop

namespace VolumePair

variable {a b d : R} {Y : C}

/-- **The exterior state at level `m` is a retract of `i` antistrands**, for a strand of degree
`m + i` with trivial determinant: the antisymmetriser on `m` copies factors through
`i` antistrands (`Loop.nest`). -/
theorem retract {m i : ℕ} (S : VolumePair a b Y (m + i)) (O : Loop Y d) (h : TwoEigenvalues a b Y)
    (hb : IsUnit b) (hu : ∀ j, 0 < j → j ≤ m + i → IsUnit (qnum a b j))
    (hd : a ^ (m + i) * d = qnum a b (m + i)) :
    ∃ (T : copies Y m ⟶ O.nest i (𝟙_ C)) (G : O.nest i (𝟙_ C) ⟶ copies Y m),
      T ≫ G = antisymmetriser a b Y m := by
  obtain ⟨T, G, e⟩ := O.closeN_comp i S.vol S.covol
  rw [S.vol_covol, O.closeN_antisymmetriser h i hu] at e
  set c := ∏ j ∈ Finset.range i, Ring.inverse (qnum a b (m + j + 1)) * (a ^ (m + j) * d - qnum a b (m + j))
  have hc : IsUnit c := by
    refine Finset.prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one fun j hj => ?_
    have hj' := Finset.mem_range.1 hj
    obtain ⟨u, hu1⟩ := hu (m + j + 1) (Nat.succ_pos _) (by omega)
    rw [← hu1, Ring.inverse_unit]
    refine (u⁻¹).isUnit.mul ?_
    have f := factor_eq (a := a) (b := b) (d := d) (m := i - j) (j := m + j)
      (by rw [show i - j + (m + j) = m + i by omega]; exact hd)
    have hr : IsUnit (b ^ (m + j) * qnum a b (i - j)) :=
      (hb.pow _).mul (hu _ (by omega) (by omega))
    rw [← f] at hr
    exact isUnit_of_mul_isUnit_right hr
  obtain ⟨c', hc'⟩ := hc
  refine ⟨(↑c'⁻¹ : R) • T, G, ?_⟩
  rw [Linear.smul_comp, ← e, smul_smul, ← hc', Units.inv_mul, one_smul]

end VolumePair

end MathlibExt.ForceOfAStrand
