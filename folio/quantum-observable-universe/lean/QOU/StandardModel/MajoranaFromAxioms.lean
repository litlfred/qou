import QOU.StandardModel.StandardModelComplete
import QOU.StandardModel.MajoranaPairDeterminant

/-!
# The axioms of the Standard Model allow a Majorana mass

Bean `qou-8are`. The statements are read off `Axioms` (`def:standard-model`).

1. `determinant_trivial_iff`: given **S0**, the antimatter clause of **S1** holds exactly when the
   determinant `Λ³ W ⊗ Λ² V ⊗ L^(3x + 2y)` of the charged strands is the vacuum.
2. `Axioms.neutrino_iso_unit`: the state at `(0, 0)` of every generation is the vacuum. This uses only the
   clause of **S1** that lists the states.
3. `Axioms.majorana_allowed`: so for every two generations the pair of these states is the vacuum, every
   grading is zero on it, and it has a nonzero morphism to the vacuum.
4. `Axioms.determinant_neutral`: every grading is zero on the determinant of the charged strands.
5. `Axioms.bMinusL_not_grading`: no grading takes the values of `3 (B - L)` on the charged strands, `-2` on
   `W` and `0` on `V`, nor its value `3` on the state at `(0, 0)`.

A nonzero morphism says that the term is allowed. Nothing here says that it is present, or how large it is.
-/

set_option autoImplicit false

namespace QOU.StandardModel

open CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand MathlibExt.MugerCentre
open MathlibExt.StrandsSplit StrandGrid
open QOU.StandardModel.MajoranaPairDeterminant (Charge)

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- Two exterior powers of the same strand and level are isomorphic. -/
theorem exteriorPower_iso {c : R} {Y : C} {k : ℕ} (E F : ExteriorPower c Y k) :
    Nonempty (E.obj ≅ F.obj) :=
  ⟨{ hom := E.desc F.π F.anti
     inv := F.desc E.π E.anti
     hom_inv_id := E.uniq _ _ (by rw [← Category.assoc, E.fac, F.fac, Category.comp_id])
     inv_hom_id := F.uniq _ _ (by rw [← Category.assoc, F.fac, E.fac, Category.comp_id]) }⟩

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- Level zero is the vacuum. -/
theorem exteriorPower_zero_iso {c : R} {Y : C} (E : ExteriorPower c Y 0) :
    Nonempty (E.obj ≅ 𝟙_ C) := by
  have ha : Antisymm c (𝟙 (copies Y 0)) := fun g hg => nomatch hg
  exact ⟨{ hom := E.desc (𝟙 _) ha
           inv := E.π
           hom_inv_id := E.uniq _ _ (by
             rw [← Category.assoc, E.fac]; exact (Category.id_comp _).trans (Category.comp_id _).symm)
           inv_hom_id := E.fac _ ha }⟩

omit [Preadditive C] [MonoidalPreadditive C] in
/-- `n` copies of a line and `n` copies of its dual are together the vacuum. -/
theorem copies_tensor_dual {L L' : C} (e : L ⊗ L' ≅ 𝟙_ C) :
    ∀ n : ℕ, Nonempty (copies L n ⊗ copies L' n ≅ 𝟙_ C)
  | 0 => ⟨λ_ _⟩
  | n + 1 => by
    obtain ⟨i⟩ := copies_tensor_dual e n
    exact ⟨(⟨tensorμ L (copies L n) L' (copies L' n), tensorδ L (copies L n) L' (copies L' n),
      by simp, by simp⟩ : (L ⊗ copies L n) ⊗ (L' ⊗ copies L' n) ≅ _) ≪≫ (e ⊗ᵢ i) ≪≫ λ_ _⟩

omit [Preadditive C] [MonoidalPreadditive C] in
/-- A line and its given dual are together the vacuum. -/
theorem line_tensor_dual {L L' : C} [p : ExactPairing L L'] (h : IsLine L) :
    Nonempty (L ⊗ L' ≅ 𝟙_ C) := by
  obtain ⟨D, d, i⟩ := h
  exact ⟨β_ L L' ≪≫ whiskerRightIso (rightDualIso p d) L ≪≫ asIso (ε_ L D)⟩

/-- **No nonzero power of `L` is the vacuum**, for powers of either sign. -/
theorem linePower_trivial_iff {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] (h : SplitStrands a b L L' V V' W W') (z : ℤ) :
    Nonempty (linePower L L' z ≅ 𝟙_ C) ↔ z = 0 := by
  constructor
  · rintro ⟨i⟩
    cases z with
    | ofNat n =>
      rcases Nat.eq_zero_or_pos n with rfl | hn
      · rfl
      · exact ((h.line_powers hn).false i).elim
    | negSucc n =>
      obtain ⟨e⟩ := line_tensor_dual (L' := L') h.line
      obtain ⟨j⟩ := copies_tensor_dual e (n + 1)
      let i' : copies L' (n + 1) ≅ 𝟙_ C := i
      exact ((h.line_powers n.succ_pos).false
        ((ρ_ _).symm ≪≫ whiskerLeftIso _ i'.symm ≪≫ j)).elim
  · rintro rfl
    exact ⟨Iso.refl _⟩

/-- **Given S0, the antimatter clause of S1 says that the determinant of the charged strands is the
vacuum.** The determinant is the state at levels `3` of `W` and `2` of `V`, with `3x + 2y` units of `L`. -/
theorem determinant_trivial_iff {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] (h : SplitStrands a b L L' V V' W W') (x y : ℤ)
    (EW : ExteriorPower b W 3) (EV : ExteriorPower a V 2) :
    (∀ p, Matter p → ∃ p', ¬ Matter p' ∧ kind x y p' = dualKind x y p) ↔
      Nonempty ((EW.obj ⊗ EV.obj) ⊗ linePower L L' (3 * x + 2 * y) ≅ 𝟙_ C) := by
  obtain ⟨FV, ⟨iV⟩⟩ := h.two.det
  obtain ⟨FW, ⟨iW⟩⟩ := h.three.det
  obtain ⟨jV⟩ := exteriorPower_iso EV FV
  obtain ⟨jW⟩ := exteriorPower_iso EW FW
  let e : (EW.obj ⊗ EV.obj) ⊗ linePower L L' (3 * x + 2 * y) ≅ linePower L L' (3 * x + 2 * y) :=
    whiskerRightIso (((jW ≪≫ iW) ⊗ᵢ (jV ≪≫ iV)) ≪≫ λ_ _) _ ≪≫ λ_ _
  rw [antiparticles_iff, ← linePower_trivial_iff h]
  exact ⟨fun ⟨i⟩ => ⟨e ≪≫ i⟩, fun ⟨i⟩ => ⟨e.symm ≪≫ i⟩⟩

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- The state at `(0, 0)` is the vacuum. -/
theorem IsGeneration.neutrino_iso_unit {a b : R} {L L' V W : C} {x y : ℤ} {M : Position → C}
    (h : IsGeneration a b L L' V W x y M) : Nonempty (M (0, 0) ≅ 𝟙_ C) := by
  obtain ⟨EW, _, EV, _, -, -, ⟨i⟩⟩ := h (0, 0)
  obtain ⟨jW⟩ := exteriorPower_zero_iso EW
  obtain ⟨jV⟩ := exteriorPower_zero_iso EV
  have hc : charge x y ((0, 0) : Position) = 0 := by simp [charge]
  let k : linePower L L' (charge x y ((0, 0) : Position)) ≅ 𝟙_ C := eqToIso (by rw [hc]; rfl)
  exact ⟨i ≪≫ ((jW ⊗ᵢ jV) ≪≫ λ_ _ ⊗ᵢ k) ≪≫ λ_ _⟩

/-- `k` copies of a strand carry `k` times its charge. -/
theorem Charge.copies {C : Type u} [Category.{v} C] [Limits.HasZeroMorphisms C] [MonoidalCategory C]
    {A : Type*} [AddCommGroup A] (Q : Charge C A) {q : A} {Y : C} (h : Q.carries q Y) :
    ∀ k : ℕ, Q.carries (k • q) (MathlibExt.ForceOfAStrand.copies Y k)
  | 0 => by rw [zero_smul]; exact Q.unit
  | k + 1 => by rw [succ_nsmul']; exact Q.tensor h (Charge.copies Q h k)

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- A grading is zero on `k` copies of a strand whose `k`-th exterior power is the vacuum. -/
theorem nsmul_charge_eq_zero (h1 : 𝟙 (𝟙_ C) ≠ 0) {A : Type*} [AddCommGroup A] (Q : Charge C A)
    {c : R} {Y : C} {k : ℕ} (h : HasTrivialDet c Y k) {q : A} (hq : Q.carries q Y) : k • q = 0 := by
  obtain ⟨E, ⟨i⟩⟩ := h.det
  refine Q.eq_zero (Charge.copies Q hq k) (E.π ≫ i.hom) fun h0 => h1 ?_
  have hi : i.hom = 0 := E.uniq _ _ (by rw [h0, Limits.comp_zero])
  rw [← i.inv_hom_id, hi, Limits.comp_zero]

section Axioms

variable {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V'] [ExactPairing W W']
  {x y : ℤ} {nGen : ℕ} {generations : Fin nGen → Position → C}

omit [MonoidalPreadditive C] in
/-- **The right-handed neutrino of every generation is the vacuum.** -/
theorem Axioms.neutrino_iso_unit (h : Axioms a b L L' V V' W W' x y nGen generations) (g : Fin nGen) :
    Nonempty (generations g (0, 0) ≅ 𝟙_ C) :=
  (h.matter_generations g).neutrino_iso_unit

omit [MonoidalPreadditive C] in
/-- **The Majorana pair is allowed**, for every two generations: every grading is zero on each of the
two states, and a nonzero morphism, even an isomorphism, leads from the pair to the vacuum. -/
theorem Axioms.majorana_allowed (h : Axioms a b L L' V V' W W' x y nGen generations)
    (h1 : 𝟙 (𝟙_ C) ≠ 0) (g g' : Fin nGen) :
    (∀ {A : Type*} [AddCommGroup A] (Q : Charge C A) {c : A},
      (Q.carries c (generations g (0, 0)) → c = 0) ∧
      (Q.carries c (generations g (0, 0) ⊗ generations g' (0, 0)) → c = 0)) ∧
    ∃ e : generations g (0, 0) ⊗ generations g' (0, 0) ≅ 𝟙_ C, e.hom ≠ 0 := by
  have nz : ∀ {X : C} (i : X ≅ 𝟙_ C), i.hom ≠ 0 := fun i h0 => h1 (by
    rw [← i.inv_hom_id, h0, Limits.comp_zero])
  obtain ⟨i⟩ := h.neutrino_iso_unit g
  obtain ⟨j⟩ := h.neutrino_iso_unit g'
  let e : generations g (0, 0) ⊗ generations g' (0, 0) ≅ 𝟙_ C := (i ⊗ᵢ j) ≪≫ λ_ _
  exact ⟨fun Q _ => ⟨fun hc => Q.eq_zero hc i.hom (nz i), fun hc => Q.eq_zero hc e.hom (nz e)⟩,
    e, nz e⟩

omit [MonoidalPreadditive C] in
/-- **Every grading is zero on the determinant of the charged strands.** `v`, `w`, `l` are its values on
`V`, `W`, `L`, so the charged strands `W ⊗ L^x` and `V ⊗ L^y` have `w + x l` and `v + y l`. -/
theorem Axioms.determinant_neutral (h : Axioms a b L L' V V' W W' x y nGen generations)
    (h1 : 𝟙 (𝟙_ C) ≠ 0) {A : Type*} [AddCommGroup A] (Q : Charge C A) {v w : A}
    (hV : Q.carries v V) (hW : Q.carries w W) (l : A) :
    3 • (w + x • l) + 2 • (v + y • l) = 0 := by
  have e2 := nsmul_charge_eq_zero h1 Q h.strands.two hV
  have e3 := nsmul_charge_eq_zero h1 Q h.strands.three hW
  have hn := (antiparticles_iff x y).1 h.antimatter
  have : 3 • (w + x • l) + 2 • (v + y • l) = 3 • w + 2 • v + (3 * x + 2 * y) • l := by module
  rw [this, e2, e3, hn]; simp

omit [MonoidalPreadditive C] in
/-- **`B - L` is not a grading.** Three times `B - L` is `3` plus `-2` for each strand of `W` and `0` for
each strand of `V`. No grading has the value `3` on the state with no strands, and none has the values
`-2` and `0` on the charged strands. -/
theorem Axioms.bMinusL_not_grading (h : Axioms a b L L' V V' W W' x y nGen generations)
    (h1 : 𝟙 (𝟙_ C) ≠ 0) (Q : Charge C ℤ) :
    (∀ g : Fin nGen, ¬ Q.carries 3 (generations g (0, 0))) ∧
    ∀ v w l : ℤ, Q.carries v V → Q.carries w W → ¬ (w + x • l = -2 ∧ v + y • l = 0) := by
  refine ⟨fun g hg => ?_, fun v w l hV hW ⟨e, e'⟩ => ?_⟩
  · exact absurd (((h.majorana_allowed h1 g g).1 Q).1 hg) (by decide)
  · have := h.determinant_neutral h1 Q hV hW l
    rw [e, e'] at this
    exact absurd this (by decide)

end Axioms

end QOU.StandardModel
