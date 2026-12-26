/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.BraidClosureGeometry
import QOU.BraidsAndKnots.GenBraid.SeifertSurface

set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The closure of a braid word: its components and its surface

For a word `W` in `B_n`, `link W` is the closed braid as a polygonal link in `ℝ³`.
* `link_components`: the number of its components is the number of cycles of the strand permutation.
* `surface W`: an embedded oriented triangulated surface with boundary `link W`, made of `n` discs and `L` twisted bands.
* `surface_euler`: `χ = n - L`.
* `surface_connected`: it is connected when every generator occurs in `W`.
* `surface_hasGenus_iff`: a connected surface has genus `g` exactly when `2 g = L - n - C + 2`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.BraidsAndKnots.BraidClosure

open Equiv Equiv.Perm
open QOU.BraidKnot QOU.Knot.BraidClosure QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid

variable {n : ℕ}

/-- A letter as a typed crossing. -/
def Letter.crossing (a : Letter n) : BraidCrossing n := ⟨⟨a.i.val, by have := a.j.isLt; have := a.adj; omega⟩, a.pos⟩

/-- The word as a word of typed crossings. -/
def crossings (W : List (Letter n)) : BraidWord n := W.map Letter.crossing

lemma swap_crossing (a : Letter n) : crossingSwap a.crossing = a.swap := by
  have h1 : loIdx a.crossing.gen = a.i := rfl
  have h2 : hiIdx a.crossing.gen = a.j := Fin.ext a.adj.symm
  rw [crossingSwap, h1, h2, Letter.swap]

/-- The closure permutation of the typed word is the inverse of the strand permutation. -/
lemma closurePerm_crossings (W : List (Letter n)) : closurePerm (crossings W) = (strandPerm W)⁻¹ := by
  induction W with
  | nil => simp [crossings, strandPerm]
  | cons a W ih =>
    rw [strandPerm, mul_inv_rev, ← ih]
    show crossingSwap a.crossing * closurePerm (crossings W) = _
    rw [swap_crossing, Letter.swap, swap_inv]

/-- **The closed braid** as a link in `ℝ³`. -/
noncomputable def link (W : List (Letter n)) : PolygonalLink ℝ (Fin 3 → ℝ) := closureLink (crossings W)

/-- **The components of the closed braid are the cycles of the strand permutation.** -/
theorem link_components (W : List (Letter n)) : (link W).k = numComponents W := by
  rw [link, closureLink_k_eq_components, components, closurePerm_crossings, cycleType_inv, support_inv, numComponents, componentLengths,
    parts_partition, Multiset.card_add, Multiset.card_replicate, Fintype.card_fin]

/-- **The surface of the closed braid.** -/
noncomputable def surface (W : List (Letter n)) : SeifertSurface (link W) := braidSurface (crossings W)

/-- **The Euler characteristic**: strands minus letters. -/
theorem surface_euler (W : List (Letter n)) : (surface W).euler = n - W.length := by
  rw [surface, braidSurface_euler, crossings, List.length_map]

/-- **Connected** when every generator occurs. -/
theorem surface_connected (hn : 0 < n) (W : List (Letter n)) (hW : ∀ i : ℕ, i + 1 < n → ∃ a ∈ W, a.i.val = i) :
    (surface W).Connected := by
  refine braidSurface_connected _ hn fun i => ?_
  obtain ⟨a, ha, h⟩ := hW i.val (by have := i.isLt; omega)
  exact ⟨_, List.mem_map_of_mem ha, Fin.ext h⟩

/-- **The genus of the surface.** -/
theorem surface_hasGenus_iff (W : List (Letter n)) (g : ℕ) :
    (surface W).HasGenus g ↔ (surface W).Connected ∧ (2 * g : ℤ) = W.length - n - numComponents W + 2 := by
  rw [SeifertSurface.HasGenus, surface_euler, link_components]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩

end QOU.BraidsAndKnots.BraidClosure
