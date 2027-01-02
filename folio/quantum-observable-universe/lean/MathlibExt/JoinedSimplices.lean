import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.NatAntidiagonal
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Sigma
import Mathlib.Tactic.Ring
import Mathlib.Tactic.IntervalCases

/-!
# The edges of simplices joined along a common face

`F` is a finite set of corners, the common face, and `T` is a set of tips. For every tip `v` there is one simplex with the corners
`F ∪ {v}`, and `joined F T` is the set of all edges of these simplices.

* `joined_eq`: an edge of the corners `F ∪ T` is missing exactly when both ends are tips.
* `card_joined_add`: so `C(|T|, 2)` edges are missing out of `C(|F| + |T|, 2)`.
* `one_missing_iff`: exactly one edge is missing if and only if there are two tips.
* `card_letters`, `card_joined_strand`: the letters of any finite family of degrees `d i`, with the letters of one member as tips.
-/

namespace MathlibExt.JoinedSimplices

open Finset

variable {α : Type*} [DecidableEq α]

/-- The edges of the simplices with the corners `F ∪ {v}`, for `v ∈ T`. -/
def joined (F T : Finset α) : Finset (Finset α) := T.biUnion fun v => (insert v F).powersetCard 2

theorem joined_eq {F T : Finset α} (hT : T.Nonempty) (h : Disjoint F T) :
    joined F T = (F ∪ T).powersetCard 2 \ T.powersetCard 2 := by
  ext e
  simp only [joined, mem_biUnion, mem_powersetCard, mem_sdiff, not_and]
  constructor
  · rintro ⟨v, hv, he, hc⟩
    refine ⟨⟨he.trans (insert_subset (mem_union_right _ hv) subset_union_left), hc⟩, fun hs _ => ?_⟩
    have : e ⊆ {v} := fun x hx => by
      rcases mem_insert.mp (he hx) with rfl | hF
      · exact mem_singleton_self _
      · exact absurd (hs hx) (disjoint_left.mp h hF)
    have := card_le_card this
    rw [card_singleton] at this; omega
  · rintro ⟨⟨he, hc⟩, hn⟩
    obtain ⟨x, hx, hxT⟩ := not_subset.mp fun hs => hn hs hc
    have hxF : x ∈ F := (mem_union.mp (he hx)).resolve_right hxT
    obtain ⟨y, hy⟩ := card_eq_one.mp (by rw [card_erase_of_mem hx, hc] : (e.erase x).card = 1)
    have hey : e = insert x {y} := by rw [← hy, insert_erase hx]
    have hyu : y ∈ F ∪ T := he (by rw [hey]; simp)
    obtain ⟨v, hv, hyv⟩ : ∃ v ∈ T, y ∈ insert v F := by
      rcases mem_union.mp hyu with hF | hT'
      · obtain ⟨v, hv⟩ := hT; exact ⟨v, hv, mem_insert_of_mem hF⟩
      · exact ⟨y, hT', mem_insert_self _ _⟩
    exact ⟨v, hv, by rw [hey]; exact insert_subset (mem_insert_of_mem hxF) (singleton_subset_iff.mpr hyv), hc⟩

theorem card_joined_add {F T : Finset α} (hT : T.Nonempty) (h : Disjoint F T) :
    (joined F T).card + T.card.choose 2 = (F.card + T.card).choose 2 := by
  rw [joined_eq hT h, ← card_powersetCard 2 T, card_sdiff_add_card_eq_card (powersetCard_mono subset_union_right),
    card_powersetCard, card_union_of_disjoint h]

/-- Inside the face, between face and tips, and nothing between the tips. -/
theorem card_joined {F T : Finset α} (hT : T.Nonempty) (h : Disjoint F T) :
    (joined F T).card = F.card.choose 2 + F.card * T.card := by
  have h1 := card_joined_add hT h
  have h2 : (F.card + T.card).choose 2 = F.card.choose 2 + F.card * T.card + T.card.choose 2 := by
    rw [Nat.add_choose_eq]; simp [Nat.antidiagonal_succ]; ring
  omega

theorem choose_two_eq_one_iff (t : ℕ) : t.choose 2 = 1 ↔ t = 2 := by
  refine ⟨fun h => ?_, by rintro rfl; rfl⟩
  by_contra hne
  rcases lt_or_ge t 3 with h3 | h3
  · interval_cases t <;> simp_all
  · have := Nat.choose_le_choose 2 h3
    rw [h] at this; exact absurd this (by decide)

/-- **Exactly one edge is missing if and only if there are two tips.** -/
theorem one_missing_iff {F T : Finset α} (hT : T.Nonempty) (h : Disjoint F T) :
    (joined F T).card + 1 = (F.card + T.card).choose 2 ↔ T.card = 2 := by
  rw [← card_joined_add hT h, add_right_inj, eq_comm, choose_two_eq_one_iff]

section Strands

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (d : ι → ℕ)

/-- The letters of the strand `i`. -/
def letters (i : ι) : Finset (Σ i, Fin (d i)) := univ.filter fun x => x.1 = i

theorem card_letters (i : ι) : (letters d i).card = d i := by
  have : letters d i = univ.map (Function.Embedding.sigmaMk (β := fun i => Fin (d i)) i) := by
    ext ⟨j, x⟩
    simp only [letters, mem_filter, mem_univ, true_and, mem_map, Function.Embedding.sigmaMk_apply]
    constructor
    · rintro rfl; exact ⟨x, rfl⟩
    · rintro ⟨y, hy⟩; exact (congrArg Sigma.fst hy).symm
  rw [this, card_map, card_univ, Fintype.card_fin]

/-- **Any finite family of strands**: the letters of the strand `i` are the tips, all others are the common face. -/
theorem card_joined_strand (i : ι) (hi : 0 < d i) :
    (joined (letters d i)ᶜ (letters d i)).card + (d i).choose 2 = (∑ j, d j).choose 2 := by
  have hT : (letters d i).Nonempty := card_pos.mp (by rwa [card_letters])
  have h := card_joined_add hT disjoint_compl_left
  rw [card_letters] at h
  rw [h]; congr 1
  have := card_compl_add_card (letters d i)
  rw [card_letters] at this
  rw [this, Fintype.card_sigma]; simp

/-- Degrees two and three, with the strand of degree two as tips: nine edges, and ten with the missing one. -/
theorem two_three : (joined (letters ![2, 3] 0)ᶜ (letters ![2, 3] 0)).card = 9 ∧ (∑ j, (![2, 3] : Fin 2 → ℕ) j).choose 2 = 10 := by
  have h := card_joined_strand ![2, 3] 0 (by decide)
  have e : (∑ j, (![2, 3] : Fin 2 → ℕ) j).choose 2 = 10 := by decide
  rw [e] at h
  exact ⟨by simpa using h, e⟩

end Strands

end MathlibExt.JoinedSimplices
