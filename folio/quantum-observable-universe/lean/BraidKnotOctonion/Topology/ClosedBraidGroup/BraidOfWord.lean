/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.Diagram
import QOU.BraidsAndKnots.LinkGroupArtin
import Mathlib.GroupTheory.PresentedGroup

set_option autoImplicit false

/-!
# The braid and the diagram of a word

Partial products `pp E j` of colours of strands are the colours of regions.  `wordBraid w` is the element of the braid
group of a braid word `w`, and `shape w` is its diagram.
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology

namespace Shape

variable (B : Shape)

variable {B}

end Shape

/-! ### Products of colours -/

/-- The product of the first `j` colours. -/
def pp {K : Type*} [Group K] (E : ℕ → K) : ℕ → K
  | 0 => 1
  | j + 1 => pp E j * E j

/-- The partial product up to `j` depends only on the first `j` factors. -/
theorem pp_congr {K : Type*} [Group K] {E E' : ℕ → K} {j : ℕ} (h : ∀ i < j, E i = E' i) : pp E j = pp E' j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [pp, pp, ih fun i hi => h i (by omega), h j (by omega)]

/-- A change of two neighbours with the same product changes only the product between them. -/
theorem pp_change {K : Type*} [Group K] {E E' : ℕ → K} {g : ℕ} (h : ∀ i, i ≠ g → i ≠ g + 1 → E' i = E i)
    (hm : E' g * E' (g + 1) = E g * E (g + 1)) {j : ℕ} (hj : j ≠ g + 1) : pp E' j = pp E j := by
  rcases Nat.lt_or_ge j (g + 1) with h1 | h1
  · exact pp_congr fun i hi => h i (by omega) (by omega)
  · obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le (show g + 2 ≤ j by omega)
    induction t with
    | zero =>
      show pp E' g * E' g * E' (g + 1) = pp E g * E g * E (g + 1)
      rw [mul_assoc, hm, mul_assoc, pp_congr fun i hi => h i (by omega) (by omega)]
    | succ t ih =>
      show pp E' (g + 2 + t) * E' (g + 2 + t) = pp E (g + 2 + t) * E (g + 2 + t)
      rw [ih (by omega) (by omega), h _ (by omega) (by omega)]

/-! ### The braid of a word -/

open QOU.BraidKnot QOU.BraidsAndKnots.ArtinRepresentation

open QOU.MathlibExt.Braid (BraidGroup σ)

variable {N : ℕ}

/-- The braid of a crossing. -/
def crossingBraid (c : BraidCrossing (N + 1)) : BraidGroup N := if c.positive then σ c.gen else (σ c.gen)⁻¹

/-- The braid of a word. -/
def wordBraid (w : BraidWord (N + 1)) : BraidGroup N := (w.map crossingBraid).prod

/-- The shape of the diagram of a word. -/
noncomputable def shape {n : ℕ} (w : BraidWord n) : Shape where
  n := n
  m := w.length
  g s := if h : s < w.length then (w.get ⟨s, h⟩).gen else 0
  e s := if h : s < w.length then (if (w.get ⟨s, h⟩).positive then 1 else -1) else 1
  g_le s h := by rw [dif_pos h]; have := (w.get ⟨s, h⟩).gen.isLt; omega
  e_eq s := by split_ifs <;> simp

/-- The braid of the first `s + 1` crossings. -/
theorem wordBraid_take_succ (w : BraidWord (N + 1)) {s : ℕ} (h : s < w.length) :
    wordBraid (w.take (s + 1)) = wordBraid (w.take s) * crossingBraid (w.get ⟨s, h⟩) := by
  unfold wordBraid
  rw [List.take_succ_eq_append_getElem h, List.map_append, List.prod_append]
  simp

end BraidKnotOctonion.ClosedBraidPlane
