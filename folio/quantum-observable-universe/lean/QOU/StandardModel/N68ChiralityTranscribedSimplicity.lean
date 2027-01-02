/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.BraidingNaturalitySimplicityN68AndEulerPositivityN20
import Mathlib.Algebra.DualNumber
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Functor

/-!
# Root `N68`: two-strand chirality excludes `q² = 1`, and simplicity is transcription faithfulness

`N68` says `End_C(V₀) = R · id`. `BraidingNaturalitySimplicityN68AndEulerPositivityN20` proved that
braiding naturality forces a scalar on the transcribed doublet when `q - q⁻¹` is regular, and that
nothing is forced at `q = 1`. This file closes the `q = ±1` side and names the exact residual.

1. **Every endomorphism is braiding-natural, and a monoidal functor transports that**
   (`endo_braiding_natural`, `transcribed_endo_braiding_natural`). In a braided category every
   `f : X ⟶ X` satisfies `f ▷ X ≫ β = β ≫ X ◁ f`; for a monoidal functor `F` the image `F.map f`
   satisfies the same equation against `μ ≫ F.map β ≫ δ`. No choice enters.
2. **Axiom W3 chirality is `q - q⁻¹ ≠ 0`** (`dj_chirality_iff`): `c_q ≠ c_q⁻¹` exactly when
   `q - qi ≠ 0`. So the symmetric points `q = ±1` are not models of axiom W3.
3. **Over a ring without zero divisors, chirality gives Schur simplicity of the transcribed
   doublet** (`n68_transcribed_simplicity_of_chirality`): a `c_q`-natural `M` is scalar.
4. **The transcription of `End_C(V₀)` is `R`** (`transcriptionCharacter`,
   `transcription_eq_scalar_character`): for an `R`-algebra `E` and a multiplicative, additive,
   unital `t : E → End(V)` with natural image, `t x = χ(x) · id` for a surjective ring
   homomorphism `χ : E →+* R`.
5. **The observational quotient of `End_C(V₀)` is `R`** (`observational_quotient_is_scalar`):
   for a readout `ρ` with `ρ(r · id) = r · d`, `d` regular, `x ~ y` (all `ρ(t(w x)) = ρ(t(w y))`)
   holds exactly when `χ x = χ y`.
6. **`N68` is faithfulness of the transcription on `End_C(V₀)`** (`n68_iff_transcription_faithful`).
7. **Faithfulness descends along the snake** (`faithful_on_end_of_faithful_on_end_tensor`): a
   monoidal functor injective on `End(X ⊗ X)` is injective on `End(X)` when `X` has a self-pairing
   with one zig-zag identity. Only the monoidal structure is used: no braiding, no `Λ²` condition.
8. **Honest negative: faithfulness is not forced** (`n68_jet_counterexample`): on the dual
   numbers `E = R[ε]`, `t = (r + sε ↦ r · id)` is natural for every `q`, yet `ε ≠ 0` and
   `t ε = t 0`. So `N68` inside `C` does not follow from the axioms on the transcribed model; it
   holds exactly on the observational quotient.

`0 sorry`, `0` custom axioms, no measured values.
-/

set_option autoImplicit false

namespace QOU.StandardModel

/-! ## Part 1: endomorphisms are braiding-natural, before and after transcription -/

section Categorical

open CategoryTheory MonoidalCategory

universe v₁ v₂ u₁ u₂

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable {D : Type u₂} [Category.{v₂} D] [MonoidalCategory D]

/-- In a braided category every endomorphism of `X` commutes with the self-braiding of `X`. -/
theorem endo_braiding_natural (X : C) (f : X ⟶ X) :
    f ▷ X ≫ (β_ X X).hom = (β_ X X).hom ≫ X ◁ f :=
  BraidedCategory.braiding_naturality_left f X

/-- The transcribed self-braiding `μ ≫ F(β) ≫ δ` on `F X ⊗ F X`. -/
def transcribedBraiding (F : C ⥤ D) [F.Monoidal] (X : C) :
    F.obj X ⊗ F.obj X ⟶ F.obj X ⊗ F.obj X :=
  Functor.LaxMonoidal.μ F X X ≫ F.map (β_ X X).hom ≫ Functor.OplaxMonoidal.δ F X X

/-- A monoidal functor carries every endomorphism of `X` to a map that is natural for the
transcribed self-braiding. -/
theorem transcribed_endo_braiding_natural (F : C ⥤ D) [F.Monoidal] (X : C) (f : X ⟶ X) :
    F.map f ▷ F.obj X ≫ transcribedBraiding F X =
      transcribedBraiding F X ≫ F.obj X ◁ F.map f := by
  unfold transcribedBraiding
  rw [← Category.assoc, Functor.LaxMonoidal.μ_natural_left, Category.assoc,
    ← Category.assoc (F.map (f ▷ X)), ← F.map_comp, endo_braiding_natural, F.map_comp,
    Category.assoc, Category.assoc, Category.assoc, Functor.OplaxMonoidal.δ_natural_right]

/-! ### The snake identity: faithfulness on `End(X ⊗ X)` gives faithfulness on `End(X)` -/

/-- The cup–cap round trip `End(X ⊗ X) → End(X)` built from a self-pairing `(η, ε)`. -/
def snakeRetract (X : C) (η : 𝟙_ C ⟶ X ⊗ X) (ε : X ⊗ X ⟶ 𝟙_ C) (h : X ⊗ X ⟶ X ⊗ X) : X ⟶ X :=
  (ρ_ X).inv ≫ X ◁ η ≫ X ◁ h ≫ (α_ X X X).inv ≫ ε ▷ X ≫ (λ_ X).hom

omit [BraidedCategory C] in
/-- **Snake retraction.** If `(η, ε)` satisfies one zig-zag identity on `X`, the round trip is a
left inverse of `f ↦ X ◁ f`. Only the monoidal structure of `C` is used. -/
theorem snakeRetract_whiskerLeft (X : C) (η : 𝟙_ C ⟶ X ⊗ X) (ε : X ⊗ X ⟶ 𝟙_ C)
    (hsnake : X ◁ η ≫ (α_ X X X).inv ≫ ε ▷ X = (ρ_ X).hom ≫ (λ_ X).inv) (f : X ⟶ X) :
    snakeRetract X η ε (X ◁ f) = f := by
  unfold snakeRetract
  have key : X ◁ η ≫ X ◁ X ◁ f ≫ (α_ X X X).inv ≫ ε ▷ X ≫ (λ_ X).hom =
      (X ◁ η ≫ (α_ X X X).inv ≫ ε ▷ X) ≫ (λ_ X).hom ≫ f := by
    rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc, leftUnitor_naturality]
    simp only [Category.assoc]
  rw [key, hsnake]
  simp

omit [BraidedCategory C] in
/-- `f ↦ X ◁ f` is injective on `End(X)` for a self-paired `X`. -/
theorem whiskerLeft_injective_of_snake (X : C) (η : 𝟙_ C ⟶ X ⊗ X) (ε : X ⊗ X ⟶ 𝟙_ C)
    (hsnake : X ◁ η ≫ (α_ X X X).inv ≫ ε ▷ X = (ρ_ X).hom ≫ (λ_ X).inv) {f g : X ⟶ X}
    (h : X ◁ f = X ◁ g) : f = g := by
  rw [← snakeRetract_whiskerLeft X η ε hsnake f, ← snakeRetract_whiskerLeft X η ε hsnake g, h]

omit [BraidedCategory C] in
/-- **Faithfulness descends along the snake.** If a monoidal functor is injective on
`End(X ⊗ X)` and `X` carries a self-pairing with one zig-zag identity, it is injective on
`End(X)`. -/
theorem faithful_on_end_of_faithful_on_end_tensor (F : C ⥤ D) [F.Monoidal] (X : C)
    (η : 𝟙_ C ⟶ X ⊗ X) (ε : X ⊗ X ⟶ 𝟙_ C)
    (hsnake : X ◁ η ≫ (α_ X X X).inv ≫ ε ▷ X = (ρ_ X).hom ≫ (λ_ X).inv)
    (hfaith : ∀ a b : X ⊗ X ⟶ X ⊗ X, F.map a = F.map b → a = b)
    {f g : X ⟶ X} (hfg : F.map f = F.map g) : f = g := by
  apply whiskerLeft_injective_of_snake X η ε hsnake
  apply hfaith
  rw [Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_whiskerLeft, hfg]

end Categorical

/-! ## Part 2: chirality is `q - q⁻¹ ≠ 0` -/

/-- **Axiom W3 two-strand chirality.** `c_q ≠ c_q⁻¹` exactly when `q - qi ≠ 0`. -/
theorem dj_chirality_iff {R : Type*} [CommRing R] (q qi : R) :
    (djBraiding (R := R) q qi ≠ djBraidingInv q qi) ↔ q - qi ≠ 0 := by
  constructor
  · intro hne h0
    apply hne
    have hqq : q = qi := sub_eq_zero.mp h0
    funext w
    simp [djBraiding, djBraidingInv, hqq]
  · intro hne heq
    apply hne
    have h := congrArg FibVec4.x00 (congrFun heq (fibBasis00 (R := R)))
    simp only [djBraiding, djBraidingInv, fibBasis00, mul_one] at h
    exact sub_eq_zero.mpr h

/-- **Transcribed Schur simplicity from chirality.** Over a commutative ring without zero
divisors, if the braiding is chiral (`c_q ≠ c_q⁻¹`, axiom W3), a `2 × 2` endomorphism is natural
for `c_q` exactly when it is scalar. -/
theorem n68_transcribed_simplicity_of_chirality {R : Type*} [CommRing R] [NoZeroDivisors R]
    (q qi : R) (hq : q * qi = 1)
    (hchir : djBraiding (R := R) q qi ≠ djBraidingInv q qi) (M : FibEnd2 R) :
    (∀ w : FibVec4 R,
        djBraiding q qi (tensorLeftId M w) = idTensorRight M (djBraiding q qi w)) ↔
      ∃ r : R, M = scalarEnd2 r := by
  have hne : q - qi ≠ 0 := (dj_chirality_iff q qi).mp hchir
  refine n68_schur_simplicity_from_chiral_braiding_naturality q qi hq ?_ M
  intro x hx
  rcases mul_eq_zero.mp hx with h | h
  · exact absurd h hne
  · exact h

/-- At the symmetric points `q = qi` (so `q² = 1`) the braiding is not chiral: axiom W3 excludes
them. -/
theorem dj_symmetric_point_not_chiral {R : Type*} [CommRing R] (q : R) :
    djBraiding (R := R) q q = djBraidingInv q q := by
  by_contra h
  exact (dj_chirality_iff q q).mp h (sub_self q)

/-! ## Part 3: the transcription of `End_C(V₀)` is a character -/

/-- Entrywise sum of `2 × 2` endomorphisms. -/
def addEnd2 {R : Type*} [CommRing R] (M1 M2 : FibEnd2 R) : FibEnd2 R :=
  ⟨M1.a + M2.a, M1.b + M2.b, M1.c + M2.c, M1.d + M2.d⟩

/-- A transcription of an endomorphism algebra `E` onto the rank-two fibre: additive,
multiplicative, `R`-unital, and with every image natural for `c_q` (which
`transcribed_endo_braiding_natural` supplies for any monoidal functor). -/
structure EndTranscription (R : Type*) [CommRing R] (E : Type*) [Ring E] [Algebra R E]
    (q qi : R) where
  /-- The map on endomorphisms. -/
  t : E → FibEnd2 R
  map_add : ∀ x y, t (x + y) = addEnd2 (t x) (t y)
  map_mul : ∀ x y, t (x * y) = compEnd2 (t x) (t y)
  map_algebraMap : ∀ r : R, t (algebraMap R E r) = scalarEnd2 r
  natural : ∀ x (w : FibVec4 R),
    djBraiding q qi (tensorLeftId (t x) w) = idTensorRight (t x) (djBraiding q qi w)

section Character

variable {R : Type*} [CommRing R] [NoZeroDivisors R] {E : Type*} [Ring E] [Algebra R E]
variable {q qi : R}

/-- Every transcribed endomorphism is the scalar given by its corner entry. -/
theorem EndTranscription.eq_scalar (T : EndTranscription R E q qi) (hq : q * qi = 1)
    (hchir : djBraiding (R := R) q qi ≠ djBraidingInv q qi) (x : E) :
    T.t x = scalarEnd2 (T.t x).a := by
  obtain ⟨r, hr⟩ :=
    (n68_transcribed_simplicity_of_chirality q qi hq hchir (T.t x)).mp (T.natural x)
  rw [hr]
  rfl

/-- **The transcription character** `χ : End_C(V₀) →+* R`, `τ(x) = χ(x) · id`. -/
def transcriptionCharacter (T : EndTranscription R E q qi) (hq : q * qi = 1)
    (hchir : djBraiding (R := R) q qi ≠ djBraidingInv q qi) : E →+* R where
  toFun x := (T.t x).a
  map_one' := by
    have h := T.map_algebraMap 1
    rw [map_one] at h
    rw [h]
    rfl
  map_mul' x y := by
    rw [T.map_mul, T.eq_scalar hq hchir x, T.eq_scalar hq hchir y]
    simp [compEnd2, scalarEnd2]
  map_zero' := by
    have h := T.map_algebraMap 0
    rw [map_zero] at h
    rw [h]
    rfl
  map_add' x y := by
    rw [T.map_add]
    rfl

/-- `τ(x) = χ(x) · id` for every endomorphism `x` of `V₀`. -/
theorem transcription_eq_scalar_character (T : EndTranscription R E q qi) (hq : q * qi = 1)
    (hchir : djBraiding (R := R) q qi ≠ djBraidingInv q qi) (x : E) :
    T.t x = scalarEnd2 (transcriptionCharacter T hq hchir x) :=
  T.eq_scalar hq hchir x

/-- The character restricts to the identity on scalars, hence is surjective. -/
theorem transcriptionCharacter_algebraMap (T : EndTranscription R E q qi) (hq : q * qi = 1)
    (hchir : djBraiding (R := R) q qi ≠ djBraidingInv q qi) (r : R) :
    transcriptionCharacter T hq hchir (algebraMap R E r) = r := by
  change (T.t (algebraMap R E r)).a = r
  rw [T.map_algebraMap]
  rfl

theorem transcriptionCharacter_surjective (T : EndTranscription R E q qi) (hq : q * qi = 1)
    (hchir : djBraiding (R := R) q qi ≠ djBraidingInv q qi) :
    Function.Surjective (transcriptionCharacter T hq hchir) :=
  fun r => ⟨algebraMap R E r, transcriptionCharacter_algebraMap T hq hchir r⟩

/-- Two endomorphisms have the same transcription exactly when the character agrees. -/
theorem transcription_eq_iff_character_eq (T : EndTranscription R E q qi) (hq : q * qi = 1)
    (hchir : djBraiding (R := R) q qi ≠ djBraidingInv q qi) (x y : E) :
    T.t x = T.t y ↔
      transcriptionCharacter T hq hchir x = transcriptionCharacter T hq hchir y := by
  constructor
  · intro h
    change (T.t x).a = (T.t y).a
    rw [h]
  · intro h
    rw [transcription_eq_scalar_character T hq hchir x,
      transcription_eq_scalar_character T hq hchir y, h]

/-- **The observational quotient of `End_C(V₀)` is `R`.** Let `ρ` be a scalar readout on the fibre
with `ρ(r · id) = r · d` for a regular loop value `d` (the module trace has `d = 2`, the quantum
trace `d = δ`). Then `x` and `y` are observationally indistinguishable,
`∀ w, ρ(τ(w x)) = ρ(τ(w y))`, exactly when `χ x = χ y`. -/
theorem observational_quotient_is_scalar (T : EndTranscription R E q qi) (hq : q * qi = 1)
    (hchir : djBraiding (R := R) q qi ≠ djBraidingInv q qi)
    (ρ : FibEnd2 R → R) (d : R) (hρ : ∀ r : R, ρ (scalarEnd2 r) = r * d) (hd : d ≠ 0)
    (x y : E) :
    (∀ w : E, ρ (T.t (w * x)) = ρ (T.t (w * y))) ↔
      transcriptionCharacter T hq hchir x = transcriptionCharacter T hq hchir y := by
  constructor
  · intro h
    have h1 := h 1
    rw [one_mul, one_mul, transcription_eq_scalar_character T hq hchir x,
      transcription_eq_scalar_character T hq hchir y, hρ, hρ] at h1
    have h2 : (transcriptionCharacter T hq hchir x - transcriptionCharacter T hq hchir y) * d = 0 := by
      rw [sub_mul, h1, sub_self]
    rcases mul_eq_zero.mp h2 with h | h
    · exact sub_eq_zero.mp h
    · exact absurd h hd
  · intro h w
    rw [transcription_eq_scalar_character T hq hchir (w * x),
      transcription_eq_scalar_character T hq hchir (w * y), map_mul, map_mul, h]

/-- **`N68` is transcription faithfulness.** `End_C(V₀) = R · id` (every `x` is `algebraMap r`)
holds exactly when the transcription is injective on `End_C(V₀)`. -/
theorem n68_iff_transcription_faithful (T : EndTranscription R E q qi) (hq : q * qi = 1)
    (hchir : djBraiding (R := R) q qi ≠ djBraidingInv q qi) :
    (∀ x : E, ∃ r : R, x = algebraMap R E r) ↔ Function.Injective T.t := by
  constructor
  · intro hsimple x y hxy
    obtain ⟨r, rfl⟩ := hsimple x
    obtain ⟨s, rfl⟩ := hsimple y
    have h := (transcription_eq_iff_character_eq T hq hchir _ _).mp hxy
    rw [transcriptionCharacter_algebraMap, transcriptionCharacter_algebraMap] at h
    rw [h]
  · intro hinj x
    refine ⟨transcriptionCharacter T hq hchir x, hinj ?_⟩
    rw [T.map_algebraMap]
    exact transcription_eq_scalar_character T hq hchir x

end Character

/-! ## Part 4: faithfulness is not forced (jet counterexample) -/

/-- The jet transcription `R[ε] → End(V)`, `r + sε ↦ r · id`: natural for every `q`. -/
def jetTranscription (R : Type*) [CommRing R] (q qi : R) :
    EndTranscription R (DualNumber R) q qi where
  t x := scalarEnd2 (TrivSqZeroExt.fst x)
  map_add x y := by simp [addEnd2, scalarEnd2]
  map_mul x y := by simp [compEnd2, scalarEnd2]
  map_algebraMap r := by
    change scalarEnd2 (TrivSqZeroExt.fst (algebraMap R (DualNumber R) r)) = scalarEnd2 r
    rw [TrivSqZeroExt.algebraMap_eq_inl, TrivSqZeroExt.fst_inl]
  natural x w := by
    simp [djBraiding, tensorLeftId, idTensorRight, scalarEnd2]
    ring_nf
    trivial

/-- **Honest negative.** For every nontrivial `R` and every `q` (chiral or not), the dual numbers
`E = R[ε]` carry a transcription with natural scalar image in which `ε ≠ 0` and `τ(ε) = τ(0)`:
`End_C(V₀) = R · id` is not a consequence of conditions on the transcribed model. -/
theorem n68_jet_counterexample (R : Type*) [CommRing R] [Nontrivial R] (q qi : R) :
    (DualNumber.eps : DualNumber R) ≠ 0 ∧
      (jetTranscription R q qi).t DualNumber.eps = (jetTranscription R q qi).t 0 ∧
      ¬ Function.Injective (jetTranscription R q qi).t := by
  have hne : (DualNumber.eps : DualNumber R) ≠ 0 := by
    intro h
    have h1 := congrArg TrivSqZeroExt.snd h
    simp at h1
  have heq : (jetTranscription R q qi).t DualNumber.eps = (jetTranscription R q qi).t 0 := by
    simp [jetTranscription]
  exact ⟨hne, heq, fun hinj => hne (hinj heq)⟩

/-! ## Every item in one statement -/

open CategoryTheory MonoidalCategory in
/-- **The transcription of the endomorphisms of the fundamental object**, every item of
`prop:fundamental-object-simple-observable-quotient`. (1) `c_q ≠ c_q⁻¹` exactly when `q - q⁻¹ ≠ 0`, and at `q = ±1` they
agree. For a transcription `T` with the four properties and `c_q ≠ c_q⁻¹`: (2) `T` is given by a surjective ring homomorphism
`χ` onto the scalars, (3) `x` and `y` are indistinguishable by a readout exactly when `χ x = χ y`, and (4) every element of `E`
is a scalar exactly when `T` is injective. (5) A monoidal functor that is injective on the endomorphisms of `X ⊗ X` is
injective on those of `X`, for `X` with one snake identity. (6) The dual numbers have a transcription that is not injective. -/
theorem fundamental_object_simple_observable_quotient {R : Type*} [CommRing R] [NoZeroDivisors R] {q qi : R}
    (hq : q * qi = 1) {E : Type*} [Ring E] [Algebra R E] {C : Type*} [Category C] [MonoidalCategory C]
    {D : Type*} [Category D] [MonoidalCategory D] {S : Type*} [CommRing S] [Nontrivial S] (s si : S) :
    ((djBraiding (R := R) q qi ≠ djBraidingInv q qi ↔ q - qi ≠ 0) ∧
      (q = 1 ∨ q = -1 → djBraiding (R := R) q qi = djBraidingInv q qi)) ∧
    (∀ T : EndTranscription R E q qi, djBraiding (R := R) q qi ≠ djBraidingInv q qi →
      ∃ χ : E →+* R, Function.Surjective χ ∧ (∀ x, T.t x = scalarEnd2 (χ x)) ∧
        (∀ (ρ : FibEnd2 R → R) (d : R), (∀ r : R, ρ (scalarEnd2 r) = r * d) → d ≠ 0 →
          ∀ x y : E, (∀ w : E, ρ (T.t (w * x)) = ρ (T.t (w * y))) ↔ χ x = χ y) ∧
        ((∀ x : E, ∃ r : R, x = algebraMap R E r) ↔ Function.Injective T.t)) ∧
    (∀ (F : C ⥤ D) [F.Monoidal] (X : C) (η : 𝟙_ C ⟶ X ⊗ X) (ε : X ⊗ X ⟶ 𝟙_ C),
      X ◁ η ≫ (α_ X X X).inv ≫ ε ▷ X = (ρ_ X).hom ≫ (λ_ X).inv →
      (∀ a b : X ⊗ X ⟶ X ⊗ X, F.map a = F.map b → a = b) → ∀ f g : X ⟶ X, F.map f = F.map g → f = g) ∧
    ∃ T : EndTranscription S (DualNumber S) s si, (∀ x, T.t x = scalarEnd2 (TrivSqZeroExt.fst x)) ∧
      (DualNumber.eps : DualNumber S) ≠ 0 ∧ T.t DualNumber.eps = T.t 0 := by
  refine ⟨⟨dj_chirality_iff q qi, fun h => ?_⟩, fun T hc => ⟨transcriptionCharacter T hq hc,
    transcriptionCharacter_surjective T hq hc, transcription_eq_scalar_character T hq hc,
    fun ρ d hρ hd x y => observational_quotient_is_scalar T hq hc ρ d hρ hd x y, n68_iff_transcription_faithful T hq hc⟩,
    fun F _ X η ε hs hf f g h => faithful_on_end_of_faithful_on_end_tensor F X η ε hs hf h,
    jetTranscription S s si, fun _ => rfl, (n68_jet_counterexample S s si).1, (n68_jet_counterexample S s si).2.1⟩
  have h1 : qi = q := by
    rcases h with rfl | rfl
    · rwa [one_mul] at hq
    · linear_combination -hq
  rw [h1]; exact dj_symmetric_point_not_chiral q

end QOU.StandardModel
