import QOU.StandardModel.LabelledStrandVolume
import QOU.StandardModel.MajoranaFromAxioms

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

/-!
# The neutrino from the axioms of the Standard Model

Bean `qou-8are`. The statements are read off `Axioms` (`def:standard-model`).

* `no_hidden_label`: **S0** excludes a label that the strands do not carry. `NeutralChargeExtension`
  keeps the axioms of a flavoured universe and adds a label. There the unit with label `m ≠ 0` has a
  dual and is not built from the strands. A universal frame also sees that label.
* `Axioms.neutrino`, for every two generations:
  1. the state at `(0, 0)` is its own antiparticle and has no framing;
  2. the terms of a pair of these states are the elements of the ring, each once, `0` included;
  3. the state at `(3, 1)` is `V` with `-y` units of `L`. With the Higgs doublet, `V` with `y` units,
     it has an epimorphism to `𝟙`, and the square of that morphism is not zero;
  4. in a grading by the integers with `L` not in degree `0`, the state at `(3, 1)` has no pair, and
     the Higgs doublet has no state;
  5. if the ring has only the idempotents `0` and `1`, every projection of the state at `(3, 1)` is
     `0` or `𝟙`.

That the state at `(0, 0)` is `𝟙`, and that every grading is zero on its pair, is
`Axioms.neutrino_iso_unit` and `Axioms.majorana_allowed` of `MajoranaFromAxioms`.

A nonzero morphism says that a term is allowed. Nothing here says that its coefficient is nonzero or
how large it is. No measured value enters.
-/

namespace QOU.NeutrinoFromStrands

open CategoryTheory MonoidalCategory QOU.NeutralCharge MathlibExt.ForceOfAStrand
open MathlibExt.StrandsSplit QOU.StandardModel QOU.StandardModel.StrandGrid
open QOU.StandardModel.MajoranaPairDeterminant (Charge)

universe u v w

/-! ## S0 and the hidden label -/

section Label

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C] [MonoidalPreadditive C]
  {M : Type} [AddCommGroup M]

/-- What strands with label `0` build has label `0`, or is a zero object. -/
theorem label_eq_zero_of_generated [MonoidalPreadditive (Graded C M)] {S : Graded C M → Prop}
    (hS : ∀ A, S A → A.deg = 0)
    {X : Graded C M} (h : Generated S X) : X.deg = 0 ∨ 𝟙 X = 0 := by
  induction h with
  | vacuum => exact .inl rfl
  | gen h => exact .inl (hS _ h)
  | @tensor A B _ _ a b =>
    rcases a with a | a
    · rcases b with b | b
      · left; rw [tensor_deg, a, b, add_zero]
      · right; rw [← MonoidalCategory.whiskerLeft_id, b, MonoidalPreadditive.whiskerLeft_zero]
    · right; rw [← MonoidalCategory.id_whiskerRight, a, MonoidalPreadditive.zero_whiskerRight]
  | @summand A B X _ _ i p j r e a b =>
    by_cases hX : X.deg = 0
    · exact .inl hX
    · right
      have key : ∀ {A : Graded C M}, (A.deg = 0 ∨ 𝟙 A = 0) → ∀ i : X ⟶ A, i = 0 := by
        rintro A (h | h) i
        · exact hom_ext' (i.2 (by rw [h]; exact hX))
        · rw [← Category.comp_id i, h, Limits.comp_zero]
      rw [← e, key a i, key b j]; simp

/-- **S0 excludes the hidden label.** The unit with a label `m ≠ 0` has a dual, and strands with label
`0` do not build it. -/
theorem labelled_unit_not_generated [MonoidalPreadditive (Graded C M)] (h1 : 𝟙 (𝟙_ C) ≠ 0) {m : M}
    (hm : m ≠ 0) {S : Graded C M → Prop} (hS : ∀ A, S A → A.deg = 0) :
    Nonempty (ExactPairing (line C m) (line C (-m))) ∧ ¬ Generated S (line C m) := by
  refine ⟨⟨?_⟩, fun h => ?_⟩
  · letI : ExactPairing (line C m).obj (line C (-m)).obj :=
      inferInstanceAs (ExactPairing (𝟙_ C) (𝟙_ C))
    exact exactPairing (X := line C m) (Y := line C (-m)) (add_neg_cancel m)
  · rcases label_eq_zero_of_generated hS h with h | h
    · exact hm h
    · exact h1 (congrArg Subtype.val h)

/-- **A universal frame sees the label.** Suppose a frame `δ` looks at the unit with label `m` as it
looks at the unit with label `0`. If every natural family `X ⟶ X` passes through the frame, as it does
for a universal one, then `m = 0`. So the aether of `NeutralCharge.extend`, which does not see the
label, is only a chosen frame. -/
theorem frame_sees_label [DecidableEq M] (h1 : 𝟙 (𝟙_ C) ≠ 0) (A : Graded C M) (δ : ∀ X : Graded C M, X ⟶ A ⊗ X)
    (m : M) (hm : (δ (line C m)).1 = (δ (line C 0)).1)
    (hu : ∀ φ : ∀ X : Graded C M, 𝟙_ (Graded C M) ⊗ X ⟶ 𝟙_ (Graded C M) ⊗ X,
      (∀ (X Y : Graded C M) (f : X ⟶ Y), φ X ≫ 𝟙_ _ ◁ f = 𝟙_ _ ◁ f ≫ φ Y) →
      ∃ g : 𝟙_ (Graded C M) ⊗ A ⟶ 𝟙_ (Graded C M),
        ∀ X, φ X = 𝟙_ _ ◁ δ X ≫ (α_ _ _ _).inv ≫ g ▷ X) : m = 0 := by
  by_contra h0
  obtain ⟨g, hg⟩ := hu (fun X => if X.deg = 0 then 𝟙 _ else 0) (by
    intro X Y f
    by_cases h : X.deg = Y.deg
    · by_cases hX : X.deg = 0
      · have hY : Y.deg = 0 := h ▸ hX
        simp [hX, hY]
      · have hY : Y.deg ≠ 0 := fun e => hX (h.trans e)
        simp [hX, hY]
    · have hf : f = 0 := hom_ext' (f.2 h)
      have : (𝟙_ (Graded C M)) ◁ f = 0 := hom_ext' (by
        rw [whiskerLeft_val, hf]; exact MonoidalPreadditive.whiskerLeft_zero)
      rw [this, Limits.comp_zero, Limits.zero_comp])
  have e₁ := congrArg Subtype.val (hg (line C m))
  have e₀ := congrArg Subtype.val (hg (line C 0))
  have hd : (line C m).deg ≠ 0 := h0
  have hz : (line C (0 : M)).deg = 0 := rfl
  simp only [hd, hz, ite_true, ite_false, zero_val, id_val, comp_val, whiskerLeft_val,
    whiskerRight_val, assoc_inv_val] at e₁ e₀
  rw [hm] at e₁
  have e : (0 : 𝟙_ C ⊗ 𝟙_ C ⟶ 𝟙_ C ⊗ 𝟙_ C) = 𝟙 _ := e₁.trans e₀.symm
  apply h1
  rw [← (λ_ (𝟙_ C)).inv_hom_id, ← Category.id_comp (λ_ (𝟙_ C)).hom, ← e]
  simp

end Label

section Main

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C] [MonoidalPreadditive C]

/-- **No hidden label**, the statements together: the unit with a label that no strand carries has a
dual, is not built from the strands, and no universal frame looks at it as it looks at `𝟙`. -/
theorem no_hidden_label {M : Type} [AddCommGroup M] [DecidableEq M] [MonoidalPreadditive (Graded C M)]
    (h1 : 𝟙 (𝟙_ C) ≠ 0) {m : M} (hm : m ≠ 0) :
    Nonempty (ExactPairing (line C m) (line C (-m))) ∧
    (∀ S : Graded C M → Prop, (∀ A, S A → A.deg = 0) → ¬ Generated S (line C m)) ∧
    ∀ (A : Graded C M) (δ : ∀ X : Graded C M, X ⟶ A ⊗ X),
      (∀ φ : ∀ X : Graded C M, 𝟙_ (Graded C M) ⊗ X ⟶ 𝟙_ (Graded C M) ⊗ X,
        (∀ (X Y : Graded C M) (f : X ⟶ Y), φ X ≫ 𝟙_ _ ◁ f = 𝟙_ _ ◁ f ≫ φ Y) →
        ∃ g : 𝟙_ (Graded C M) ⊗ A ⟶ 𝟙_ (Graded C M),
          ∀ X, φ X = 𝟙_ _ ◁ δ X ≫ (α_ _ _ _).inv ≫ g ▷ X) →
      (δ (line C m)).1 ≠ (δ (line C 0)).1 :=
  ⟨(labelled_unit_not_generated h1 hm (S := fun _ => False) (fun _ h => h.elim)).1,
    fun _ hS => (labelled_unit_not_generated h1 hm hS).2,
    fun A δ hu h => hm (frame_sees_label h1 A δ m h hu)⟩

end Main

/-! ## One strand with a charge -/

section Doublet

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]

/-- A strand with a volume form `V ⊗ V ⟶ 𝟙` has degree `0` in every grading by the integers. So `V ⊗ P`
has the degree of `P`. -/
theorem charge_of_doublet (Q : Charge C ℤ) {V P : C} {v n : ℤ} (hV : Q.carries v V)
    (hP : Q.carries n P) (f : V ⊗ V ⟶ 𝟙_ C) (hf : f ≠ 0) : Q.carries n (V ⊗ P) := by
  have hv : v + v = 0 := Q.eq_zero (Q.tensor hV hV) f hf
  have : v = 0 := by omega
  simpa [this] using Q.tensor hV hP

variable [BraidedCategory C] {V P P' : C}

/-- The pairing of `V ⊗ P` with `V ⊗ P'`, when `P` and `P'` cancel. -/
def doubletHiggs (vol : V ⊗ V ⟶ 𝟙_ C) (e : P ⊗ P' ≅ 𝟙_ C) : (V ⊗ P) ⊗ (V ⊗ P') ⟶ 𝟙_ C :=
  (middle V P V P').hom ≫ (V ⊗ V) ◁ e.hom ≫ (ρ_ _).hom ≫ vol

omit [Preadditive C] in
/-- **The doublet and the Higgs doublet pair to the empty strand.** -/
theorem doublet_higgs_epi (vol : V ⊗ V ⟶ 𝟙_ C) [Epi vol] (e : P ⊗ P' ≅ 𝟙_ C) :
    Epi (doubletHiggs vol e) := by
  unfold doubletHiggs
  infer_instance

/-- **Weinberg's operator is allowed**: the square of that pairing is not zero. -/
theorem weinberg_ne_zero (h1 : 𝟙 (𝟙_ C) ≠ 0) (vol : V ⊗ V ⟶ 𝟙_ C) [Epi vol]
    [Epi (V ◁ vol)] [Epi (V ◁ V ◁ vol)] (e : P ⊗ P' ≅ 𝟙_ C) :
    (doubletHiggs vol e ⊗ₘ doubletHiggs vol e) ≫ (λ_ (𝟙_ C)).hom ≠ 0 := by
  let m : (V ⊗ P) ⊗ (V ⊗ P') ≅ V ⊗ V := middle V P V P' ≪≫ whiskerLeftIso _ e ≪≫ ρ_ _
  have hm : doubletHiggs vol e = m.hom ≫ vol := by simp [doubletHiggs, m]
  have : Epi ((V ⊗ V) ◁ vol) := by
    rw [MonoidalCategory.tensor_whiskerLeft]; infer_instance
  have s : (doubletHiggs vol e ⊗ₘ doubletHiggs vol e) ≫ (λ_ (𝟙_ C)).hom =
      (m ⊗ᵢ m).hom ≫ (V ⊗ V) ◁ vol ≫ (ρ_ _).hom ≫ vol := by
    have t : (vol ⊗ₘ vol) ≫ (λ_ (𝟙_ C)).hom = (V ⊗ V) ◁ vol ≫ (ρ_ _).hom ≫ vol := by
      rw [MonoidalCategory.tensorHom_def', Category.assoc, unitors_equal, rightUnitor_naturality]
    rw [hm, ← tensorHom_comp_tensorHom, Category.assoc, t]
    rfl
  have : Epi ((doubletHiggs vol e ⊗ₘ doubletHiggs vol e) ≫ (λ_ (𝟙_ C)).hom) := by
    rw [s]; infer_instance
  intro h0
  exact h1 ((cancel_epi ((doubletHiggs vol e ⊗ₘ doubletHiggs vol e) ≫ (λ_ (𝟙_ C)).hom)).1
    (by rw [h0]; simp))

end Doublet

/-! ## The two halves of the doublet -/

section Halves

variable {C : Type u} [Category.{v} C] [Preadditive C] {R : Type w} [CommRing R] [Linear R C]

/-- **The halves are not told apart.** If a strand has only scalar endomorphisms, `R` has only the
idempotents `0` and `1`, and `R` acts faithfully, every projection of the strand is `0` or `𝟙`. -/
theorem idempotent_trivial {X : C} (hX : ∀ f : X ⟶ X, ∃ r : R, f = r • 𝟙 X)
    (hR : ∀ r : R, r * r = r → r = 0 ∨ r = 1) (hf : ∀ r : R, r • 𝟙 X = 0 → r = 0)
    (p : X ⟶ X) (hp : p ≫ p = p) : p = 0 ∨ p = 𝟙 X := by
  obtain ⟨r, rfl⟩ := hX p
  have : r * r = r := by
    apply sub_eq_zero.1 (hf _ _)
    rw [sub_smul, sub_eq_zero, mul_smul]
    simpa using hp
  rcases hR r this with rfl | rfl
  · left; simp
  · right; simp

variable [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]

/-- A product of two strands with scalar endomorphisms has scalar endomorphisms when processes split,
as they do for independent strands. So `V ⊗ Lⁿ` has them. -/
theorem scalar_end_tensor {X Y : C} (hX : ∀ f : X ⟶ X, ∃ r : R, f = r • 𝟙 X)
    (hY : ∀ f : Y ⟶ Y, ∃ r : R, f = r • 𝟙 Y)
    (h : Function.Surjective (sideBySide R X X Y Y)) (f : X ⊗ Y ⟶ X ⊗ Y) :
    ∃ r : R, f = r • 𝟙 (X ⊗ Y) := by
  obtain ⟨t, rfl⟩ := h f
  induction t with
  | add a b ha hb =>
    obtain ⟨r, hr⟩ := ha; obtain ⟨s, hs⟩ := hb
    exact ⟨r + s, by rw [map_add, hr, hs, add_smul]⟩
  | tmul f g =>
    obtain ⟨r, rfl⟩ := hX f; obtain ⟨s, rfl⟩ := hY g
    exact ⟨r * s, by simp [sideBySide_tmul, MonoidalCategory.tensorHom_def, smul_smul, mul_comm]⟩

/-- An object that another one cancels has only scalar endomorphisms, when `𝟙` has. -/
theorem onlyScalars_of_cancel {P P' : C} (e : P ⊗ P' ≅ 𝟙_ C) (e' : P' ⊗ P ≅ 𝟙_ C)
    (h : OnlyScalars R (𝟙_ C)) : OnlyScalars R P := by
  intro f
  obtain ⟨r, hr⟩ := h (e.inv ≫ f ▷ P' ≫ e.hom)
  refine ⟨r, sub_eq_zero.1 ?_⟩
  have h0 : (f - r • 𝟙 P) ▷ P' = 0 := by
    have : f ▷ P' = r • 𝟙 (P ⊗ P') := by
      rw [← cancel_epi e.inv, ← cancel_mono e.hom, Category.assoc, hr]; simp
    rw [sub_eq_add_neg, MonoidalPreadditive.add_whiskerRight, this, ← sub_eq_zero.2 (rfl : r • 𝟙 (P ⊗ P') = _)]
    rw [← neg_smul, MonoidalLinear.smul_whiskerRight, id_whiskerRight, neg_smul, sub_eq_add_neg]
  have h2 : (f - r • 𝟙 P) ▷ (P' ⊗ P) = 0 := by
    rw [whiskerRight_tensor, h0, MonoidalPreadditive.zero_whiskerRight]; simp
  have h3 : (f - r • 𝟙 P) ▷ 𝟙_ C = 0 := by
    rw [← cancel_epi (P ◁ e'.hom), whisker_exchange, h2]; simp
  rw [whiskerRight_id] at h3
  rw [← cancel_epi (ρ_ P).hom, ← cancel_mono (ρ_ P).inv]
  simpa using h3

end Halves

/-! ## The states of the axioms -/

section FromAxioms

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- Level one is the strand. -/
theorem exteriorPower_one_iso {c : R} {Y : C} (E : ExteriorPower c Y 1) : Nonempty (E.obj ≅ Y) := by
  have ha : Antisymm c (𝟙 (copies Y 1)) := by
    intro g hg
    cases hg with
    | later h => exact nomatch h
  exact ⟨({ hom := E.desc (𝟙 _) ha
            inv := E.π
            hom_inv_id := E.uniq _ _ (by
              rw [← Category.assoc, E.fac]
              exact (Category.id_comp _).trans (Category.comp_id _).symm)
            inv_hom_id := E.fac _ ha } : E.obj ≅ Y ⊗ 𝟙_ C) ≪≫ ρ_ Y⟩

omit [Preadditive C] [MonoidalPreadditive C] in
/-- Opposite powers of a line cancel. -/
theorem linePower_cancel {L L' : C} [ExactPairing L L'] (h : IsLine L) (z : ℤ) :
    Nonempty (linePower L L' (-z) ⊗ linePower L L' z ≅ 𝟙_ C) := by
  obtain ⟨e⟩ := line_tensor_dual (L' := L') h
  have key : ∀ n : ℕ, Nonempty (linePower L L' (n : ℤ) ⊗ linePower L L' (-(n : ℤ)) ≅ 𝟙_ C)
    | 0 => ⟨λ_ _⟩
    | n + 1 => copies_tensor_dual e (n + 1)
  rcases Int.eq_nat_or_neg z with ⟨n, rfl | rfl⟩
  · obtain ⟨i⟩ := key n
    exact ⟨β_ _ _ ≪≫ i⟩
  · obtain ⟨i⟩ := key n
    exact ⟨whiskerRightIso (eqToIso (by rw [neg_neg])) _ ≪≫ i⟩

omit [BraidedCategory C] [MonoidalPreadditive C] in
/-- If `L` has degree `l` and its dual `-l`, then `L^z` has degree `z l`. -/
theorem linePower_carries (Q : Charge C ℤ) {L L' : C} {l : ℤ} (hL : Q.carries l L)
    (hL' : Q.carries (-l) L') : ∀ z : ℤ, Q.carries (z * l) (linePower L L' z)
  | Int.ofNat n => by
    have := Charge.copies Q hL n
    rw [nsmul_eq_mul] at this
    exact this
  | Int.negSucc n => by
    have := Charge.copies Q hL' (n + 1)
    rw [nsmul_eq_mul] at this
    have e : Int.negSucc n * l = ((n + 1 : ℕ) : ℤ) * -l := by rw [Int.negSucc_eq]; push_cast; ring
    rw [e]; exact this

variable {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V'] [ExactPairing W W']
  {x y : ℤ} {nGen : ℕ} {generations : Fin nGen → Position → C}

omit [MonoidalPreadditive C] in
/-- The charge of `V` is not zero, and the lepton doublet, the state at `(3, 1)` of every generation,
is `V` with the opposite charge. -/
theorem doublet_iso (h : Axioms a b L L' V V' W W' x y nGen generations) (g : Fin nGen) :
    y ≠ 0 ∧ Nonempty (generations g (3, 1) ≅ V ⊗ linePower L L' (-y)) := by
  have hn := (antiparticles_iff x y).1 h.antimatter
  have hc := h.charged
  refine ⟨by omega, ?_⟩
  obtain ⟨EW, _, EV, _, -, -, ⟨i⟩⟩ := h.matter_generations g (3, 1)
  obtain ⟨F, ⟨j⟩⟩ := h.strands.three.det
  obtain ⟨jW⟩ := exteriorPower_iso EW F
  obtain ⟨jV⟩ := exteriorPower_one_iso EV
  have hq : charge x y ((3, 1) : Position) = -y := by
    have : charge x y ((3, 1) : Position) = 3 * x + y := by simp [charge]
    omega
  exact ⟨i ≪≫ (((jW ≪≫ j) ⊗ᵢ jV) ≪≫ λ_ _ ⊗ᵢ eqToIso (by rw [hq]))⟩

/-- The volume form of `V`, as a morphism of two strands. It stays an epimorphism beside more strands. -/
theorem volume_two (h : SplitStrands a b L L' V V' W W') :
    ∃ vol : V ⊗ V ⟶ 𝟙_ C, Epi vol ∧ Epi (V ◁ vol) ∧ Epi (V ◁ V ◁ vol) := by
  obtain ⟨E, ⟨i⟩⟩ := h.two.det
  have : Epi E.π := ⟨fun g h e => E.uniq g h e⟩
  have e2 : Epi (V ◁ (E.π ≫ i.hom)) := volume_epi (D := V') E i
  let _ : ExactPairing V' V := BraidedCategory.exactPairing_swap V V'
  have := Functor.preservesEpimorphisms_of_adjunction (tensorLeftAdjunction V' V)
  have e3 : Epi (V ◁ V ◁ (E.π ≫ i.hom)) :=
    inferInstanceAs (Epi ((tensorLeft V).map (V ◁ (E.π ≫ i.hom))))
  refine ⟨V ◁ (ρ_ V).inv ≫ E.π ≫ i.hom, inferInstance, ?_, ?_⟩
  · rw [MonoidalCategory.whiskerLeft_comp]; infer_instance
  · rw [MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_comp]; infer_instance

/-- **The neutrino from the axioms of the Standard Model**, the statements together. -/
theorem _root_.QOU.StandardModel.Axioms.neutrino [MathlibExt.BalancedCategory C]
    (h : Axioms a b L L' V V' W W' x y nGen generations) (h1 : 𝟙 (𝟙_ C) ≠ 0)
    (hR : Function.Bijective fun r : R => r • 𝟙 (𝟙_ C)) (g g' : Fin nGen) :
    -- 1. the right-handed neutrino is its own antiparticle and has no framing
    (Nonempty (generations g (0, 0) ≅ 𝟙_ C) ∧
      Nonempty (ExactPairing (generations g (0, 0)) (generations g (0, 0))) ∧
      (∀ D : C, ExactPairing (generations g (0, 0)) D → Nonempty (D ≅ generations g (0, 0))) ∧
      MathlibExt.BalancedCategory.twist (generations g (0, 0)) = 𝟙 _) ∧
    -- 2. a pair of them has one term for each scalar
    (∃ e : R → (generations g (0, 0) ⊗ generations g' (0, 0) ⟶ 𝟙_ C),
      Function.Bijective e ∧ e 0 = 0) ∧
    -- 3. the lepton doublet and the Higgs doublet
    (y ≠ 0 ∧ Nonempty (generations g (3, 1) ≅ V ⊗ linePower L L' (-y)) ∧
      ∃ p : generations g (3, 1) ⊗ (V ⊗ linePower L L' y) ⟶ 𝟙_ C,
        Epi p ∧ (p ⊗ₘ p) ≫ (λ_ (𝟙_ C)).hom ≠ 0) ∧
    -- 4. with an integer count of `L`, the doublet has no pair and there is no Higgs value
    (∀ (Q : Charge C ℤ) (v l : ℤ), Q.carries v V → Q.carries l L → Q.carries (-l) L' → l ≠ 0 →
      (∀ p : generations g (3, 1) ⊗ generations g' (3, 1) ⟶ 𝟙_ C, p = 0) ∧
      ∀ p : 𝟙_ C ⟶ V ⊗ linePower L L' y, p = 0) ∧
    -- 5. the two halves of the doublet
    ((∀ r : R, r * r = r → r = 0 ∨ r = 1) →
      ∀ p : generations g (3, 1) ⟶ generations g (3, 1), p ≫ p = p → p = 0 ∨ p = 𝟙 _) := by
  obtain ⟨i⟩ := h.neutrino_iso_unit g
  obtain ⟨i'⟩ := h.neutrino_iso_unit g'
  obtain ⟨hy, ⟨d⟩⟩ := doublet_iso h g
  obtain ⟨-, ⟨d'⟩⟩ := doublet_iso h g'
  obtain ⟨vol, ev, ev1, ev2⟩ := volume_two h.strands
  obtain ⟨e⟩ := linePower_cancel (L' := L') h.strands.line y
  have hvol : vol ≠ 0 := fun h0 => h1 ((cancel_epi vol).1 (by rw [h0]; simp))
  have self : ExactPairing (generations g (0, 0)) (generations g (0, 0)) := exactPairingCongr i i
  let H : C := V ⊗ linePower L L' y
  let p : generations g (3, 1) ⊗ H ⟶ 𝟙_ C := d.hom ▷ H ≫ doubletHiggs vol e
  have ep : Epi p := by
    have := doublet_higgs_epi vol e
    exact inferInstanceAs (Epi (d.hom ▷ H ≫ doubletHiggs vol e))
  refine ⟨⟨⟨i⟩, ⟨self⟩, fun D q => ⟨rightDualIso q self⟩, ?_⟩, ?_, ⟨hy, ⟨d⟩, p, ep, ?_⟩, ?_, ?_⟩
  · have n := MathlibExt.BalancedCategory.twist_naturality i.hom
    rw [MathlibExt.BalancedCategory.twist_unit, Category.comp_id] at n
    rw [← cancel_mono i.hom, Category.id_comp]
    exact n
  · let E : (generations g (0, 0) ⊗ generations g' (0, 0) ⟶ 𝟙_ C) ≃ (𝟙_ C ⟶ 𝟙_ C) :=
      ((i ⊗ᵢ i') ≪≫ λ_ _).homCongr (Iso.refl _)
    exact ⟨fun r => E.symm (r • 𝟙 (𝟙_ C)), E.symm.bijective.comp hR, by simp [E]⟩
  · intro h0
    apply weinberg_ne_zero h1 vol e
    have hp : doubletHiggs vol e = d.inv ▷ H ≫ p := by simp [p]
    rw [hp, ← tensorHom_comp_tensorHom, Category.assoc, h0, Limits.comp_zero]
  · intro Q v l hV hL hL' hl
    have hP := linePower_carries Q hL hL'
    have cD := charge_of_doublet Q hV (hP (-y)) vol hvol
    have cH := charge_of_doublet Q hV (hP y) vol hvol
    refine ⟨fun p => ?_, fun p => ?_⟩
    · have : (d.inv ⊗ₘ d'.inv) ≫ p = 0 := by
        by_contra hp
        have h2 := Q.eq_zero (Q.tensor cD cD) _ hp
        have : y * l = 0 := by linarith
        exact mul_ne_zero hy hl this
      rw [← cancel_epi (d.inv ⊗ₘ d'.inv), this, Limits.comp_zero]
    · by_contra hp
      exact mul_ne_zero hy hl (Q.hom p Q.unit cH hp).symm
  · intro hi p' hp'
    have sP : OnlyScalars R (linePower L L' (-y)) := by
      obtain ⟨e'⟩ := linePower_cancel (L' := L') h.strands.line (-y)
      exact onlyScalars_of_cancel (P' := linePower L L' y) e
        (whiskerRightIso (eqToIso (by rw [neg_neg])) _ ≪≫ e')
        fun f => let ⟨r, hr⟩ := hR.2 f; ⟨r, hr.symm⟩
    have hs := ((separated_iff_split R h.strands.closed.1 h.strands.closed.2.1).1
      h.strands.split_line_two (inSector_iff.1 (linePower_inSector L L' (-y)))
      (inSector_iff.1 (linePower_inSector L L' (-y))) (.gen (.inl rfl)) (.gen (.inl rfl))).2
    let s : generations g (3, 1) ≅ linePower L L' (-y) ⊗ V := d ≪≫ β_ _ _
    have sD : OnlyScalars R (generations g (3, 1)) := fun f => by
      obtain ⟨r, hr⟩ := scalar_end_tensor sP h.strands.elementary.2.1.1 hs (s.inv ≫ f ≫ s.hom)
      refine ⟨r, ?_⟩
      rw [← cancel_epi s.inv, ← cancel_mono s.hom, Category.assoc, hr]; simp
    refine idempotent_trivial sD hi (fun r hr => hR.1 ?_) p' hp'
    have : r • p = 0 := by
      have : r • p = (r • 𝟙 (generations g (3, 1))) ▷ H ≫ p := by
        rw [MonoidalLinear.smul_whiskerRight]; simp
      rw [this, hr, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp]
    have h2 : p ≫ (r • 𝟙 (𝟙_ C)) = 0 := by rw [Linear.comp_smul, Category.comp_id, this]
    simpa using (cancel_epi p).1 (h2.trans Limits.comp_zero.symm)

end FromAxioms

end QOU.NeutrinoFromStrands
