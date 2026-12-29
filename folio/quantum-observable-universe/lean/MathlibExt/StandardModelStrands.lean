import MathlibExt.StrandsSplit

/-!
# Three strands that split

`SplitStrands`: a line `L`, a strand `V` of degree two and a strand `W` of degree three, the last two with
trivial determinant. All three have only scalar endomorphisms, no turn of a strand around itself has finite order, and
every process between the sectors passes through the vacuum in one way.

The consequences replace separate assumptions:

* `self_force`: the forces of `V` and of `W` on themselves are not zero;
* `line_powers`: no power of `L` is the vacuum, so charge is a whole number;
* `no_force_between`: a strand exerts no force on another sector;
* `shares_vacuum`: two sectors share only the vacuum.
-/

set_option autoImplicit false

namespace MathlibExt.StrandsSplit

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.MugerCentre
open MathlibExt.ForceOfAStrand

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- Only the scalars are endomorphisms. -/
def OnlyScalars (R : Type w) [CommRing R] [Linear R C] (Y : C) : Prop :=
  ∀ f : Y ⟶ Y, ∃ r : R, f = r • 𝟙 Y

/-- `n` full turns of `Y` around itself. -/
def turns (Y : C) : ℕ → (Y ⊗ Y ⟶ Y ⊗ Y)
  | 0 => 𝟙 _
  | n + 1 => turns Y n ≫ doubleBraiding Y Y

/-- **No turn of finite order.** -/
def NoFiniteTurn (Y : C) : Prop := ∀ n : ℕ, 0 < n → turns Y n ≠ 𝟙 _

theorem turns_scalar {Y : C} {r : R} (h : doubleBraiding Y Y = r • 𝟙 _) (n : ℕ) :
    turns Y n = r ^ n • 𝟙 _ := by
  induction n with
  | zero => simp [turns]
  | succ n ih => rw [turns, ih, h]; simp [smul_smul, pow_succ, mul_comm]

theorem doubleBraiding_copies {Y : C} {r : R} (h : doubleBraiding Y Y = r • 𝟙 _) (n : ℕ) :
    doubleBraiding Y (copies Y n) = r ^ n • 𝟙 _ := by
  induction n with
  | zero => simpa using doubleBraiding_unit Y
  | succ n ih => rw [pow_succ']; exact scalar_tensor h ih

/-- **A strand with a volume form acts on itself** if it has only scalar endomorphisms and no turn of
finite order. -/
theorem acts_of_noFiniteTurn {Y : C} (s : OnlyScalars R Y) (t : NoFiniteTurn Y) {n : ℕ} (hn : 0 < n)
    (π : copies Y n ⟶ 𝟙_ C) [Epi (Y ◁ π)] : ¬ ∃ χ : Y ⟶ Y, doubleBraiding Y Y = Y ◁ χ := by
  rintro ⟨χ, h⟩
  obtain ⟨r, rfl⟩ := s χ
  have h' : doubleBraiding Y Y = r • 𝟙 _ := by rw [h]; simp
  have e : r ^ n • 𝟙 Y = 𝟙 Y := scalar_of_volume (doubleBraiding_copies h' n) π
  apply t n hn
  rw [turns_scalar h']
  have := congrArg (· ▷ Y) e
  simpa using this

/-- The volume form of a strand with trivial determinant stays epi after `Y ◁ -`. -/
theorem volume_epi {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ} (E : ExteriorPower c Y k)
    (i : E.obj ≅ 𝟙_ C) : Epi (Y ◁ (E.π ≫ i.hom)) := by
  let _ : ExactPairing D Y := exactPairing_swap Y D
  have : Epi E.π := ⟨fun g h e => E.uniq g h e⟩
  have := Functor.preservesEpimorphisms_of_adjunction (tensorLeftAdjunction D Y)
  exact inferInstanceAs (Epi ((tensorLeft Y).map (E.π ≫ i.hom)))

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
  scalars : OnlyScalars R L ∧ OnlyScalars R V ∧ OnlyScalars R W
  turn : NoFiniteTurn L ∧ NoFiniteTurn V ∧ NoFiniteTurn W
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
  exact ⟨fun e => acts_of_noFiniteTurn h.scalars.2.1 h.turn.2.1 two_pos (E.π ≫ i.hom)
      ((force_eq_zero_iff cV V).1 e),
    fun e => acts_of_noFiniteTurn h.scalars.2.2 h.turn.2.2 three_pos (F.π ≫ j.hom)
      ((force_eq_zero_iff cW W).1 e)⟩

/-- **Charge is a whole number**: no power of `L` is the vacuum. -/
theorem line_powers {n : ℕ} (hn : 0 < n) : IsEmpty (copies L n ≅ 𝟙_ C) := by
  refine ⟨fun i => ?_⟩
  obtain ⟨D, _, _⟩ := h.line
  have : Epi (L ◁ i.hom) := inferInstance
  exact acts_of_noFiniteTurn h.scalars.1 h.turn.1 hn i.hom (line_meets_by_phase L D L)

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
      (inSector_iff.1 x) h.scalars.2.1),
    fun x => (force_eq_zero_iff cW X).2 (h.split_three.meets_by_phase' lv w (.gen (.inl rfl))
      (inr x) h.scalars.2.2),
    fun x => ⟨(force_eq_zero_iff cV X).2 (h.split_line_two.meets_by_phase' l v (.gen (.inl rfl))
        (inSector_iff.1 x) h.scalars.2.1),
      (force_eq_zero_iff cW X).2 (h.split_three.meets_by_phase' lv w (.gen (.inl rfl))
        (inl x) h.scalars.2.2)⟩⟩

/-- **The sectors share only the vacuum.** -/
theorem shares_vacuum [Limits.HasBinaryBiproducts C] {X : C} :
    (InSector L L' X → InSector V V' X → InSector (𝟙_ C) (𝟙_ C) X) ∧
      (Generated (fun A => strand L L' A ∨ strand V V' A) X → InSector W W' X →
        InSector (𝟙_ C) (𝟙_ C) X) :=
  ⟨fun x y => h.split_line_two.vacuum_only R (inSector_iff.1 x) (inSector_iff.1 y),
    fun x y => h.split_three.vacuum_only R x (inSector_iff.1 y)⟩

end SplitStrands

end MathlibExt.StrandsSplit
