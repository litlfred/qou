/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.LinkDiagram.PlaneIndex
import Mathlib.Algebra.BigOperators.Intervals

set_option autoImplicit false

/-!
# The crossings of a closed polygon with itself, counted in the order of a walk

Let `r 0, r 1, …, r n = r 0` be a closed polygon in the plane, and count the crossing of the edges `i < j` with the sign `cr`.
The sum over all pairs, less the corners, is a sum over single edges (`sum_cr_path`): the terms are the crossings of the edge with the
rays from the starting point `r 0` and from the two neighbours of the edge. This is Whitney's formula for the
signed number of crossings, with the index of the starting point and the rotation number, in a form without angles.

-- Ref: [whitney1937] H. Whitney, On regular closed curves in the plane, Compositio Math. 4 (1937) 276–284.

No `sorry`, no axiom, no empirical input.
-/

namespace MathlibExt.LinkDiagram

open Finset

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜]

/-- **Whitney's formula** for a closed polygon and a starting point. -/
theorem sum_cr_path (r : ℕ → 𝕜 × 𝕜) (n : ℕ) (h0 : r n = r 0) (h1 : r (n + 1) = r 1) :
    ∑ j ∈ range n, ∑ i ∈ range j, cr (r i) (r (i + 1)) (r j) (r (j + 1)) -
        ∑ j ∈ range n, cr (r j) (r (j + 1)) (r (j + 1)) (r (j + 2)) =
      ∑ j ∈ range n, (up (r j) (r (j + 1)) (r 0) - dn (r j) (r (j + 1)) (r 0)) +
        ∑ j ∈ range n, (dn (r j) (r (j + 1)) (r (j + 2)) - up (r (j + 1)) (r (j + 2)) (r j)) := by
  have e1 : ∑ j ∈ range n, ∑ i ∈ range j, (up (r j) (r (j + 1)) (r i) - up (r j) (r (j + 1)) (r (i + 1))) =
      ∑ j ∈ range n, (up (r j) (r (j + 1)) (r 0) - up (r j) (r (j + 1)) (r j)) :=
    sum_congr rfl fun j _ => sum_range_sub' (fun i => up (r j) (r (j + 1)) (r i)) j
  have e2 : ∑ j ∈ range n, ∑ i ∈ range j, (dn (r i) (r (i + 1)) (r j) - dn (r i) (r (i + 1)) (r (j + 1))) =
      ∑ i ∈ range n, (dn (r i) (r (i + 1)) (r (i + 1)) - dn (r i) (r (i + 1)) (r 0)) := by
    rw [sum_comm' (t' := range n) (s' := fun i => Ico (i + 1) n) (by
      intro j i; simp only [mem_range, mem_Ico]; omega)]
    refine sum_congr rfl fun i hi => ?_
    rw [sum_Ico_eq_sub _ (mem_range.1 hi), sum_range_sub', sum_range_sub', h0]; ring
  have e3 : ∑ j ∈ range n, up (r (j + 1)) (r (j + 2)) (r (j + 1)) = ∑ j ∈ range n, up (r j) (r (j + 1)) (r j) := by
    have a := sum_range_succ (fun j => up (r j) (r (j + 1)) (r j)) n
    have b := sum_range_succ' (fun j => up (r j) (r (j + 1)) (r j)) n
    rw [a] at b
    simp only [h0, h1, zero_add] at b
    linarith
  have e4 : ∑ j ∈ range n, ∑ i ∈ range j, cr (r i) (r (i + 1)) (r j) (r (j + 1)) =
      ∑ j ∈ range n, ∑ i ∈ range j, (up (r j) (r (j + 1)) (r i) - up (r j) (r (j + 1)) (r (i + 1))) +
        ∑ j ∈ range n, ∑ i ∈ range j, (dn (r i) (r (i + 1)) (r j) - dn (r i) (r (i + 1)) (r (j + 1))) := by
    rw [← sum_add_distrib]
    exact sum_congr rfl fun j _ => by rw [← sum_add_distrib]; rfl
  have e5 : ∑ j ∈ range n, cr (r j) (r (j + 1)) (r (j + 1)) (r (j + 2)) =
      ∑ j ∈ range n, up (r (j + 1)) (r (j + 2)) (r j) - ∑ j ∈ range n, up (r (j + 1)) (r (j + 2)) (r (j + 1)) +
        (∑ j ∈ range n, dn (r j) (r (j + 1)) (r (j + 1)) - ∑ j ∈ range n, dn (r j) (r (j + 1)) (r (j + 2))) := by
    rw [← sum_sub_distrib, ← sum_sub_distrib, ← sum_add_distrib]
    exact sum_congr rfl fun j _ => rfl
  rw [e4, e1, e2, e5, e3]
  simp only [sum_sub_distrib]
  ring

end MathlibExt.LinkDiagram
