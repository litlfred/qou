import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Finset.BooleanAlgebra
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Card

/-!
# The greatest strong binding needs no choice of mirror side

Sites `V` of a finite cluster; a placement is the set `s : Finset V` of proton sites, the other
sites carry neutrons. The strong count reads each cell only through how many of its sites are
protons, and every cell weight is unchanged when protons and neutrons are exchanged:

* an edge is like or unlike;
* a triangle counts when it holds both kinds;
* a tetrahedron counts when it holds two of each;
* a hinge counts when both of its tetrahedra do.

Hence the count of `s` and of its complement agree (`strongCount_compl`), and the greatest count
over the placements of `k` protons equals the greatest over the placements of `|V| - k` protons
(`greatest_mirror`). If only one placement of each size and its exchange are compared, the better
of the two is symmetric as well (`better_side_comm`), and it is the only symmetric function that
is attained on one of the two sides and is at least both (`better_side_unique`). When the
count depends on the number of protons alone, as on a complete graph, every placement is greatest
(`greatest_eq_of_card`).

Ring-first: an ordered commutative ring, no measured value.
-/

namespace QOU.Nuclear.StrongPlacementMirror

open Finset

section Count

variable {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R]

/-- The number of protons that the placement `s` puts on the cell `t`. -/
def protons (s t : Finset V) : ℕ := (t ∩ s).card

omit [CommRing R] in
theorem protons_compl (s t : Finset V) : protons sᶜ t + protons s t = t.card := by
  unfold protons
  have h : t ∩ sᶜ = t \ s := by ext x; simp
  rw [h]
  exact card_sdiff_add_card_inter t s

/-- Weighted cells of a cluster: edges with a like and an unlike value, triangles, tetrahedra, and
hinges (pairs of tetrahedra). -/
structure Cells (V R : Type*) where
  edges : Finset (Finset V)
  like : Finset V → R
  unlike : Finset V → R
  triangles : Finset (Finset V)
  face : Finset V → R
  tetrahedra : Finset (Finset V)
  cell : Finset V → R
  hinges : Finset (Finset V × Finset V)
  hinge : Finset V × Finset V → R
  card_edge : ∀ e ∈ edges, e.card = 2
  card_triangle : ∀ t ∈ triangles, t.card = 3
  card_tetrahedron : ∀ t ∈ tetrahedra, t.card = 4
  card_hinge : ∀ h ∈ hinges, h.1.card = 4 ∧ h.2.card = 4

/-- The strong count of the placement `s`. -/
def strongCount (C : Cells V R) (s : Finset V) : R :=
  (∑ e ∈ C.edges, if protons s e = 1 then C.unlike e else C.like e)
  + (∑ t ∈ C.triangles, if protons s t = 1 ∨ protons s t = 2 then C.face t else 0)
  + (∑ t ∈ C.tetrahedra, if protons s t = 2 then C.cell t else 0)
  + (∑ h ∈ C.hinges, if protons s h.1 = 2 ∧ protons s h.2 = 2 then C.hinge h else 0)

/-- **Exchanging protons and neutrons does not change the strong count.** -/
theorem strongCount_compl (C : Cells V R) (s : Finset V) :
    strongCount C sᶜ = strongCount C s := by
  unfold strongCount
  congr 1
  · congr 1
    · congr 1
      · refine sum_congr rfl fun e he => if_congr ?_ rfl rfl
        have := protons_compl s e; have := C.card_edge e he; omega
      · refine sum_congr rfl fun t ht => if_congr ?_ rfl rfl
        have := protons_compl s t; have := C.card_triangle t ht; omega
    · refine sum_congr rfl fun t ht => if_congr ?_ rfl rfl
      have := protons_compl s t; have := C.card_tetrahedron t ht; omega
  · refine sum_congr rfl fun h hh => if_congr ?_ rfl rfl
    have h1 := protons_compl s h.1; have h2 := protons_compl s h.2
    have := C.card_hinge h hh; omega

end Count

section Greatest

variable {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [LinearOrder R]

/-- The placements of `k` protons. -/
def placements (V : Type*) [Fintype V] (k : ℕ) : Finset (Finset V) := powersetCard k univ

omit [DecidableEq V] in
theorem placements_nonempty {k : ℕ} (h : k ≤ Fintype.card V) : (placements V k).Nonempty :=
  powersetCard_nonempty.mpr (by simpa using h)

omit [DecidableEq V] in
theorem mem_placements {k : ℕ} {s : Finset V} : s ∈ placements V k ↔ s.card = k := by
  simp [placements]

/-- The greatest value of `E` over the placements of `k` protons. -/
def greatest (E : Finset V → R) (k : ℕ) (h : k ≤ Fintype.card V) : R :=
  (placements V k).sup' (placements_nonempty h) E

private theorem greatest_le_mirror (E : Finset V → R) (hE : ∀ s, E sᶜ = E s) {k n : ℕ}
    (hk : k ≤ Fintype.card V) (hn : n ≤ Fintype.card V) (hA : k + n = Fintype.card V) :
    greatest E k hk ≤ greatest E n hn := by
  refine sup'_le _ _ fun s hs => ?_
  rw [← hE s]
  refine le_sup' E (mem_placements.mpr ?_)
  have := mem_placements.mp hs
  rw [card_compl]; omega

/-- **Charge symmetry of the greatest strong binding.** With `z` protons and `n` neutrons on
`z + n` sites, the greatest value does not change when `z` and `n` are exchanged. -/
theorem greatest_mirror (E : Finset V → R) (hE : ∀ s, E sᶜ = E s) {z n : ℕ}
    (hz : z ≤ Fintype.card V) (hn : n ≤ Fintype.card V) (hA : z + n = Fintype.card V) :
    greatest E z hz = greatest E n hn :=
  le_antisymm (greatest_le_mirror E hE hz hn hA)
    (greatest_le_mirror E hE hn hz (by omega))

omit [DecidableEq V] in
/-- If the value depends on the number of protons alone, every placement is greatest. -/
theorem greatest_eq_of_card (E : Finset V → R)
    (hE : ∀ s t : Finset V, s.card = t.card → E s = E t) (s : Finset V)
    (h : s.card ≤ Fintype.card V) : greatest E s.card h = E s :=
  le_antisymm (sup'_le _ _ fun t ht => (hE t s (mem_placements.mp ht)).le)
    (le_sup' E (mem_placements.mpr rfl))

end Greatest

section OnePlacement

variable {R : Type*} [LinearOrder R]

/-- The better bound of the two sides of a fixed placement rule `S`. -/
def betterSide (S : ℕ → ℕ → R) (z n : ℕ) : R := max (S z n) (S n z)

theorem better_side_comm (S : ℕ → ℕ → R) (z n : ℕ) : betterSide S z n = betterSide S n z :=
  max_comm _ _

/-- The better side is the only function that is at least both sides and equal to one of them. -/
theorem better_side_unique (S T : ℕ → ℕ → R) (hge : ∀ z n, S z n ≤ T z n ∧ S n z ≤ T z n)
    (hatt : ∀ z n, T z n = S z n ∨ T z n = S n z) : T = betterSide S := by
  funext z n
  refine le_antisymm ?_ (max_le (hge z n).1 (hge z n).2)
  rcases hatt z n with h | h
  · rw [h]; exact le_max_left _ _
  · rw [h]; exact le_max_right _ _

/-- The rule "use the side with fewer protons" is the better side exactly when that side is at
least as well bound as the other, for every pair. -/
theorem fewer_protons_eq_better_side_iff (S : ℕ → ℕ → R) :
    (∀ z n, S (min z n) (max z n) = betterSide S z n) ↔ ∀ z n, z ≤ n → S n z ≤ S z n := by
  constructor
  · intro h z n hzn
    have := h z n
    rw [min_eq_left hzn, max_eq_right hzn] at this
    rw [this]; exact le_max_right _ _
  · intro h z n
    rcases le_total z n with hzn | hzn
    · rw [min_eq_left hzn, max_eq_right hzn]; exact (max_eq_left (h z n hzn)).symm
    · rw [min_eq_right hzn, max_eq_left hzn]; exact (max_eq_right (h n z hzn)).symm

end OnePlacement

end QOU.Nuclear.StrongPlacementMirror
