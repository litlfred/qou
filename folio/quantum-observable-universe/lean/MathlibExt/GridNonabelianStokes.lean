/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Group

/-!
# Non-abelian Stokes on a rectangular grid

Put an element of a group `G` on every edge of the grid `ℕ × ℕ`: `h i j` on the edge from `(i, j)`
to `(i + 1, j)` and `v i j` on the edge from `(i, j)` to `(i, j + 1)`. The holonomy around the
boundary of the `m × n` grid is the ordered product of the holonomies of its unit cells, each
conjugated by the transport from the origin (`boundary_eq_surface`). The identity is exact, with no
limit and no hypothesis on `G` or on the edge elements.

This is the finite form of the Stokes theorem for the multiplicative integral, whose limit form is
`SurfaceStokes.stokes_surface`. In a commutative group it says that the surface-ordered product is
the path-ordered one (`boundary_eq_prod`), the step used in the proof of
`prop:mi-sw-abelianisation` for a Cartan-valued connection. The limit is not taken here.

## References
- [yekutieli2015] the non-abelian Stokes theorem for multiplicative integrals
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

namespace GridStokes

variable {G : Type*} [Group G] (h v : ℕ → ℕ → G)

/-- Transport along row `j` from column `0` to column `m`. -/
def row (j : ℕ) : ℕ → G
  | 0 => 1
  | m + 1 => row j m * h m j

/-- Transport up column `i` from height `0` to height `n`. -/
def col (i : ℕ) : ℕ → G
  | 0 => 1
  | n + 1 => col i n * v i n

/-- Holonomy around the unit cell with lower left corner `(i, j)`, based at that corner. -/
def cell (i j : ℕ) : G := h i j * v (i + 1) j * (h i (j + 1))⁻¹ * (v i j)⁻¹

/-- Cell holonomy carried to the origin along the left edge and then along row `j`. -/
def tethered (i j : ℕ) : G :=
  (col v 0 j * row h j i) * cell h v i j * (col v 0 j * row h j i)⁻¹

/-- Holonomy around the boundary of the `m × n` grid, based at the origin. -/
def boundary (m n : ℕ) : G := row h 0 m * col v m n * (row h n m)⁻¹ * (col v 0 n)⁻¹

/-- Ordered product of the tethered cells of row `j`, from right to left. -/
def strip (j : ℕ) : ℕ → G
  | 0 => 1
  | m + 1 => tethered h v m j * strip j m

/-- Ordered product over the grid: rows from bottom to top, each row from right to left. -/
def surface (m : ℕ) : ℕ → G
  | 0 => 1
  | n + 1 => surface m n * strip h v n m

/-- One row: the product of its tethered cells is the holonomy of the row, carried to the origin. -/
lemma strip_eq (m j : ℕ) : strip h v j m =
    col v 0 j * (row h j m * v m j * (row h (j + 1) m)⁻¹ * (v 0 j)⁻¹) * (col v 0 j)⁻¹ := by
  induction m with
  | zero => simp [strip, row]
  | succ m ih => rw [strip, ih, tethered, cell, row, row]; group

/-- **Lattice non-abelian Stokes.** The holonomy around an `m × n` grid is the ordered product of
the cell holonomies, each carried to the origin. -/
-- Ref: [yekutieli2015]
theorem boundary_eq_surface (m n : ℕ) : boundary h v m n = surface h v m n := by
  induction n with
  | zero => simp [boundary, surface, col]
  | succ n ih => rw [surface, ← ih, strip_eq, boundary, boundary, col, col]; group

section Map

variable {H : Type*} [Group H] (f : G →* H)

lemma map_row (j m : ℕ) : f (row h j m) = row (fun i j => f (h i j)) j m := by
  induction m with
  | zero => exact map_one f
  | succ m ih => rw [row, row, map_mul, ih]

lemma map_col (i n : ℕ) : f (col v i n) = col (fun i j => f (v i j)) i n := by
  induction n with
  | zero => exact map_one f
  | succ n ih => rw [col, col, map_mul, ih]

lemma map_cell (i j : ℕ) : f (cell h v i j) = cell (fun i j => f (h i j)) (fun i j => f (v i j)) i j := by
  simp only [cell, map_mul, map_inv]

/-- A homomorphism carries the boundary holonomy to the boundary holonomy of the image edges. -/
lemma map_boundary (m n : ℕ) :
    f (boundary h v m n) = boundary (fun i j => f (h i j)) (fun i j => f (v i j)) m n := by
  simp only [boundary, map_mul, map_inv, map_row, map_col]

end Map

/-- If every cell has trivial holonomy, so does the boundary. -/
theorem boundary_eq_one_of_flat (hf : ∀ i j, cell h v i j = 1) (m n : ℕ) :
    boundary h v m n = 1 := by
  have hs : ∀ j m, strip h v j m = 1 := fun j m => by
    induction m with
    | zero => rfl
    | succ m ih => rw [strip, ih, tethered, hf]; group
  rw [boundary_eq_surface]
  induction n with
  | zero => rfl
  | succ n ih => rw [surface, ih, hs, one_mul]

/-- **Commuting case.** In a commutative group no order and no transport is left: the boundary
holonomy is the plain product of the cell holonomies. -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem boundary_eq_prod {A : Type*} [CommGroup A] (h v : ℕ → ℕ → A) (m n : ℕ) :
    boundary h v m n = ∏ j ∈ Finset.range n, ∏ i ∈ Finset.range m, cell h v i j := by
  have hs : ∀ j m, strip h v j m = ∏ i ∈ Finset.range m, cell h v i j := fun j m => by
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [strip, ih, tethered, Finset.prod_range_succ, mul_inv_cancel_comm, mul_comm]
  rw [boundary_eq_surface]
  induction n with
  | zero => rfl
  | succ n ih => rw [surface, ih, hs, Finset.prod_range_succ]

end GridStokes
