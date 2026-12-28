/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.GroupTheory.Perm.Closure
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases

/-!
# The symmetry group of Bring's surface, and its character table

Source: Cook, *Properties of Eigenvalues on Riemann Surfaces with Large Symmetry Groups*
(arXiv:2108.11825, `cook2021`), Appendix E, deep-ingested at
`library/210811825v1/ocr/appendix-e-bring.json` (page snapshots `ocr/page-144..150.png`).

Cook gives the presentation
`⟨r, s, t | r⁵ = s² = t² = (rt)² = (st)² = (rs)⁴ = (s r³ s r²)² = e⟩`
of the 240 symmetries of Bring's surface (r: rotation of order 5 about the centre of the
icosagon; s: rotation of order 2 at a vertex where four (2,4,5) triangles meet; t: reflection
in the real line), and GAP reports `Order = 240`, `StructureDescription = "C2 x S5"`.

## What is proved here

* `relations_hold` — explicit elements `r, s, t` of `S₅ × C₂` satisfy all seven relations
  (by `decide`). So `S₅ × C₂` is a quotient-target of the presented group.
* `card_G` — `|S₅ × C₂| = 240`.
* `perm_closure_r_s` — the `S₅`-components of `r` and `s` (a 5-cycle and an adjacent
  transposition) generate `S₅`.
* `char_table_row_orthogonality` — Cook's GAP character table (14 classes; class sizes
  computed from the printed centraliser orders) satisfies the row orthogonality relations
  `Σ_k |C_k| χ_i(k) χ_j(k) = 240 δ_ij`, checked by `decide`. All characters are integer-valued.
* `irrep_dims` — the irreducible degrees are `1,1,1,1,4,4,4,4,5,5,5,5,6,6`, with
  `Σ d² = 240`. Every eigenspace of the Laplacian is a representation of this group, so its
  dimension is a sum of these degrees. Cook's numerical multiplicities `4, 5, 6`
  (Table E.1) are each a single degree; that comparison is a reading of numerical data and is
  not a theorem.

## Where the rest is proved
That the presented group is isomorphic to `S₅ × C₂` is proved by hand in
`QOU/BringsSurface/BringSymmetryPresentation.lean`. That the rows are the characters of fourteen
representations, and that these are all the irreducible ones, is proved in
`BraidKnotOctonion/BringSymmetryRepresentations.lean` and `BraidKnotOctonion/BringSymmetryEveryItem.lean`.
No measured value enters.
-/

namespace QOU.BringsSurface.SymmetryGroup

/-- `S₅ × C₂`, with `C₂` written additively as `ZMod 2` inside `Multiplicative`. -/
abbrev G := Equiv.Perm (Fin 5) × Multiplicative (ZMod 2)

/-- Order-5 rotation: the 5-cycle `(0 1 2 3 4)`, trivial `C₂` part. -/
def r : G := (finRotate 5, 1)

/-- Order-2 rotation: the transposition `(3 4)`, trivial `C₂` part. -/
def s : G := (Equiv.swap 3 4, 1)

/-- Reflection: `(0 2)(3 4)` times the generator of `C₂`. -/
def t : G := (Equiv.swap 0 2 * Equiv.swap 3 4, Multiplicative.ofAdd 1)

set_option maxRecDepth 100000 in
theorem relations_hold :
    r ^ 5 = 1 ∧ s ^ 2 = 1 ∧ t ^ 2 = 1 ∧ (r * t) ^ 2 = 1 ∧ (s * t) ^ 2 = 1 ∧
      (r * s) ^ 4 = 1 ∧ (s * r ^ 3 * s * r ^ 2) ^ 2 = 1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    exact Prod.ext (Equiv.ext (by decide)) (by decide)

theorem card_G : Fintype.card G = 240 := by
  simp [Fintype.card_prod, Fintype.card_perm]; rfl

theorem perm_closure_r_s :
    Subgroup.closure ({r.1, s.1} : Set (Equiv.Perm (Fin 5))) = ⊤ := by
  have hcyc : (finRotate 5).IsCycle := isCycle_finRotate
  have hsupp : (finRotate 5).support = Finset.univ := support_finRotate
  have h := Equiv.Perm.closure_cycle_adjacent_swap hcyc hsupp 3
  have h34 : (finRotate 5) 3 = 4 := by decide
  rw [h34] at h
  simpa [r, s] using h

/-! ## Character table (Cook, App. E, GAP `Display(CharacterTable(g))`) -/

/-- Class sizes `240 / |C_G(g)|`, from the printed centraliser orders
`2^a 3^b 5^c` for classes `1a 2a 2b 6a 2c 3a 5a 4a 6b 4b 6c 10a 2d 2e`. -/
def classSize : Fin 14 → ℤ :=
  ![1, 10, 15, 20, 10, 20, 24, 30, 20, 30, 20, 24, 15, 1]

/-- The 14 irreducible characters, rows `X.1 … X.14` as printed (`.` = 0). -/
def chi : Fin 14 → Fin 14 → ℤ :=
  ![![1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
    ![1, -1, -1, 1, 1, 1, 1, -1, -1, 1, -1, -1, 1, -1],
    ![1, -1, 1, -1, -1, 1, 1, -1, -1, -1, 1, 1, 1, 1],
    ![1, 1, -1, -1, -1, 1, 1, 1, 1, -1, -1, -1, 1, -1],
    ![4, -2, 0, 1, -2, 1, -1, 0, 1, 0, 1, -1, 0, 4],
    ![4, 2, 0, -1, 2, 1, -1, 0, -1, 0, 1, -1, 0, 4],
    ![4, 2, 0, 1, -2, 1, -1, 0, -1, 0, -1, 1, 0, -4],
    ![4, -2, 0, -1, 2, 1, -1, 0, 1, 0, -1, 1, 0, -4],
    ![5, 1, 1, 1, 1, -1, 0, -1, 1, -1, -1, 0, 1, 5],
    ![5, -1, 1, -1, -1, -1, 0, 1, -1, 1, -1, 0, 1, 5],
    ![5, -1, -1, 1, 1, -1, 0, 1, -1, -1, 1, 0, 1, -5],
    ![5, 1, -1, -1, -1, -1, 0, -1, 1, 1, 1, 0, 1, -5],
    ![6, 0, -2, 0, 0, 0, 1, 0, 0, 0, 0, 1, -2, 6],
    ![6, 0, 2, 0, 0, 0, 1, 0, 0, 0, 0, -1, -2, -6]]

theorem classSize_sum : ∑ k, classSize k = 240 := by decide

theorem char_table_row_orthogonality (i j : Fin 14) :
    ∑ k, classSize k * chi i k * chi j k = if i = j then 240 else 0 := by
  revert i j; decide

/-- The irreducible degrees are the values at the identity class. -/
theorem irrep_dims :
    (fun i => chi i 0) = ![1, 1, 1, 1, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6] ∧
      ∑ i, chi i 0 ^ 2 = 240 := by
  refine ⟨by funext i; fin_cases i <;> rfl, by decide⟩

end QOU.BringsSurface.SymmetryGroup
