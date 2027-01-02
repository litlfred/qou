import MathlibExt.StrandsSplit
import Mathlib.CategoryTheory.Preadditive.Schur
import Mathlib.CategoryTheory.Adjunction.Limits
import Mathlib.CategoryTheory.Limits.Constructions.EpiMono

/-!
# Strands split when everything is a sum of simple objects

`C` is a braided monoidal category with kernels, linear over a commutative ring `R`, in which `𝟙` is
simple and its endomorphisms are the scalars.

* `separated_of_vacuum_only`: if the products of strands of `S`, and those of `T`, are summands of
  finite sums of simple objects, and `S` and `T` generate in common only what the vacuum builds,
  then `S` and `T` are separated by the vacuum.
* `separated_with_line`: a line `L` that sees its own powers joins a pair of independent sectors:
  `L` and `V` together are separated from `W`.
* `three_strands_split`: so the three sectors split at once.

Independence of three strands in pairs is not enough without the condition on the line: if
`L₃ = L₁ ⊗ L₂`, the three lines can be independent in pairs, and `Hom(L₁ ⊗ L₂, L₃)` is not zero.
-/

set_option autoImplicit false

namespace MathlibExt.StrandsSplit

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.MugerCentre
open MathlibExt.ForceOfAStrand
open scoped TensorProduct

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]
variable [Preadditive C]

section Vacuum

variable [MonoidalPreadditive C]

/-- Maps out of what the vacuum builds are seen by the states `𝟙 ⟶ X`. -/
theorem eq_zero_of_states {X : C} (h : InSector (𝟙_ C) (𝟙_ C) X) : ∀ {Z Y : C} (f : X ⊗ Z ⟶ Y),
    (∀ g : 𝟙_ C ⟶ X, g ▷ Z ≫ f = 0) → f = 0 := by
  induction h with
  | vacuum => intro Z Y f hf; simpa using hf (𝟙 _)
  | strand => intro Z Y f hf; simpa using hf (𝟙 _)
  | dual => intro Z Y f hf; simpa using hf (𝟙 _)
  | @tensor A B _ _ a b =>
    intro Z Y f hf
    have h₁ : (α_ A B Z).inv ≫ f = 0 := a _ fun g => by
      have h₂ : (λ_ (B ⊗ Z)).inv ≫ g ▷ (B ⊗ Z) ≫ (α_ A B Z).inv ≫ f = 0 := b _ fun k => by
        have := hf ((λ_ _).inv ≫ g ▷ _ ≫ A ◁ k)
        have e : k ▷ Z ≫ (λ_ (B ⊗ Z)).inv ≫ g ▷ (B ⊗ Z) ≫ (α_ A B Z).inv
            = ((λ_ _).inv ≫ g ▷ _ ≫ A ◁ k) ▷ Z := by
          rw [← whisker_exchange]
          monoidal
        rw [← this, ← e]; simp only [Category.assoc]
      rw [← cancel_epi (λ_ (B ⊗ Z)).inv, h₂, Limits.comp_zero]
    rw [← cancel_epi (α_ A B Z).inv, h₁, Limits.comp_zero]
  | @summand A B X _ _ i p j r e a b =>
    intro Z Y f hf
    have h₁ : p ▷ Z ≫ f = 0 := a _ fun g => by rw [← comp_whiskerRight_assoc]; exact hf _
    have h₂ : r ▷ Z ≫ f = 0 := b _ fun g => by rw [← comp_whiskerRight_assoc]; exact hf _
    have : (i ≫ p + j ≫ r) ▷ Z ≫ f = 0 := by
      rw [MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp, comp_whiskerRight,
        comp_whiskerRight, Category.assoc, Category.assoc, h₁, h₂]; simp
    simpa [e] using this

variable [Limits.HasKernels C]

/-- A simple object that the vacuum builds is the vacuum. -/
theorem iso_unit_of_simple [Simple (𝟙_ C)] {X : C} [Simple X] (h : InSector (𝟙_ C) (𝟙_ C) X) :
    Nonempty (X ≅ 𝟙_ C) := by
  by_contra hn
  refine id_nonzero X ?_
  have hz : ∀ g : 𝟙_ C ⟶ X, g = 0 := fun g => by
    by_contra hg
    have := isIso_of_hom_simple hg
    exact hn ⟨(asIso g).symm⟩
  have := eq_zero_of_states h (ρ_ X).hom fun g => by rw [hz g]; simp
  rw [← cancel_epi (ρ_ X).hom, this]; simp

end Vacuum

/-! ### Simple objects -/

section Simple

variable (R : Type w) [CommRing R] [Linear R C]

/-- Everything out of the vacuum is separated from everything. -/
theorem throughVacuum_of_iso_unit (hR : ∀ s : 𝟙_ C ⟶ 𝟙_ C, ∃ r : R, s = r • 𝟙 _) {X Y : C}
    (e : X ≅ 𝟙_ C) : Function.Bijective (throughVacuum R X Y) := by
  have k : ∀ t : (X ⟶ 𝟙_ C) ⊗[R] (𝟙_ C ⟶ Y), ∃ g : 𝟙_ C ⟶ Y, t = e.hom ⊗ₜ g := by
    intro t
    induction t with
    | tmul f g =>
      obtain ⟨r, hr⟩ := hR (e.inv ≫ f)
      refine ⟨r • g, ?_⟩
      rw [← TensorProduct.smul_tmul]
      congr 1
      rw [← cancel_epi e.inv, hr]; simp
    | add a b ha hb =>
      obtain ⟨g, rfl⟩ := ha
      obtain ⟨g', rfl⟩ := hb
      exact ⟨g + g', (TensorProduct.tmul_add _ _ _).symm⟩
  refine ⟨(injective_iff_map_eq_zero _).2 fun t ht => ?_, fun f => ⟨e.hom ⊗ₜ (e.inv ≫ f), by simp⟩⟩
  obtain ⟨g, rfl⟩ := k t
  have : g = 0 := by rw [← cancel_epi e.hom]; simpa using ht
  rw [this, TensorProduct.tmul_zero]

/-- Two simple objects are separated if an isomorphism between them makes them the vacuum. -/
theorem throughVacuum_of_simple [Limits.HasKernels C] [Simple (𝟙_ C)]
    (hR : ∀ s : 𝟙_ C ⟶ 𝟙_ C, ∃ r : R, s = r • 𝟙 _) {X Y : C} [Simple X] [Simple Y]
    (h : Nonempty (X ≅ Y) → Nonempty (X ≅ 𝟙_ C)) : Function.Bijective (throughVacuum R X Y) := by
  by_cases hX : Nonempty (X ≅ 𝟙_ C)
  · exact throughVacuum_of_iso_unit R hR hX.some
  have hf : ∀ f : X ⟶ Y, f = 0 := fun f => by
    by_contra hf
    have := isIso_of_hom_simple hf
    exact hX (h ⟨asIso f⟩)
  have hg : ∀ f : X ⟶ 𝟙_ C, f = 0 := fun f => by
    by_contra hf
    have := isIso_of_hom_simple hf
    exact hX ⟨asIso f⟩
  have hz : ∀ t : (X ⟶ 𝟙_ C) ⊗[R] (𝟙_ C ⟶ Y), t = 0 := fun t => by
    induction t with
    | tmul f g => rw [hg f, TensorProduct.zero_tmul]
    | add a b ha hb => rw [ha, hb, add_zero]
  exact ⟨fun a b _ => by rw [hz a, hz b], fun f => ⟨0, by rw [hf f, map_zero]⟩⟩

variable [MonoidalPreadditive C]

/-- The products of strands of `S` are summands of finite sums of simple objects of `S`. -/
def SumsOfSimples (S : C → Prop) : Prop :=
  ∀ ⦃X : C⦄, Words S X → SumOf (fun A => Generated S A ∧ Simple A) X

/-- **With simple objects, sharing only the vacuum is enough.** -/
theorem separated_of_vacuum_only [Limits.HasKernels C] [Simple (𝟙_ C)]
    (hR : ∀ s : 𝟙_ C ⟶ 𝟙_ C, ∃ r : R, s = r • 𝟙 _) {S T : C → Prop} (hS : SumsOfSimples S)
    (hT : SumsOfSimples T)
    (h : ∀ ⦃X : C⦄, Generated S X → Generated T X → InSector (𝟙_ C) (𝟙_ C) X) :
    Separated R S T := fun X Y hX hY =>
  throughVacuum_summand R (fun A B hA hB => by
    have := hA.2
    have := hB.2
    exact throughVacuum_of_simple R hR fun ⟨e⟩ => iso_unit_of_simple (h hA.1
      (.summand hB.1 hB.1 e.hom e.inv 0 0 (by simp)))) (hS hX) (hT hY)

end Simple

/-! ### Lines -/

section Lines

variable [MonoidalPreadditive C]

/-- An object with a two-sided inverse for the tensor product. -/
structure Inverse (ℓ m : C) where
  pairing : ExactPairing m ℓ
  left : m ⊗ ℓ ≅ 𝟙_ C
  right : ℓ ⊗ m ≅ 𝟙_ C

/-- Tensoring with a line loses nothing. -/
def Inverse.strip {ℓ m : C} (I : Inverse ℓ m) (X : C) : m ⊗ (ℓ ⊗ X) ≅ X :=
  (α_ m ℓ X).symm ≪≫ whiskerRightIso I.left X ≪≫ λ_ X

omit [Preadditive C] [MonoidalPreadditive C] in
theorem Inverse.strip_natural {ℓ m : C} (I : Inverse ℓ m) {X Y : C} (f : X ⟶ Y) :
    m ◁ ℓ ◁ f ≫ (I.strip Y).hom = (I.strip X).hom ≫ f := by
  simp only [Inverse.strip, Iso.trans_hom, Iso.symm_hom, whiskerRightIso_hom, Category.assoc]
  rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc, leftUnitor_naturality]

theorem Inverse.eq_zero {ℓ m : C} (I : Inverse ℓ m) {X Y : C} {f : X ⟶ Y} (h : ℓ ◁ f = 0) :
    f = 0 := by
  rw [← cancel_epi (I.strip X).hom, ← I.strip_natural, h]; simp

omit [Preadditive C] [MonoidalPreadditive C] in
theorem Inverse.isIso {ℓ m : C} (I : Inverse ℓ m) {X Y : C} {f : X ⟶ Y} (h : IsIso (ℓ ◁ f)) :
    IsIso f := by
  have : f = (I.strip X).inv ≫ m ◁ ℓ ◁ f ≫ (I.strip Y).hom := by
    rw [I.strip_natural, Iso.inv_hom_id_assoc]
  rw [this]; infer_instance

/-- A line times a simple object is simple. -/
theorem Inverse.simple {ℓ m : C} (I : Inverse ℓ m) (J : Inverse m ℓ) (a : C) [Simple a] :
    Simple (ℓ ⊗ a) := by
  refine ⟨fun {Y} f _ => ⟨fun _ hf => ?_, fun hf => ?_⟩⟩
  · refine id_nonzero a (I.eq_zero ?_)
    rw [MonoidalCategory.whiskerLeft_id, ← IsIso.inv_hom_id f]
    simp [hf]
  · let _ := I.pairing
    have : (tensorLeft m).PreservesMonomorphisms :=
      Functor.preservesMonomorphisms_of_adjunction (tensorLeftAdjunction m ℓ)
    have : Mono (m ◁ f) := (tensorLeft m).map_mono f
    have hne : m ◁ f ≫ (I.strip a).hom ≠ 0 := fun h => hf (J.eq_zero (by
      rw [← cancel_mono (I.strip a).hom, h, Limits.zero_comp]))
    have := isIso_of_mono_of_nonzero hne
    exact J.isIso (IsIso.of_isIso_comp_right _ (I.strip a).hom)

/-- `L` and its dual, as a family. -/
abbrev pair (L D : C) : C → Prop := fun A => A = L ∨ A = D

omit [Preadditive C] [MonoidalPreadditive C] in
theorem Inverse.tensor {ℓ m ℓ' m' : C} (I : Inverse ℓ m) (J : Inverse ℓ' m') :
    Nonempty (Inverse (ℓ ⊗ ℓ') (m' ⊗ m)) :=
  ⟨⟨by let _ := I.pairing; let _ := J.pairing; exact tensorExactPairing m' ℓ' m ℓ,
    α_ m' m (ℓ ⊗ ℓ') ≪≫ whiskerLeftIso m' (I.strip ℓ') ≪≫ J.left,
    α_ ℓ ℓ' (m' ⊗ m) ≪≫ whiskerLeftIso ℓ ((α_ ℓ' m' m).symm ≪≫ whiskerRightIso J.right m ≪≫ λ_ m)
      ≪≫ I.right⟩⟩

variable [BraidedCategory C]

omit [Preadditive C] [MonoidalPreadditive C] in
/-- Products of a line and its dual have inverses. -/
theorem inverse_of_words {L D : C} [ExactPairing L D] [IsIso (ε_ L D)] {ℓ : C}
    (h : Words (pair L D) ℓ) : ∃ m, Nonempty (Inverse ℓ m) ∧ Nonempty (Inverse m ℓ) := by
  have e : D ⊗ L ≅ 𝟙_ C := asIso (ε_ L D)
  have e' : L ⊗ D ≅ 𝟙_ C := β_ L D ≪≫ e
  let _ := BraidedCategory.exactPairing_swap L D
  induction h with
  | vacuum => exact ⟨𝟙_ C, ⟨⟨inferInstance, λ_ _, λ_ _⟩⟩, ⟨⟨inferInstance, λ_ _, λ_ _⟩⟩⟩
  | gen h =>
    rcases h with rfl | rfl
    · exact ⟨D, ⟨⟨inferInstance, e, e'⟩⟩, ⟨⟨inferInstance, e', e⟩⟩⟩
    · exact ⟨L, ⟨⟨inferInstance, e', e⟩⟩, ⟨⟨inferInstance, e, e'⟩⟩⟩
  | tensor _ _ a b =>
    obtain ⟨m, ⟨I⟩, ⟨J⟩⟩ := a
    obtain ⟨n, ⟨I'⟩, ⟨J'⟩⟩ := b
    exact ⟨n ⊗ m, I.tensor I', J'.tensor J⟩

/-- Transparency is a property of the isomorphism class. -/
theorem transparent_of_iso {Z X Y : C} (h : Transparent Z Y) (e : X ≅ Y) : Transparent Z X :=
  transparent_summand h h e.hom e.inv 0 0 (by simp)

/-- A simple object can be cancelled: if a line `L` does not see `a` and does not see `ℓ ⊗ a`, it does
not see the line `ℓ`. -/
theorem transparent_cancel [Simple (𝟙_ C)] {L K ℓ m a : C} [Limits.HasKernels C]
    (I : Inverse L K) (I' : Inverse K L) (J : Inverse ℓ m) (J' : Inverse m ℓ) [Simple a]
    (h : Transparent L a) (h' : Transparent L (ℓ ⊗ a)) : Transparent L ℓ := by
  have t : doubleBraiding L (ℓ ⊗ a)
      = (α_ L ℓ a).inv ≫ doubleBraiding L ℓ ▷ a ≫ (α_ L ℓ a).hom := by
    rw [doubleBraiding_tensor, show doubleBraiding L a = 𝟙 _ from h]
    simp [doubleBraiding]
  have k : doubleBraiding L ℓ ▷ a = 𝟙 _ := by
    rw [show doubleBraiding L (ℓ ⊗ a) = 𝟙 _ from h', eq_comm, Iso.inv_comp_eq] at t
    rw [← cancel_mono (α_ L ℓ a).hom, t]; simp
  by_contra hn
  have hne : doubleBraiding L ℓ - 𝟙 _ ≠ 0 := fun e => hn (sub_eq_zero.1 e)
  have s : Simple (L ⊗ ℓ) := by
    have := J.simple J' (𝟙_ C)
    have : Simple ℓ := Simple.of_iso (ρ_ ℓ).symm
    exact I.simple I' ℓ
  have i := isIso_of_hom_simple hne
  have z : (doubleBraiding L ℓ - 𝟙 _) ▷ a = 0 := by
    have e : (doubleBraiding L ℓ - 𝟙 _) ▷ a + 𝟙 (L ⊗ ℓ) ▷ a = doubleBraiding L ℓ ▷ a := by
      rw [← MonoidalPreadditive.add_whiskerRight, sub_add_cancel]
    rw [k, id_whiskerRight] at e
    exact add_eq_right.1 e
  have w : 𝟙 ((L ⊗ ℓ) ⊗ a) = 0 :=
    calc 𝟙 _ = inv ((doubleBraiding L ℓ - 𝟙 _) ▷ a) ≫ (doubleBraiding L ℓ - 𝟙 _) ▷ a :=
          (IsIso.inv_hom_id _).symm
      _ = inv ((doubleBraiding L ℓ - 𝟙 _) ▷ a) ≫ 0 := congrArg (_ ≫ ·) z
      _ = 0 := Limits.comp_zero
  have w' : 𝟙 (L ⊗ (ℓ ⊗ a)) = 0 := by
    rw [← Iso.inv_hom_id (α_ L ℓ a), ← Category.id_comp (α_ L ℓ a).hom, w]; simp
  exact id_nonzero a (J.eq_zero (by
    rw [MonoidalCategory.whiskerLeft_id]
    exact I.eq_zero (by rw [MonoidalCategory.whiskerLeft_id]; exact w')))

/-- **The charge strand joins.** Let the sectors of a line `L`, of `V` and of `W` be independent in
pairs, and let no product of `L` and its dual be transparent to `L`, except the vacuum. If the
products of `V` and of `W` are sums of simple objects, then `L` and `V` together are separated from
`W`. -/
theorem separated_with_line (R : Type w) [CommRing R] [Linear R C] [Limits.HasKernels C]
    [Simple (𝟙_ C)] (hR : ∀ s : 𝟙_ C ⟶ 𝟙_ C, ∃ r : R, s = r • 𝟙 _) {L L' V V' W W' : C}
    [ExactPairing L L'] [IsIso (ε_ L L')]
    (hL : ∀ ⦃ℓ : C⦄, Words (pair L L') ℓ → Transparent L ℓ → Nonempty (ℓ ≅ 𝟙_ C))
    (hLV : Independent L L' V V') (hLW : Independent L L' W W') (hVW : Independent V V' W W')
    (sV : SumsOfSimples (pair V V')) (sW : SumsOfSimples (pair W W')) :
    Separated R (fun A => pair L L' A ∨ pair V V' A) (pair W W') := by
  intro X Y hX hY
  obtain ⟨ℓ, a, hℓ, ha, ⟨e⟩⟩ := sort_words hX
  have hX' : SumOf (fun B => ∃ c, Generated (pair V V') c ∧ Simple c ∧ B = ℓ ⊗ c) (ℓ ⊗ a) := by
    have := sV ha
    clear ha e
    induction this with
    | of h => exact .of ⟨_, h.1, h.2, rfl⟩
    | summand _ _ i p j r e a b =>
      exact .summand a b (ℓ ◁ i) (ℓ ◁ p) (ℓ ◁ j) (ℓ ◁ r) (by
        rw [← MonoidalCategory.whiskerLeft_comp, ← MonoidalCategory.whiskerLeft_comp,
          ← MonoidalPreadditive.whiskerLeft_add, e, MonoidalCategory.whiskerLeft_id])
  refine throughVacuum_summand R ?_ (.summand hX' hX' e.hom e.inv 0 0 (by simp)) (sW hY)
  rintro _ b ⟨c, hc, sc, rfl⟩ ⟨hb, sb⟩
  obtain ⟨m, ⟨I⟩, ⟨I'⟩⟩ := inverse_of_words hℓ
  obtain ⟨K, ⟨J⟩, ⟨J'⟩⟩ := inverse_of_words (L := L) (D := L') (.gen (.inl rfl))
  have := I.simple I' c
  refine throughVacuum_of_simple R hR fun ⟨f⟩ => ?_
  obtain ⟨g⟩ := hL hℓ (transparent_cancel J J' I I'
    (hLV.transparent .strand (inSector_iff.2 hc))
    (transparent_of_iso (hLW.transparent .strand (inSector_iff.2 hb)) f))
  have g' : ℓ ⊗ c ≅ c := whiskerRightIso g c ≪≫ λ_ c
  have k : c ≅ b := g'.symm ≪≫ f
  obtain ⟨u⟩ := iso_unit_of_simple (hVW.vacuum_only (inSector_iff.2 hc)
    (.summand (inSector_iff.2 hb) (inSector_iff.2 hb) k.hom k.inv 0 0 (by simp)))
  exact ⟨g' ≪≫ u⟩

/-- A line is separated from a strand with an independent sector. -/
theorem line_separated (R : Type w) [CommRing R] [Linear R C] [Limits.HasKernels C]
    [Simple (𝟙_ C)] (hR : ∀ s : 𝟙_ C ⟶ 𝟙_ C, ∃ r : R, s = r • 𝟙 _) {L L' V V' : C}
    [ExactPairing L L'] [IsIso (ε_ L L')] (hLV : Independent L L' V V')
    (sV : SumsOfSimples (pair V V')) : Separated R (pair L L') (pair V V') :=
  separated_of_vacuum_only R hR (fun ℓ h => by
    obtain ⟨m, ⟨I⟩, ⟨I'⟩⟩ := inverse_of_words h
    have := I.simple I' (𝟙_ C)
    exact .of ⟨generated_iff.2 (.of h), Simple.of_iso (ρ_ ℓ).symm⟩) sV
    fun _ a b => hLV.vacuum_only (inSector_iff.2 a) (inSector_iff.2 b)

/-- **Three sectors split at once.** Under the assumptions of `separated_with_line`, every process
between products of one object from each sector is a combination of three processes side by side, in
one way. -/
theorem three_strands_split (R : Type w) [CommRing R] [Linear R C] [MonoidalLinear R C]
    [Limits.HasKernels C] [Simple (𝟙_ C)] (hR : ∀ s : 𝟙_ C ⟶ 𝟙_ C, ∃ r : R, s = r • 𝟙 _)
    {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V'] [ExactPairing W W']
    [IsIso (ε_ L L')]
    (hL : ∀ ⦃ℓ : C⦄, Words (pair L L') ℓ → Transparent L ℓ → Nonempty (ℓ ≅ 𝟙_ C))
    (hLV : Independent L L' V V') (hLW : Independent L L' W W') (hVW : Independent V V' W W')
    (sV : SumsOfSimples (pair V V')) (sW : SumsOfSimples (pair W W'))
    {A A' B B' E E' : C} (hA : InSector L L' A) (hA' : InSector L L' A') (hB : InSector V V' B)
    (hB' : InSector V V' B') (hE : InSector W W' E) (hE' : InSector W W' E') :
    Function.Bijective (sideBySide R (A ⊗ B) (A' ⊗ B') E E' ∘
      TensorProduct.map (sideBySide R A A' B B') .id) := by
  exact split_three R dualClosed_pair dualClosed_pair dualClosed_pair
    (line_separated R hR hLV sV)
    (separated_with_line R hR hL hLV hLW hVW sV sW) (inSector_iff.1 hA) (inSector_iff.1 hA')
    (inSector_iff.1 hB) (inSector_iff.1 hB') (inSector_iff.1 hE) (inSector_iff.1 hE')

/-- **With simple objects**, the statements together. Two strands whose sectors share only the vacuum
are separated, and a line that sees its own powers joins them. -/
theorem simple_strands_split (R : Type w) [CommRing R] [Linear R C] [MonoidalLinear R C]
    [Limits.HasKernels C] [Simple (𝟙_ C)] (hR : ∀ s : 𝟙_ C ⟶ 𝟙_ C, ∃ r : R, s = r • 𝟙 _)
    {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V'] [ExactPairing W W']
    (sV : SumsOfSimples (pair V V')) (sW : SumsOfSimples (pair W W')) :
    ((∀ ⦃X : C⦄, InSector V V' X → InSector W W' X → InSector (𝟙_ C) (𝟙_ C) X) →
      Separated R (pair V V') (pair W W')) ∧
    (IsIso (ε_ L L') →
      (∀ ⦃ℓ : C⦄, Words (pair L L') ℓ → Transparent L ℓ → Nonempty (ℓ ≅ 𝟙_ C)) →
      Independent L L' V V' → Independent L L' W W' → Independent V V' W W' →
      Separated R (pair L L') (pair V V') ∧
      Separated R (fun A => pair L L' A ∨ pair V V' A) (pair W W') ∧
      ∀ ⦃A A' B B' E E' : C⦄, InSector L L' A → InSector L L' A' → InSector V V' B →
        InSector V V' B' → InSector W W' E → InSector W W' E' →
        Function.Bijective (sideBySide R (A ⊗ B) (A' ⊗ B') E E' ∘
          TensorProduct.map (sideBySide R A A' B B') .id)) :=
  ⟨fun h => separated_of_vacuum_only R hR sV sW fun _ a b =>
      h (inSector_iff.2 a) (inSector_iff.2 b),
    fun _ hL hLV hLW hVW => ⟨line_separated R hR hLV sV,
      separated_with_line R hR hL hLV hLW hVW sV sW, fun _ _ _ _ _ _ hA hA' hB hB' hE hE' =>
      three_strands_split R hR hL hLV hLW hVW sV sW hA hA' hB hB' hE hE'⟩⟩

end Lines

end MathlibExt.StrandsSplit
