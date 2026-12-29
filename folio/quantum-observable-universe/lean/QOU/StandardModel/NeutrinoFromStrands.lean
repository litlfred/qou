import QOU.StandardModel.LabelledStrandVolume
import MathlibExt.StrandsSplit

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

/-!
# The neutrino from three strands

Bean `qou-8are`. The Standard Model axioms: S0, every object with a dual is built from the strands
`L`, `V`, `W`; S1, the matter states are `Λⁱ W ⊗ Λʲ V ⊗ L^(ix + jy)` with `i + j` even.

## Results

1. **S0 excludes a label that the strands do not carry** (`label_eq_zero_of_generated`,
   `labelled_unit_not_generated`). `NeutralChargeExtension` keeps the axioms of a flavoured universe
   and adds a label. There the unit with label `m ≠ 0` has a dual and is not built from the strands.
   The universal frame also sees that label (`frame_sees_label`).
2. **The state with no strands is its own antiparticle** (`nuR_self_dual`): by S1 it is `𝟙`. Its pair
   is `𝟙`, so it has a nonzero morphism to `𝟙` (`nuR_pair`), and every grading is zero on it
   (`nuR_charge`). This uses S1 only.
3. **The joint volume form** (`joint_neutral`): if `V` and `W` have volume forms and `3x + 2y = 0`,
   the strands with the charges they carry have a neutral determinant, for every grading.
4. **The lepton doublet is not its own antiparticle** (`doublet_pair_eq_zero`). With the Higgs
   doublet it has a nonzero morphism to `𝟙` (`doublet_higgs_epi`), and so has the square of that
   pair, the operator of Weinberg (`weinberg_ne_zero`).
5. **The two halves of the doublet are not told apart before a Higgs value is chosen**
   (`idempotent_trivial`, `scalar_end_tensor`), and no such value exists in the category
   (`no_higgs_value`).
6. **Every size is allowed** (`nuR_coefficient`, `light_mass_free`): the possible coefficients of the
   neutrino pair are all elements of the ring, `0` included.
7. **Framing does not show on the state with no strands** (`nuR_twist`).

A nonzero morphism says that a term is allowed. Nothing here says that its coefficient is nonzero or
how large it is. No measured value enters.
-/

namespace QOU.NeutrinoFromStrands

open CategoryTheory MonoidalCategory QOU.NeutralCharge MathlibExt.ForceOfAStrand
open MathlibExt.StrandsSplit
open QOU.StandardModel.MajoranaPairDeterminant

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
theorem frame_sees_label (h1 : 𝟙 (𝟙_ C) ≠ 0) (A : Graded C M) (δ : ∀ X : Graded C M, X ⟶ A ⊗ X)
    (m : M) (hm : (δ (line C m)).1 = (δ (line C 0)).1)
    (hu : ∀ φ : ∀ X : Graded C M, 𝟙_ (Graded C M) ⊗ X ⟶ 𝟙_ (Graded C M) ⊗ X,
      (∀ (X Y : Graded C M) (f : X ⟶ Y), φ X ≫ 𝟙_ _ ◁ f = 𝟙_ _ ◁ f ≫ φ Y) →
      ∃ g : 𝟙_ (Graded C M) ⊗ A ⟶ 𝟙_ (Graded C M),
        ∀ X, φ X = 𝟙_ _ ◁ δ X ≫ (α_ _ _ _).inv ≫ g ▷ X) : m = 0 := by
  classical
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

/-! ## S1: the states -/

section States

variable (C : Type u) [Category.{v} C] [MonoidalCategory C]

/-- Two ladders with trivial ends and the powers of a line, with the charges `x` and `y` of S1. -/
structure Ladders where
  lamW : ℕ → C
  lamV : ℕ → C
  pow : ℤ → C
  w0 : lamW 0 ≅ 𝟙_ C
  w3 : lamW 3 ≅ 𝟙_ C
  v0 : lamV 0 ≅ 𝟙_ C
  v2 : lamV 2 ≅ 𝟙_ C
  pow0 : pow 0 ≅ 𝟙_ C
  powAdd : ∀ a b, pow a ⊗ pow b ≅ pow (a + b)
  x : ℤ
  y : ℤ

variable {C} (G : Ladders C)

/-- The state at levels `(i, j)`. -/
def Ladders.state (i j : ℕ) : C := G.lamW i ⊗ (G.lamV j ⊗ G.pow (i * G.x + j * G.y))

/-- The right-handed neutrino, written left-handed: no strands. -/
abbrev Ladders.nuR : C := G.state 0 0

/-- **The state with no strands is the empty strand.** -/
def nuRIso : G.nuR ≅ 𝟙_ C :=
  (G.w0 ⊗ᵢ (G.v0 ⊗ᵢ (eqToIso (by simp) ≪≫ G.pow0))) ≪≫ whiskerLeftIso _ (λ_ _) ≪≫ λ_ _

/-- The full state is the empty strand too when three `W` and two `V` are neutral together. -/
def fullIso (h : 3 * G.x + 2 * G.y = 0) : G.state 3 2 ≅ 𝟙_ C :=
  (G.w3 ⊗ᵢ (G.v2 ⊗ᵢ (eqToIso (by push_cast; rw [h]) ≪≫ G.pow0))) ≪≫ whiskerLeftIso _ (λ_ _) ≪≫ λ_ _

/-- **It is its own antiparticle**: it is dual to itself, and every dual of it is isomorphic to it. -/
theorem nuR_self_dual : Nonempty (ExactPairing G.nuR G.nuR) ∧
    ∀ D : C, ExactPairing G.nuR D → Nonempty (D ≅ G.nuR) := by
  have e : ExactPairing G.nuR G.nuR := exactPairingCongr (nuRIso G) (nuRIso G)
  exact ⟨⟨e⟩, fun D d => ⟨rightDualIso d e⟩⟩

/-- **The pair is neutral**: `ν ν` is `𝟙`, and the isomorphism is a nonzero morphism. -/
theorem nuR_pair [Limits.HasZeroMorphisms C] (h1 : 𝟙 (𝟙_ C) ≠ 0) :
    ∃ e : G.nuR ⊗ G.nuR ≅ 𝟙_ C, e.hom ≠ 0 := by
  refine ⟨(nuRIso G ⊗ᵢ nuRIso G) ≪≫ λ_ _, fun h => h1 ?_⟩
  rw [← Iso.inv_hom_id ((nuRIso G ⊗ᵢ nuRIso G) ≪≫ λ_ (𝟙_ C)), h, Limits.comp_zero]

/-- **Every grading is zero on it.** -/
theorem nuR_charge [Limits.HasZeroMorphisms C] (h1 : 𝟙 (𝟙_ C) ≠ 0) {A : Type*} [AddCommGroup A]
    (Q : Charge C A) {c : A} (hc : Q.carries c G.nuR) : c = 0 :=
  Q.eq_zero hc (nuRIso G).hom fun h => h1 (by
    rw [← (nuRIso G).inv_hom_id, h, Limits.comp_zero])

/-- **Framing does not show**: the full turn is the identity on the state with no strands. -/
theorem nuR_twist [BraidedCategory C] [MathlibExt.BalancedCategory C] :
    MathlibExt.BalancedCategory.twist G.nuR = 𝟙 G.nuR := by
  have n := MathlibExt.BalancedCategory.twist_naturality (nuRIso G).hom
  rw [MathlibExt.BalancedCategory.twist_unit, Category.comp_id] at n
  rw [← cancel_mono (nuRIso G).hom, Category.id_comp]
  exact n

end States

/-! ## Charges carried by the strands -/

/-- **The joint volume form holds for the strands with the charges they carry.** `v`, `w` and `l` are
the values of a grading on `V`, `W` and `L`. A strand of `V` carries `y` units of `L` and a strand of
`W` carries `x`. The two volume forms and `3x + 2y = 0` make five strands neutral. -/
theorem joint_neutral {C : Type u} [Category.{v} C] [Limits.HasZeroMorphisms C]
    [MonoidalCategory C] {A : Type*} [AddCommGroup A] (Q : Charge C A) {V W : C} {v w : A}
    (hV : Q.carries v V) (hW : Q.carries w W) (f : V ⊗ V ⟶ 𝟙_ C) (hf : f ≠ 0)
    (g : (W ⊗ W) ⊗ W ⟶ 𝟙_ C) (hg : g ≠ 0) (l : A) {x y : ℤ} (h : 3 * x + 2 * y = 0) :
    det (v + y • l) (w + x • l) = 0 := by
  have hv : v + v = 0 := Q.eq_zero (Q.tensor hV hV) f hf
  have hw : w + w + w = 0 := Q.eq_zero (Q.tensor (Q.tensor hW hW) hW) g hg
  have : det (v + y • l) (w + x • l) = (v + v) + (w + w + w) + (3 * x + 2 * y) • l := by
    rw [det]; module
  rw [this, hv, hw, h]; simp

section Doublet

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C] [MonoidalPreadditive C]
variable (V : C) (P : ℤ → C)

omit [MonoidalPreadditive C] in
/-- **The lepton doublet is not its own antiparticle.** `V` has a volume form and the charge `l` of `L`
is not zero in an integer grading. Then a doublet with `n ≠ 0` units of `L` has no pairing with
itself. At `(3, 1)` the number of units is `3x + y = -y`. -/
theorem doublet_pair_eq_zero (Q : Charge C ℤ) {v l n : ℤ} (hV : Q.carries v V)
    (hP : Q.carries (n * l) (P n)) (f : V ⊗ V ⟶ 𝟙_ C) (hf : f ≠ 0) (hl : l ≠ 0) (hn : n ≠ 0)
    (g : (V ⊗ P n) ⊗ (V ⊗ P n) ⟶ 𝟙_ C) : g = 0 := by
  by_contra hg
  have hv : v + v = 0 := Q.eq_zero (Q.tensor hV hV) f hf
  have h := Q.eq_zero (Q.tensor (Q.tensor hV hP) (Q.tensor hV hP)) g hg
  have : n * l = 0 := by omega
  exact (mul_ne_zero hn hl) this

omit [MonoidalPreadditive C] in
/-- **No Higgs value in the category**: a doublet with `n ≠ 0` units of `L` has no nonzero state
`𝟙 ⟶ V ⊗ Lⁿ`. -/
theorem no_higgs_value (Q : Charge C ℤ) {v l n : ℤ} (hV : Q.carries v V)
    (hP : Q.carries (n * l) (P n)) (f : V ⊗ V ⟶ 𝟙_ C) (hf : f ≠ 0) (hl : l ≠ 0) (hn : n ≠ 0)
    (g : 𝟙_ C ⟶ V ⊗ P n) : g = 0 := by
  by_contra hg
  have hv : v + v = 0 := Q.eq_zero (Q.tensor hV hV) f hf
  have h := Q.hom g Q.unit (Q.tensor hV hP) hg
  have : n * l = 0 := by omega
  exact (mul_ne_zero hn hl) this

variable [BraidedCategory C] {V P}

/-- The pairing of the lepton doublet with the Higgs doublet. The charges `-y` and `y` cancel. -/
def doubletHiggs (vol : V ⊗ V ⟶ 𝟙_ C) {n : ℤ} (e : P (-n) ⊗ P n ≅ 𝟙_ C) :
    (V ⊗ P (-n)) ⊗ (V ⊗ P n) ⟶ 𝟙_ C :=
  (middle V (P (-n)) V (P n)).hom ≫ (V ⊗ V) ◁ e.hom ≫ (ρ_ _).hom ≫ vol

omit [Preadditive C] [MonoidalPreadditive C] in
/-- **Lepton doublet and Higgs doublet pair to the empty strand.** -/
theorem doublet_higgs_epi (vol : V ⊗ V ⟶ 𝟙_ C) [Epi vol] {n : ℤ} (e : P (-n) ⊗ P n ≅ 𝟙_ C) :
    Epi (doubletHiggs vol e) := by
  unfold doubletHiggs
  infer_instance

omit [MonoidalPreadditive C] in
/-- **Weinberg's operator is allowed**: the square of that pairing is not zero. -/
theorem weinberg_ne_zero [RigidCategory C] (h1 : 𝟙 (𝟙_ C) ≠ 0) (vol : V ⊗ V ⟶ 𝟙_ C) [Epi vol]
    {n : ℤ} (e : P (-n) ⊗ P n ≅ 𝟙_ C) :
    (doubletHiggs vol e ⊗ₘ doubletHiggs vol e) ≫ (λ_ (𝟙_ C)).hom ≠ 0 := by
  have := doublet_higgs_epi vol e
  set g := doubletHiggs vol e
  let Y : C := (V ⊗ P (-n)) ⊗ (V ⊗ P n)
  have : (tensorRight Y).PreservesEpimorphisms :=
    Functor.preservesEpimorphisms_of_adjunction (tensorRightAdjunction Y Yᘁ)
  have : Epi (g ▷ Y) := inferInstanceAs (Epi ((tensorRight Y).map g))
  have s : (g ⊗ₘ g) ≫ (λ_ (𝟙_ C)).hom = g ▷ Y ≫ (λ_ Y).hom ≫ g := by
    rw [tensorHom_def, Category.assoc, leftUnitor_naturality]
  have : Epi ((g ⊗ₘ g) ≫ (λ_ (𝟙_ C)).hom) := by rw [s]; infer_instance
  intro h0
  exact h1 ((cancel_epi ((g ⊗ₘ g) ≫ (λ_ (𝟙_ C)).hom)).1 (by rw [h0]; simp))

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
    exact ⟨r * s, by simp [sideBySide_tmul, tensorHom_def, smul_smul, mul_comm]⟩

end Halves

/-! ## Which terms there are, and how large -/

section Size

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  (R : Type w) [CommRing R] [Linear R C] (G : Ladders C)

/-- **The terms of the neutrino pair are the scalars**: morphisms `ν ν ⟶ 𝟙` correspond to
endomorphisms of `𝟙`, linearly over `R`. -/
def nuRTerms : (G.nuR ⊗ G.nuR ⟶ 𝟙_ C) ≃ₗ[R] (𝟙_ C ⟶ 𝟙_ C) :=
  Linear.homCongr R ((nuRIso G ⊗ᵢ nuRIso G) ≪≫ λ_ _) (Iso.refl _)

/-- **Every coefficient occurs once**, when `R` is the ring of endomorphisms of `𝟙`. Among them is
`0`, which gives a Dirac neutrino, so the strands do not decide the size of the term. -/
theorem nuR_coefficient (h : Function.Bijective fun r : R => r • 𝟙 (𝟙_ C)) :
    Function.Bijective fun r : R => (nuRTerms R G).symm (r • 𝟙 (𝟙_ C)) :=
  (nuRTerms R G).symm.bijective.comp h

omit [Category.{v} C] [Preadditive C] [MonoidalCategory C] [Linear R C] in
/-- **The light mass is free too.** For every Dirac mass `mD` and every light mass `m`, both units,
one heavy mass `MR` satisfies the cleared seesaw relation `MR m = mD²`, and it is a unit. -/
theorem light_mass_free (mD m : Rˣ) : ∃! MR : Rˣ, MR * m = mD ^ 2 :=
  ⟨mD ^ 2 * m⁻¹, by simp, fun _ h => by rw [← h]; simp⟩

end Size

/-! ## The statements together -/

section Main

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C] [MonoidalPreadditive C]
  [BraidedCategory C] {R : Type w} [CommRing R] [Linear R C]

/-- The state at levels `(3, 1)` is one strand of `V` with `-y` units of `L`, when `3x + 2y = 0`. -/
def doubletIso (G : Ladders C) (h : 3 * G.x + 2 * G.y = 0) :
    G.state 3 1 ≅ G.lamV 1 ⊗ G.pow (-G.y) :=
  (G.w3 ⊗ᵢ (Iso.refl _ ⊗ᵢ eqToIso (by push_cast; congr 1; linarith))) ≪≫ λ_ _

omit [BraidedCategory C] in
/-- **No hidden label**, the statements together: the unit with a label that no strand carries has a
dual, is not built from the strands, and no universal frame looks at it as it looks at `𝟙`. -/
theorem no_hidden_label {M : Type} [AddCommGroup M] [MonoidalPreadditive (Graded C M)]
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

/-- **The neutrino from three strands**, the statements together. `G` holds the two ladders and the
powers of `L`, `vol` is the volume form of `V` and `vol3` that of `W`. -/
theorem neutrino [RigidCategory C] [MonoidalLinear R C] [MathlibExt.BalancedCategory C]
    (h1 : 𝟙 (𝟙_ C) ≠ 0) (hR : Function.Bijective fun r : R => r • 𝟙 (𝟙_ C)) (G : Ladders C)
    (hy : G.y ≠ 0) (h : 3 * G.x + 2 * G.y = 0) (vol : G.lamV 1 ⊗ G.lamV 1 ⟶ 𝟙_ C) [Epi vol]
    (vol3 : (G.lamW 1 ⊗ G.lamW 1) ⊗ G.lamW 1 ⟶ 𝟙_ C) (h3 : vol3 ≠ 0) :
    -- 1. the right-handed neutrino
    (Nonempty (G.nuR ≅ 𝟙_ C) ∧ Nonempty (ExactPairing G.nuR G.nuR) ∧
      (∀ D : C, ExactPairing G.nuR D → Nonempty (D ≅ G.nuR)) ∧
      MathlibExt.BalancedCategory.twist G.nuR = 𝟙 G.nuR) ∧
    -- 2. its pair has one term for each scalar
    (∃ e : R → (G.nuR ⊗ G.nuR ⟶ 𝟙_ C), Function.Bijective e ∧ e 0 = 0) ∧
    -- 3. the lepton doublet and the Higgs doublet
    (Nonempty (G.state 3 1 ≅ G.lamV 1 ⊗ G.pow (-G.y)) ∧
      ∃ g : (G.lamV 1 ⊗ G.pow (-G.y)) ⊗ (G.lamV 1 ⊗ G.pow G.y) ⟶ 𝟙_ C,
        Epi g ∧ (g ⊗ₘ g) ≫ (λ_ (𝟙_ C)).hom ≠ 0) ∧
    -- 4. with an integer count of `L`, the doublet has no pair and there is no Higgs value
    (∀ (Q : Charge C ℤ) (v l : ℤ), Q.carries v (G.lamV 1) → l ≠ 0 →
      (∀ n, Q.carries (n * l) (G.pow n)) →
      (∀ g : (G.lamV 1 ⊗ G.pow (-G.y)) ⊗ (G.lamV 1 ⊗ G.pow (-G.y)) ⟶ 𝟙_ C, g = 0) ∧
      ∀ g : 𝟙_ C ⟶ G.lamV 1 ⊗ G.pow G.y, g = 0) ∧
    -- 5. the two halves of the doublet
    ((∀ r : R, r * r = r → r = 0 ∨ r = 1) →
      (∀ f : G.lamV 1 ⟶ G.lamV 1, ∃ r : R, f = r • 𝟙 _) →
      (∀ f : G.pow (-G.y) ⟶ G.pow (-G.y), ∃ r : R, f = r • 𝟙 _) →
      Function.Surjective
        (sideBySide R (G.lamV 1) (G.lamV 1) (G.pow (-G.y)) (G.pow (-G.y))) →
      (∀ r : R, r • 𝟙 (G.lamV 1 ⊗ G.pow (-G.y)) = 0 → r = 0) →
      ∀ p : G.lamV 1 ⊗ G.pow (-G.y) ⟶ G.lamV 1 ⊗ G.pow (-G.y), p ≫ p = p → p = 0 ∨ p = 𝟙 _) ∧
    -- 6. five strands with their charges are neutral, for every grading
    (∀ (A : Type) [AddCommGroup A] (Q : Charge C A) (v w l : A), Q.carries v (G.lamV 1) →
      Q.carries w (G.lamW 1) → det (v + G.y • l) (w + G.x • l) = 0) := by
  have hvol : vol ≠ 0 := fun h0 => h1 ((cancel_epi vol).1 (by rw [h0]; simp))
  let e : G.pow (-G.y) ⊗ G.pow G.y ≅ 𝟙_ C := G.powAdd _ _ ≪≫ eqToIso (by simp) ≪≫ G.pow0
  refine ⟨⟨⟨nuRIso G⟩, (nuR_self_dual G).1, (nuR_self_dual G).2, nuR_twist G⟩,
    ⟨_, nuR_coefficient R G hR, by simp⟩,
    ⟨⟨doubletIso G h⟩, doubletHiggs vol e, doublet_higgs_epi vol e, weinberg_ne_zero h1 vol e⟩,
    fun Q v l hV hl hP => ⟨fun g => ?_, fun g => ?_⟩, fun hi hV hL hs hf p hp => ?_,
    fun A _ Q v w l hV hW => joint_neutral Q hV hW vol hvol vol3 h3 l h⟩
  · exact doublet_pair_eq_zero _ _ Q hV (hP _) vol hvol hl (neg_ne_zero.2 hy) g
  · exact no_higgs_value _ _ Q hV (hP _) vol hvol hl hy g
  · exact idempotent_trivial (scalar_end_tensor hV hL hs) hi hf p hp

end Main

end QOU.NeutrinoFromStrands
