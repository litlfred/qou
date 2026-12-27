import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Prod
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The bond graph of a nucleus is not determined by the postulates on hand

Bean `qou-v0yw`: which pairs of nucleons are bonded? Three candidate sources are tested.

1. **Symmetric data.** The shape, the trace and the energy of a nucleus do not change when like nucleons
   are exchanged. A bond weight computed from such data has the same symmetry, and then all pairs of one
   kind have one weight (`weight_const`, `weight_const_two_kinds`). So a graph from such data has all
   pairs of a kind or none (`graph_all_or_none`), and is never a graph of bounded valence with a bond
   between two of many like nucleons (`degree_of_invariant`).
2. **At most three bonds for each nucleon, and as many bonds as possible.** For six nucleons the prism
   and the graph `K₃,₃` both have the greatest number, nine, and they differ in the number of
   triangles (`valence_tie`).
3. **Touching places in the packed network, and as many contacts as possible.** For five nucleons the
   greatest number is eight (`no_nine_contacts`), and two different clusters have it (`contact_tie`),
   with four and with five triangles.

In 2 and 3 the number of bonds is determined, but not the number of triangles. So an energy that
only counts equal bonds is well defined, and an energy with a term for triples is not.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondGraphUndetermined

/-! ### 1. Symmetric data -/

section Symmetric

variable {V X : Type*} [DecidableEq V]

/-- A weight on ordered pairs that does not change under any exchange of two nucleons of one kind. -/
def KindInvariant {K : Type*} (kind : V → K) (w : V → V → X) : Prop :=
  ∀ a b, kind a = kind b → ∀ i j, w (Equiv.swap a b i) (Equiv.swap a b j) = w i j

/-- **Pairs of the same two kinds have the same weight.** -/
theorem weight_const_two_kinds {K : Type*} {kind : V → K} {w : V → V → X} (h : KindInvariant kind w)
    {i j k l : V} (hij : i ≠ j) (hkl : k ≠ l) (hi : kind i = kind k) (hj : kind j = kind l) :
    w i j = w k l := by
  have e1 := h i k hi i j
  rw [Equiv.swap_apply_left] at e1
  set j' := Equiv.swap i k j with hj'
  have hk : j' ≠ k := by
    intro e
    have : Equiv.swap i k j = Equiv.swap i k i := by rw [Equiv.swap_apply_left]; exact e
    exact hij ((Equiv.swap i k).injective this).symm
  have hkind : kind j' = kind l := by
    rw [hj']
    by_cases h1 : j = i
    · exact absurd h1.symm hij
    by_cases h2 : j = k
    · rw [h2, Equiv.swap_apply_right, hi, ← h2, hj]
    · rw [Equiv.swap_apply_of_ne_of_ne h1 h2, hj]
  have e2 := h j' l hkind k j'
  rw [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hk.symm hkl] at e2
  exact e1.symm.trans e2.symm

/-- If all nucleons are alike, the weight is one constant. -/
theorem weight_const {w : V → V → X} (h : KindInvariant (fun _ : V => ()) w) {i j k l : V}
    (hij : i ≠ j) (hkl : k ≠ l) : w i j = w k l :=
  weight_const_two_kinds h hij hkl rfl rfl

/-- **A graph from symmetric data joins all pairs, or none.** -/
theorem graph_all_or_none {adj : V → V → Prop} (h : KindInvariant (fun _ : V => ()) adj) :
    (∀ i j, i ≠ j → adj i j) ∨ (∀ i j, i ≠ j → ¬ adj i j) := by
  by_cases e : ∃ i j, i ≠ j ∧ adj i j
  · obtain ⟨i, j, hij, a⟩ := e
    exact Or.inl fun k l hkl => (weight_const h hij hkl) ▸ a
  · exact Or.inr fun i j hij a => e ⟨i, j, hij, a⟩

/-- With kinds, one bond from `i` to `j` gives a bond from `i` to every nucleon of the kind of `j`. So
the valence of `i` is at least the number of these, less one for `i` itself. -/
theorem degree_of_invariant [Fintype V] {K : Type*} [DecidableEq K] {kind : V → K} {adj : V → V → Prop}
    [∀ i, DecidablePred (adj i)] (h : KindInvariant kind adj) {i j : V} (hij : i ≠ j) (a : adj i j) :
    ((Finset.univ.filter fun l => kind l = kind j).erase i).card
      ≤ (Finset.univ.filter (adj i)).card := by
  refine Finset.card_le_card fun l hl => ?_
  obtain ⟨hli, hl⟩ := Finset.mem_erase.mp hl
  have hk := (Finset.mem_filter.mp hl).2
  exact Finset.mem_filter.mpr
    ⟨Finset.mem_univ _, (weight_const_two_kinds h hij hli.symm rfl hk.symm) ▸ a⟩

/-- The sum of a weight that has one value for all pairs is that value times the number of pairs. So of
all weights only the total count is left, over any commutative ring. -/
theorem sum_of_invariant {R : Type*} [CommRing R] [Fintype V] {w : V → V → R}
    (h : KindInvariant (fun _ : V => ()) w) {i j : V} (hij : i ≠ j) :
    ∑ k, ∑ l ∈ Finset.univ.erase k, w k l
      = Fintype.card V * ((Fintype.card V - 1 : ℕ) : R) * w i j := by
  have e : ∀ k : V, ∑ l ∈ Finset.univ.erase k, w k l = ((Fintype.card V - 1 : ℕ) : R) * w i j := by
    intro k
    rw [Finset.sum_congr rfl fun l hl => weight_const h (Finset.ne_of_mem_erase hl).symm hij,
      Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ k), Finset.card_univ, nsmul_eq_mul]
  rw [Finset.sum_congr rfl fun k _ => e k, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  ring

end Symmetric

/-! ### Counting bonds and triangles -/

/-- Ordered bonds: twice the number of bonds. -/
def bonds2 {n : ℕ} (g : Fin n → Fin n → Bool) : ℕ :=
  (Finset.univ.filter fun p : Fin n × Fin n => g p.1 p.2).card

/-- Triangles, with their corners in increasing order. -/
def triangles {n : ℕ} (g : Fin n → Fin n → Bool) : ℕ :=
  (Finset.univ.filter fun p : Fin n × Fin n × Fin n =>
    (p.1 < p.2.1 ∧ p.2.1 < p.2.2) ∧ (g p.1 p.2.1 ∧ g p.2.1 p.2.2 ∧ g p.1 p.2.2)).card

/-- Bonds at one nucleon. -/
def valence {n : ℕ} (g : Fin n → Fin n → Bool) (i : Fin n) : ℕ := (Finset.univ.filter fun j => g i j).card

/-! ### 2. Three bonds for each nucleon -/

/-- Two triangles `0 2 4` and `1 3 5`, joined corner to corner. -/
def prism (i j : Fin 6) : Bool := i ≠ j && (i.val % 2 == j.val % 2 || i.val / 2 == j.val / 2)

/-- Every even nucleon joined to every odd one. -/
def k33 (i j : Fin 6) : Bool := i.val % 2 != j.val % 2

/-- **Six nucleons with three bonds each: two graphs.** Nine bonds in both, which is the greatest number
at valence three; two triangles in one and none in the other. -/
theorem valence_tie :
    (∀ i, valence prism i = 3) ∧ (∀ i, valence k33 i = 3) ∧ bonds2 prism = 18 ∧ bonds2 k33 = 18
      ∧ triangles prism = 2 ∧ triangles k33 = 0 := by decide

/-! ### 3. Touching places in the packed network -/

/-- A place, three integers with even sum, and the square of the distance of two places. -/
abbrev Place := ℤ × ℤ × ℤ

def dist2 (a b : Place) : ℤ := (a.1 - b.1) ^ 2 + (a.2.1 - b.2.1) ^ 2 + (a.2.2 - b.2.2) ^ 2

/-- The twelve places that touch the origin. -/
def around : List Place :=
  [(1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0), (1, 0, 1), (1, 0, -1), (-1, 0, 1), (-1, 0, -1),
    (0, 1, 1), (0, 1, -1), (0, -1, 1), (0, -1, -1)]

theorem mem_around {x : Place} (h : dist2 (0, 0, 0) x = 2) : x ∈ around := by
  obtain ⟨a, b, c⟩ := x
  simp only [dist2, zero_sub, neg_sq] at h
  have ha : a ^ 2 ≤ 2 := by nlinarith [sq_nonneg b, sq_nonneg c]
  have hb : b ^ 2 ≤ 2 := by nlinarith [sq_nonneg a, sq_nonneg c]
  have hc : c ^ 2 ≤ 2 := by nlinarith [sq_nonneg a, sq_nonneg b]
  have a1 : -1 ≤ a := by nlinarith
  have a2 : a ≤ 1 := by nlinarith
  have b1 : -1 ≤ b := by nlinarith
  have b2 : b ≤ 1 := by nlinarith
  have c1 : -1 ≤ c := by nlinarith
  have c2 : c ≤ 1 := by nlinarith
  interval_cases a <;> interval_cases b <;> interval_cases c <;> first | (exfalso; revert h; decide) | decide

/-- Three places that touch one another have only one place that touches all three. -/
theorem fourth_unique_at_origin : ∀ a ∈ around, ∀ b ∈ around, dist2 a b = 2 → ∀ d ∈ around,
    dist2 a d = 2 → dist2 b d = 2 → ∀ e ∈ around, dist2 a e = 2 → dist2 b e = 2 → d = e := by decide

/-- Move a place so that `o` becomes the origin. -/
def shift (o x : Place) : Place := (x.1 - o.1, x.2.1 - o.2.1, x.2.2 - o.2.2)

theorem dist2_shift (o x y : Place) : dist2 (shift o x) (shift o y) = dist2 x y := by
  simp only [dist2, shift]; ring

/-- **Five nucleons in the packed network never have nine contacts.** Nine or ten contacts among five
places leave at most one pair that does not touch; the other three then touch both of the pair. -/
theorem no_nine_contacts {a b c d e : Place} (hab : dist2 a b = 2) (hac : dist2 a c = 2)
    (hbc : dist2 b c = 2) (had : dist2 a d = 2) (hbd : dist2 b d = 2) (hcd : dist2 c d = 2)
    (hae : dist2 a e = 2) (hbe : dist2 b e = 2) (hce : dist2 c e = 2) : d = e := by
  have s : ∀ x, dist2 a x = 2 → shift a x ∈ around := fun x hx => mem_around (by
    rw [← hx, ← dist2_shift a a x]; simp [shift])
  have := fourth_unique_at_origin _ (s b hab) _ (s c hac) (by rwa [dist2_shift]) _ (s d had)
    (by rwa [dist2_shift]) (by rwa [dist2_shift]) _ (s e hae) (by rwa [dist2_shift])
    (by rwa [dist2_shift])
  obtain ⟨d1, d2, d3⟩ := d
  obtain ⟨e1, e2, e3⟩ := e
  simp only [shift, Prod.mk.injEq] at this ⊢
  omega

/-- Contacts of a list of places. -/
def contact {n : ℕ} (x : Fin n → Place) (i j : Fin n) : Bool := dist2 (x i) (x j) == 2

/-- A square of four places and a place below it. -/
def pyramid : Fin 5 → Place := fun i =>
  [(1, 0, 1), (0, 1, 1), (-1, 0, 1), (0, -1, 1), (0, 0, 0)].getD i.val (0, 0, 0)

/-- Four places that all touch, and a fifth that touches two of them. -/
def tetrahedronPlus : Fin 5 → Place := fun i =>
  [(0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1), (1, 0, -1)].getD i.val (0, 0, 0)

/-- **Five nucleons with eight contacts, the greatest number: two graphs,** with four and five
triangles. -/
theorem contact_tie :
    bonds2 (contact pyramid) = 16 ∧ bonds2 (contact tetrahedronPlus) = 16
      ∧ triangles (contact pyramid) = 4 ∧ triangles (contact tetrahedronPlus) = 5 := by decide

#print axioms weight_const_two_kinds
#print axioms degree_of_invariant
#print axioms sum_of_invariant
#print axioms valence_tie
#print axioms no_nine_contacts
#print axioms contact_tie
end QOU.Nuclear.BondGraphUndetermined
