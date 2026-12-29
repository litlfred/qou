import QOU.StandardModel.CubicalPlaquetteWords
import Mathlib.Data.Countable.Basic
import Mathlib.Logic.Equiv.List

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Links and plaquettes of the infinite cubic lattice

`Cell T D` is the type of plaquettes of `(ℤ × ℤ) × T`, each listed once: a transverse plaquette has
its two directions in increasing order. A plaquette has at most `4` links (`card_links_le`), a link
lies in at most `2 #D + 2` plaquettes (`card_around_le`), and a holonomy depends only on the links
of its word (`hol_congr`). The four links of a plaquette are different if no transverse shift is `0`
(`nodup_pword`). When `T` is countable, so is the set of links.
-/

namespace QOU.StandardModel.CubicalAreaLawVolumeUniform

open Finset
open QOU.StandardModel.CubicalMinimalSurface

variable {T D : Type*} [AddCommGroup T] [DecidableEq T] [Fintype D] [LinearOrder D]

/-- A transverse plaquette has its directions in increasing order. -/
def IsOrdered : Plaq T D → Prop
  | .par _ _ => True
  | .mix _ _ _ _ => True
  | .trans _ _ k l => k < l

instance : DecidablePred (IsOrdered : Plaq T D → Prop) := fun p => by
  cases p <;> unfold IsOrdered <;> infer_instance

/-- The plaquettes of the infinite lattice, each listed once. -/
abbrev Cell (T D : Type*) [AddCommGroup T] [DecidableEq T] [Fintype D] [LinearOrder D] :=
  {p : Plaq T D // IsOrdered p}

/-- A finite set of cells as a set of plaquettes. -/
def cells (Λ : Finset (Cell T D)) : Finset (Plaq T D) :=
  Λ.map (Function.Embedding.subtype _)

theorem ordered_cells (Λ : Finset (Cell T D)) : Ordered (cells Λ) := fun x t k l h => by
  obtain ⟨q, -, hq⟩ := mem_map.1 h
  have := q.2
  rw [show q.1 = .trans x t k l from hq] at this
  exact this

/-- The links of a word. -/
def letters {E : Type*} [DecidableEq E] (w : List (E × Bool)) : Finset E := (w.map Prod.fst).toFinset

/-- The links of a cell. -/
def links (ε : D → T) (p : Cell T D) : Finset (Edge T D) := letters (pword ε p.1)

/-- The cells that can contain a link. -/
def around (ε : D → T) (e : Edge T D) : Finset (Cell T D) := (cand ε e).subtype _

theorem card_links_le (ε : D → T) (p : Cell T D) : (links ε p).card ≤ 3 + 1 := by
  refine (List.toFinset_card_le _).trans ?_
  obtain ⟨p, -⟩ := p
  cases p <;> simp [pword]

theorem card_around_le (ε : D → T) (e : Edge T D) :
    (around ε e).card ≤ 2 * Fintype.card D + 2 := by
  rw [around, card_subtype]
  exact (card_filter_le _ _).trans (card_cand_le ε e)

theorem mem_around (ε : D → T) (e : Edge T D) (p : Cell T D) (h : e ∈ links ε p) :
    p ∈ around ε e := by
  rw [around, mem_subtype]
  obtain ⟨p, hp⟩ := p
  cases p with
  | par x t =>
    simp only [links, letters, pword, List.map_cons, List.map_nil, List.mem_toFinset, List.mem_cons,
      List.not_mem_nil, or_false] at h
    rcases h with rfl | rfl | rfl | rfl <;> simp [cand]
  | mix x t a k =>
    simp only [links, letters, pword, List.map_cons, List.map_nil, List.mem_toFinset, List.mem_cons,
      List.not_mem_nil, or_false] at h
    rcases h with rfl | rfl | rfl | rfl <;>
      simp only [cand, mem_union, mem_biUnion, mem_univ, true_and, mem_insert, mem_singleton]
    · exact Or.inr ⟨k, Or.inl rfl⟩
    · exact Or.inl ⟨a, Or.inr (by rw [add_sub_cancel_right])⟩
    · exact Or.inr ⟨k, Or.inr (by rw [add_sub_cancel_right])⟩
    · exact Or.inl ⟨a, Or.inl rfl⟩
  | trans x t k l =>
    have hkl : k < l := hp
    simp only [links, letters, pword, List.map_cons, List.map_nil, List.mem_toFinset, List.mem_cons,
      List.not_mem_nil, or_false] at h
    rcases h with rfl | rfl | rfl | rfl <;>
      simp only [cand, mem_union, mem_biUnion, mem_erase, mem_univ, and_true] <;> right
    · exact ⟨l, hkl.ne', by simp [hkl]⟩
    · exact ⟨k, hkl.ne, by simp [hkl.not_gt]⟩
    · exact ⟨l, hkl.ne', by simp [hkl]⟩
    · exact ⟨k, hkl.ne, by simp [hkl.not_gt]⟩

/-- If no transverse shift is `0`, the four links of a cell are different. -/
theorem nodup_pword {ε : D → T} (hε : ∀ k, ε k ≠ 0) (p : Cell T D) :
    ((pword ε p.1).map Prod.fst).Nodup := by
  have hu : ∀ a, u a ≠ 0 := by intro a; cases a <;> simp [u]
  obtain ⟨p, hp⟩ := p
  cases p with
  | par x t => simp [pword, hu]
  | mix x t a k => simp [pword, hu, hε, eq_comm]
  | trans x t k l =>
    have hkl : k < l := hp
    simp [pword, hε, hkl.ne, hkl.ne', eq_comm]

/-- A holonomy depends only on the links of its word. -/
theorem hol_congr {E G : Type*} [DecidableEq E] [Group G] {w : List (E × Bool)} {U U' : E → G}
    (h : ∀ j ∈ letters w, U j = U' j) : PeelingAreaBound.hol w U = PeelingAreaBound.hol w U' := by
  unfold PeelingAreaBound.hol
  congr 1
  refine List.map_congr_left fun s hs => ?_
  rw [h s.1 (List.mem_toFinset.2 (List.mem_map_of_mem hs))]

instance [Countable T] : Countable (Edge T D) := by
  haveI : Countable D := Finite.to_countable
  let i : Edge T D → ((ℤ × ℤ) × T × Bool) ⊕ ((ℤ × ℤ) × T × D) := fun
    | .pe x t a => .inl (x, t, a)
    | .te x t k => .inr (x, t, k)
  refine Function.Injective.countable (f := i) fun e e' h => ?_
  cases e <;> cases e' <;> simp_all [i]

end QOU.StandardModel.CubicalAreaLawVolumeUniform
