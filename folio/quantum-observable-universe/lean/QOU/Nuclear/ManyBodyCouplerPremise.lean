import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic

/-!
# The many-body coupler as one exact premise

The binding of a set of nucleons `X` is written through its *cell terms*: one value `u Y` for every
subset `Y ⊆ X` with at least two members, and `B X = Σ_{Y ⊆ X, |Y| ≥ 2} u Y`. Every cost on finite
sets has exactly one such expansion (`cellTerms_unique`), so the expansion itself assumes nothing.

The premise, `CellLocalCoupler`, says two things and no more:

* **locality:** a cell term vanishes unless its nucleons form a cell of the contact complex
  (`isCell`, e.g. a bond, a face, a tetrahedron or an octahedron of the packing);
* **covariance:** cells of the same type (`cellType`, shape and isospin content) carry the same term.

It is a hypothesis class with no instance and no numerical value. What follows and what stays free:

* `pairwise_of_no_higher`: with no cell of three or more nucleons, the binding is the sum of its bond
  terms. This is the bond-count situation of the production row.
* `triple_eq`: for three nucleons, `B {a,b,c}` is the three bond terms plus the one connected
  three-body term `u {a,b,c}`.
* `connected_term_free`: changing the three-body term by any `r` leaves every pair binding unchanged and
  moves `B {a,b,c}` by exactly `r`. So bond data never fix the connected parts: their values are
  what the premise leaves free.

Over every commutative ring; no field, division or real number.
-/

namespace QOU.Nuclear.ManyBodyCouplerPremise

open Finset

variable {R : Type*} [CommRing R] {N : Type*} [DecidableEq N]

/-- The binding defined by cell terms `u`: the sum over subsets with at least two members. -/
def binding (u : Finset N → R) (X : Finset N) : R :=
  ∑ Y ∈ X.powerset.filter (fun Y => 2 ≤ Y.card), u Y

/-- **The premise.** Cell terms vanish off the cells of the contact complex and depend only on the
cell type. No instance is given and no value is fixed. -/
class CellLocalCoupler (R : Type*) [CommRing R] (N : Type*) (isCell : Finset N → Prop)
    (T : Type*) (cellType : Finset N → T) where
  /-- one term per cell type -/
  term : T → R
  /-- the cell terms -/
  u : Finset N → R
  /-- locality -/
  local_ : ∀ Y, ¬ isCell Y → u Y = 0
  /-- covariance -/
  covariant : ∀ Y, isCell Y → u Y = term (cellType Y)

/-- Splitting off the top set: `B X = u X + Σ_{proper subsets}` when `|X| ≥ 2`. -/
theorem binding_eq_top_add (u : Finset N → R) {X : Finset N} (hX : 2 ≤ X.card) :
    binding u X = u X + ∑ Y ∈ (X.powerset.filter (fun Y => 2 ≤ Y.card)).erase X, u Y := by
  unfold binding
  rw [add_sum_erase _ _ (mem_filter.2 ⟨mem_powerset_self X, hX⟩)]

/-- **Uniqueness of the cell expansion.** Two families of cell terms with the same binding on every
set agree on every set with at least two members. -/
theorem cellTerms_unique (u v : Finset N → R) (h : ∀ X, binding u X = binding v X) :
    ∀ X : Finset N, 2 ≤ X.card → u X = v X := by
  intro X
  induction X using Finset.strongInduction with
  | H X ih =>
    intro hX
    have hu := binding_eq_top_add u hX
    have hv := binding_eq_top_add v hX
    have hs : ∑ Y ∈ (X.powerset.filter (fun Y => 2 ≤ Y.card)).erase X, u Y
        = ∑ Y ∈ (X.powerset.filter (fun Y => 2 ≤ Y.card)).erase X, v Y := by
      refine sum_congr rfl (fun Y hY => ?_)
      obtain ⟨hne, hYf⟩ := mem_erase.1 hY
      obtain ⟨hsub, h2⟩ := mem_filter.1 hYf
      exact ih Y (Finset.ssubset_iff_subset_ne.2 ⟨mem_powerset.1 hsub, hne⟩) h2
    have := h X
    rw [hu, hv, hs] at this
    exact add_right_cancel this

omit [DecidableEq N] in
/-- **Bond count.** If no cell term of three or more nucleons is nonzero, the binding is the sum of
the bond terms. -/
theorem pairwise_of_no_higher (u : Finset N → R) (h3 : ∀ Y : Finset N, 3 ≤ Y.card → u Y = 0)
    (X : Finset N) :
    binding u X = ∑ Y ∈ X.powerset.filter (fun Y => Y.card = 2), u Y := by
  unfold binding
  rw [← sum_filter_add_sum_filter_not (X.powerset.filter (fun Y => 2 ≤ Y.card))
    (fun Y => Y.card = 2)]
  have h0 : ∑ Y ∈ (X.powerset.filter (fun Y => 2 ≤ Y.card)).filter (fun Y => ¬ Y.card = 2), u Y
      = 0 := by
    refine sum_eq_zero (fun Y hY => h3 Y ?_)
    obtain ⟨hYf, hne⟩ := mem_filter.1 hY
    have h2 := (mem_filter.1 hYf).2
    omega
  rw [h0, add_zero, filter_filter]
  congr 1
  ext Y
  simp only [mem_filter]
  constructor
  · rintro ⟨h1, _, h2⟩; exact ⟨h1, h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by omega, h2⟩

/-- **Three nucleons.** The binding is the three bond terms plus the connected three-body term. -/
theorem triple_eq (u : Finset N → R) {a b c : N} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    binding u {a, b, c} = u {a, b} + u {a, c} + u {b, c} + u {a, b, c} := by
  unfold binding
  have hP : (({a, b, c} : Finset N).powerset.filter (fun Y => 2 ≤ Y.card))
      = {{a, b}, {a, c}, {b, c}, {a, b, c}} := by
    ext Y
    simp only [mem_filter, mem_powerset, mem_insert, mem_singleton]
    constructor
    · rintro ⟨hY, h2⟩
      have hsub : Y ⊆ {a, b, c} := hY
      by_cases ha : a ∈ Y <;> by_cases hb : b ∈ Y <;> by_cases hc : c ∈ Y
      · right; right; right
        exact Subset.antisymm hsub (by intro x hx; simp at hx; rcases hx with rfl | rfl | rfl <;> assumption)
      · left; refine Subset.antisymm (fun x hx => ?_) (by intro x hx; simp at hx; rcases hx with rfl | rfl <;> assumption)
        have := hsub hx; simp at this; rcases this with rfl | rfl | rfl <;> simp_all
      · right; left; refine Subset.antisymm (fun x hx => ?_) (by intro x hx; simp at hx; rcases hx with rfl | rfl <;> assumption)
        have := hsub hx; simp at this; rcases this with rfl | rfl | rfl <;> simp_all
      · exfalso
        have : Y ⊆ {a} := fun x hx => by have := hsub hx; simp at this; rcases this with rfl | rfl | rfl <;> simp_all
        have := card_le_card this; simp at this; omega
      · right; right; left; refine Subset.antisymm (fun x hx => ?_) (by intro x hx; simp at hx; rcases hx with rfl | rfl <;> assumption)
        have := hsub hx; simp at this; rcases this with rfl | rfl | rfl <;> simp_all
      · exfalso
        have : Y ⊆ {b} := fun x hx => by have := hsub hx; simp at this; rcases this with rfl | rfl | rfl <;> simp_all
        have := card_le_card this; simp at this; omega
      · exfalso
        have : Y ⊆ {c} := fun x hx => by have := hsub hx; simp at this; rcases this with rfl | rfl | rfl <;> simp_all
        have := card_le_card this; simp at this; omega
      · exfalso
        have : Y = ∅ := eq_empty_of_forall_notMem fun x hx => by
          have := hsub hx; simp at this; rcases this with rfl | rfl | rfl <;> simp_all
        subst this; simp at h2
    · rintro (rfl | rfl | rfl | rfl)
      · exact ⟨by intro x; simp; tauto, by rw [card_pair hab]⟩
      · exact ⟨by intro x; simp; tauto, by rw [card_pair hac]⟩
      · exact ⟨by intro x; simp; tauto, by rw [card_pair hbc]⟩
      · exact ⟨subset_refl _, by rw [card_insert_of_notMem (by simp [hab, hac]), card_pair hbc]; omega⟩
  rw [hP]
  have n1 : ({a, b} : Finset N) ≠ {a, c} := fun h => hbc (by
    have : b ∈ ({a, c} : Finset N) := h ▸ (by simp); simp at this; rcases this with h' | h'
    · exact absurd h'.symm hab
    · exact h')
  have n2 : ({a, b} : Finset N) ≠ {b, c} := fun h => hac (by
    have : a ∈ ({b, c} : Finset N) := h ▸ (by simp); simp at this; rcases this with h' | h'
    · exact absurd h' hab
    · exact h')
  have n3 : ({a, c} : Finset N) ≠ {b, c} := fun h => hab (by
    have : a ∈ ({b, c} : Finset N) := h ▸ (by simp); simp at this; rcases this with h' | h'
    · exact h'
    · exact absurd h' hac)
  have m1 : ({a, b} : Finset N) ≠ {a, b, c} := fun h => by
    have := congrArg card h; rw [card_pair hab, card_insert_of_notMem (by simp [hab, hac]),
      card_pair hbc] at this; omega
  have m2 : ({a, c} : Finset N) ≠ {a, b, c} := fun h => by
    have := congrArg card h; rw [card_pair hac, card_insert_of_notMem (by simp [hab, hac]),
      card_pair hbc] at this; omega
  have m3 : ({b, c} : Finset N) ≠ {a, b, c} := fun h => by
    have := congrArg card h; rw [card_pair hbc, card_insert_of_notMem (by simp [hab, hac]),
      card_pair hbc] at this; omega
  rw [sum_insert (by simp [n1, n2, m1]), sum_insert (by simp [n3, m2]),
    sum_insert (by simp [m3]), sum_singleton]
  ring

/-- **The connected part is free.** Shifting the three-body term by `r` leaves the binding of every
set with at most two members unchanged and moves `B {a,b,c}` by exactly `r`. -/
theorem connected_term_free (u : Finset N → R) (r : R) {a b c : N} (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) :
    let u' : Finset N → R := fun Y => if Y = {a, b, c} then u Y + r else u Y
    (∀ X : Finset N, X.card ≤ 2 → binding u' X = binding u X) ∧
      binding u' {a, b, c} = binding u {a, b, c} + r := by
  intro u'
  have h3 : ({a, b, c} : Finset N).card = 3 := by
    rw [card_insert_of_notMem (by simp [hab, hac]), card_pair hbc]
  refine ⟨fun X hX => sum_congr rfl (fun Y hY => ?_), ?_⟩
  · have : Y ≠ {a, b, c} := fun h => by
      have := card_le_card (mem_powerset.1 (mem_filter.1 hY).1); rw [h, h3] at this; omega
    simp [u', this]
  · rw [triple_eq u' hab hac hbc, triple_eq u hab hac hbc]
    have e1 : ({a, b} : Finset N) ≠ {a, b, c} := fun h => by
      have := congrArg card h; rw [card_pair hab, h3] at this; omega
    have e2 : ({a, c} : Finset N) ≠ {a, b, c} := fun h => by
      have := congrArg card h; rw [card_pair hac, h3] at this; omega
    have e3 : ({b, c} : Finset N) ≠ {a, b, c} := fun h => by
      have := congrArg card h; rw [card_pair hbc, h3] at this; omega
    simp only [u', if_neg e1, if_neg e2, if_neg e3, if_pos rfl]
    ring

end QOU.Nuclear.ManyBodyCouplerPremise
