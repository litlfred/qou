import MathlibExt.ElementaryStrand

/-!
# Three strands that split

`SplitStrands`: a line `L`, a strand `V` of degree two and a strand `W` of degree three, the last two with
trivial determinant. All three are elementary, and
every process between the sectors passes through the vacuum in one way.

The consequences replace separate assumptions:

* `self_force`: the forces of `V` and of `W` on themselves are not zero;
* `line_powers`: no power of `L` is the vacuum, so charge is a whole number;
* `no_force_between`: a strand exerts no force on another sector;
* `shares_vacuum`: two sectors share only the vacuum.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.StrandsSplit

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.MugerCentre
open MathlibExt.ForceOfAStrand

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- If the second strand has only scalar endomorphisms, it meets the first sector by a phase. -/
theorem Separated.meets_by_phase' {S T : C → Prop} (h : Separated R S T) (hS : DualClosed S)
    (hT : DualClosed T) {W X : C} (hW : Generated T W) (hX : Generated S X)
    (e : OnlyScalars R W) : ∃ χ : X ⟶ X, doubleBraiding W X = W ◁ χ := by
  have key : ∃ χ : X ⟶ X, doubleBraiding X W = χ ▷ W := by
    obtain ⟨t, ht⟩ := ((separated_iff_split R hS hT).1 h hX hX hW hW).2 (doubleBraiding X W)
    rw [← ht]
    clear ht
    induction t with
    | tmul f g =>
      obtain ⟨r, rfl⟩ := e g
      exact ⟨r • f, by simp [tensorHom_def]⟩
    | add a b ha hb =>
      obtain ⟨χ, hχ⟩ := ha
      obtain ⟨χ', hχ'⟩ := hb
      exact ⟨χ + χ', by rw [map_add, hχ, hχ', MonoidalPreadditive.add_whiskerRight]⟩
  obtain ⟨χ, hχ⟩ := key
  refine ⟨χ, ?_⟩
  have c : doubleBraiding W X ≫ (β_ W X).hom = (β_ W X).hom ≫ doubleBraiding X W := by
    simp [doubleBraiding]
  rw [← cancel_mono (β_ W X).hom, c, hχ]
  simp

/-- A strand and its dual. -/
def strand (Y D : C) : C → Prop := fun A => A = Y ∨ A = D

/-- **Three strands that split.** -/
structure SplitStrands (a b : R) (L L' V V' W W' : C) [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] : Prop where
  line : IsLine L
  two : HasTrivialDet a V 2
  three : HasTrivialDet b W 3
  elementary : Elementary R L ∧ Elementary R V ∧ Elementary R W
  split_line_two : Separated R (strand L L') (strand V V')
  split_three : Separated R (fun A => strand L L' A ∨ strand V V' A) (strand W W')

namespace SplitStrands

variable {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V'] [ExactPairing W W']
variable (h : SplitStrands a b L L' V V' W W')
include h

/-- **The weak and the strong force are not zero.** -/
theorem self_force (cV : Carrier V V') (cW : Carrier W W') : force cV V ≠ 0 ∧ force cW W ≠ 0 := by
  obtain ⟨E, ⟨i⟩⟩ := h.two.det
  obtain ⟨F, ⟨j⟩⟩ := h.three.det
  have := volume_epi (D := V') E i
  have := volume_epi (D := W') F j
  exact ⟨fun e => acts_on_itself h.elementary.2.1 two_pos (E.π ≫ i.hom)
      ((force_eq_zero_iff cV V).1 e),
    fun e => acts_on_itself h.elementary.2.2 three_pos (F.π ≫ j.hom)
      ((force_eq_zero_iff cW W).1 e)⟩

/-- **Charge is a whole number**: no power of `L` is the vacuum. -/
theorem line_powers {n : ℕ} (hn : 0 < n) : IsEmpty (copies L n ≅ 𝟙_ C) := by
  refine ⟨fun i => ?_⟩
  obtain ⟨D, _, _⟩ := h.line
  have : Epi (L ◁ i.hom) := inferInstance
  exact acts_on_itself h.elementary.1 hn i.hom (line_meets_by_phase L D L)

theorem closed : DualClosed (strand L L') ∧ DualClosed (strand V V') ∧ DualClosed (strand W W') ∧
    DualClosed (fun A => strand L L' A ∨ strand V V' A) := by
  have l : DualClosed (strand L L') := dualClosed_pair
  have v : DualClosed (strand V V') := dualClosed_pair
  refine ⟨l, v, dualClosed_pair, ?_⟩
  rintro A (x | x)
  · obtain ⟨D, d, e⟩ := l x; exact ⟨D, .inl d, e⟩
  · obtain ⟨D, d, e⟩ := v x; exact ⟨D, .inr d, e⟩

/-- **No force between the sectors.** -/
theorem no_force_between (cV : Carrier V V') (cW : Carrier W W') {X : C} :
    (InSector W W' X → force cV X = 0) ∧ (InSector V V' X → force cW X = 0) ∧
      (InSector L L' X → force cV X = 0 ∧ force cW X = 0) := by
  obtain ⟨l, v, w, lv⟩ := h.closed
  have inl {A : C} (x : InSector L L' A) : Generated (fun A => strand L L' A ∨ strand V V' A) A :=
    Generated.mono (fun _ => .inl) (inSector_iff.1 x)
  have inr {A : C} (x : InSector V V' A) : Generated (fun A => strand L L' A ∨ strand V V' A) A :=
    Generated.mono (fun _ => .inr) (inSector_iff.1 x)
  exact ⟨fun x => (force_eq_zero_iff cV X).2 (h.split_three.meets_by_phase R lv w (inr .strand)
      (inSector_iff.1 x) h.elementary.2.1.1),
    fun x => (force_eq_zero_iff cW X).2 (h.split_three.meets_by_phase' lv w (.gen (.inl rfl))
      (inr x) h.elementary.2.2.1),
    fun x => ⟨(force_eq_zero_iff cV X).2 (h.split_line_two.meets_by_phase' l v (.gen (.inl rfl))
        (inSector_iff.1 x) h.elementary.2.1.1),
      (force_eq_zero_iff cW X).2 (h.split_three.meets_by_phase' lv w (.gen (.inl rfl))
        (inl x) h.elementary.2.2.1)⟩⟩

/-- **The sectors share only the vacuum.** -/
theorem shares_vacuum [Limits.HasBinaryBiproducts C] {X : C} :
    (InSector L L' X → InSector V V' X → InSector (𝟙_ C) (𝟙_ C) X) ∧
      (Generated (fun A => strand L L' A ∨ strand V V' A) X → InSector W W' X →
        InSector (𝟙_ C) (𝟙_ C) X) :=
  ⟨fun x y => h.split_line_two.vacuum_only R (inSector_iff.1 x) (inSector_iff.1 y),
    fun x y => h.split_three.vacuum_only R x (inSector_iff.1 y)⟩

end SplitStrands

end MathlibExt.StrandsSplit
