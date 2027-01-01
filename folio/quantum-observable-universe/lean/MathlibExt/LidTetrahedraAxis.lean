import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Finset.Image
import Mathlib.Logic.Equiv.Fintype

/-!
# The one mirror-symmetric cap and cup in the tetrahedra of a lid

A lid over an `n`-sided facet is cut into `n` tetrahedra. Each has the facet's centre `c`, the
top `t`, and two neighbouring corners of the rim. A cap–cup pair in a tetrahedron is a pair of
opposite edges, so there are three choices.

Human-readable statement of what this file proves:

1. Exactly one choice is unchanged by the mirror that swaps the two rim corners: the axis `c t`
   with the rim edge opposite to it (`mirror_pair_iff`). The other two choices are exchanged by
   the mirror (`mirror_swaps_the_others`), so taking one of them also chooses a hand.
2. The axis is the only edge that lies in all `n` tetrahedra (`shared_edge_iff`), for `n ≥ 3`.

Whether a pair of opposite edges *is* the categorical cap and cup is a reading, not a theorem;
this file only says which pair the symmetry singles out.

-- Ref: [leitner2026] docs/audits/2026-12-28-facet-lids-cap-cup-vacuum-ring.md
-/

namespace LidTetrahedra

open Equiv

/-- The mirror of one tetrahedron: corners `0 = c`, `1 = t`, `2` and `3` on the rim. -/
def mirror : Perm (Fin 4) := swap 2 3

/-- Edge `s` with the opposite edge. -/
def oppositePair (s : Finset (Fin 4)) : Finset (Finset (Fin 4)) := {s, sᶜ}

/-- **Only the axis with its opposite rim edge is mirror-symmetric.** -/
theorem mirror_pair_iff : ∀ s : Finset (Fin 4), s.card = 2 →
    (oppositePair (s.map mirror.toEmbedding) = oppositePair s ↔
      oppositePair s = {{0, 1}, {2, 3}}) := by decide

/-- The two other choices are mirror images of each other. -/
theorem mirror_swaps_the_others :
    oppositePair (({0, 2} : Finset (Fin 4)).map mirror.toEmbedding) = oppositePair {0, 3} := by
  decide

/-- The corners of a lid: centre, top, rim. -/
inductive Corner (n : ℕ)
  | centre
  | top
  | rim (i : ZMod n)
  deriving DecidableEq

open Corner

/-- The `i`-th tetrahedron. -/
def tet {n : ℕ} (i : ZMod n) : Finset (Corner n) := {centre, top, rim i, rim (i + 1)}

/-- **The axis is the only edge shared by all the tetrahedra.** -/
theorem shared_edge_iff {n : ℕ} (hn : 3 ≤ n) (s : Finset (Corner n)) (hs : s.card = 2) :
    (∀ i, s ⊆ tet i) ↔ s = {centre, top} := by
  have h1 : (1 : ZMod n) ≠ 0 := fun h =>
    absurd ((ZMod.natCast_eq_zero_iff 1 n).1 (by simpa using h)) (Nat.not_dvd_of_pos_of_lt one_pos
      (by omega))
  have h2 : (1 + 1 : ZMod n) ≠ 0 := fun h =>
    absurd ((ZMod.natCast_eq_zero_iff (1 + 1) n).1 (by rw [Nat.cast_add, Nat.cast_one]; exact h))
      (Nat.not_dvd_of_pos_of_lt (by omega) (by omega))
  constructor
  · intro h
    refine Finset.eq_of_subset_of_card_le (fun x hx => ?_) (by rw [hs]; rfl)
    cases x with
    | centre => simp
    | top => simp
    | rim j =>
      have := h (j + 1) hx
      simp [tet, h1, h2, add_assoc] at this
  · rintro rfl i
    simp [tet, Finset.insert_subset_iff]

end LidTetrahedra
