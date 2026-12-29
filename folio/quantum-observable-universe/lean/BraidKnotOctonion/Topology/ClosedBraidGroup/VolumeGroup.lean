/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.Presentations
import QOU.BraidsAndKnots.LinkGroupArtin

set_option autoImplicit false

/-!
# The group of the volume class is the fundamental group of the complement

`LinkVolumeClass.LinkGroup N w` is the group whose relative chains carry the volume class of the closure of the word `w`.
It is given by generators and relations.  Here it is identified with the fundamental group of the complement in space of
the polygonal closure of `w`, for every word (`nonempty_fundamentalGroup_equiv_linkGroup`).

**Why.**  The relations of `LinkGroup N w` are those of the braid of the word with all signs changed (`braidOf_word`).
That word, read from the other end, spells the inverse braid of `w`.  A braid and its inverse have the same relations, and
reading a word from the other end is a half turn of space.  So the group is that of the braid of `w` itself, and this is
the fundamental group by Artin's theorem.
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open MathlibExt QOU.BraidsAndKnots.LinkGroupArtin QOU.BraidsAndKnots.ArtinRepresentation

open QOU.MathlibExt.PL.GeomBraid (closureLink)

/-- A word on the strands `0, …, N`, with the places of the crossings as natural numbers. -/
def natWord {N : ℕ} (w : ClosedBraid.Word N) : CrossingChains.Word := w.map fun g => (g.1.val, g.2)

theorem natWord_valid {N : ℕ} (w : ClosedBraid.Word N) : CrossingChains.Valid N (natWord w) := by
  intro l hl
  obtain ⟨g, -, rfl⟩ := List.mem_map.1 hl
  exact g.1.isLt

/-- Every valid word is of this form. -/
theorem exists_natWord {N : ℕ} {w : CrossingChains.Word} (hw : CrossingChains.Valid N w) :
    ∃ w' : ClosedBraid.Word N, natWord w' = w := by
  induction w with
  | nil => exact ⟨[], rfl⟩
  | cons l w ih =>
    obtain ⟨w', rfl⟩ := ih fun m h => hw m (List.mem_cons_of_mem _ h)
    exact ⟨(⟨l.1, hw l List.mem_cons_self⟩, l.2) :: w', rfl⟩

/-- The relations of the link group are those of the word with all signs changed. -/
theorem braidOf_word {N : ℕ} (w : ClosedBraid.Word N) :
    braidOf N (natWord w) = wordBraid ((w.map fun g => (g.1, !g.2)).map ofLetter) := by
  simp only [braidOf, natWord, wordBraid, List.map_map]
  congr 1
  refine List.map_congr_left fun g _ => ?_
  obtain ⟨i, b⟩ := g
  cases b <;> simp [letter, crossingBraid, ofLetter]

/-- The word with all signs changed, read from the other end, spells the inverse braid. -/
theorem wordBraid_mirror_reverse {N : ℕ} (w : ClosedBraid.Word N) :
    wordBraid ((w.map fun g => (g.1, !g.2)).map ofLetter).reverse = (wordBraid (w.map ofLetter))⁻¹ := by
  simp only [wordBraid, List.map_map, List.map_reverse, List.prod_inv_reverse]
  congr 2
  refine List.map_congr_left fun g _ => ?_
  obtain ⟨i, b⟩ := g
  cases b <;> simp [crossingBraid, ofLetter]

/-- **The group that carries the volume class of a closed braid word is the fundamental group of the complement of the
closure of the word**, at every base point. -/
theorem nonempty_fundamentalGroup_equiv_linkGroup {N : ℕ} (w : ClosedBraid.Word N)
    (v : {v : Fin 3 → ℝ // v ∉ (closureLink (w.map ofLetter)).carrier}) :
    Nonempty (FundamentalGroup {v : Fin 3 → ℝ // v ∉ (closureLink (w.map ofLetter)).carrier} v ≃*
      LinkVolumeClass.LinkGroup N (natWord w)) := by
  obtain ⟨e1⟩ := nonempty_fundamentalGroup_equiv (w.map ofLetter) v
  obtain ⟨e2, -⟩ := exists_linkGroupAlg_inv (wordBraid (w.map ofLetter))
  obtain ⟨e3⟩ := nonempty_linkGroupAlg_reverse ((w.map fun g => (g.1, !g.2)).map ofLetter)
  obtain ⟨e4, -⟩ := exists_linkGroup_equiv (natWord_valid w)
  rw [wordBraid_mirror_reverse] at e3
  rw [braidOf_word] at e4
  exact ⟨((e1.trans e2).trans e3.symm).trans e4.symm⟩

end BraidKnotOctonion.ClosedBraidPlane
