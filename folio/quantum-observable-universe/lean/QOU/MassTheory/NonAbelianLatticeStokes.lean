/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.GroupTheory.Abelianization.Defs
import MathlibExt.GridNonabelianStokes
import QOU.MassTheory.ConeJacksonVolume

/-!
# Non-abelian lattice Stokes on a square

A lattice connection on the grid `ℕ × ℕ` with values in a group `G` assigns a horizontal link
`u a b` (from `(a,b)` to `(a+1,b)`) and a vertical link `v a b` (from `(a,b)` to `(a,b+1)`).
The curvature of the plaquette at `(a,b)` is the holonomy around it,
`cell u v a b = u a b · v (a+1) b · (u a (b+1))⁻¹ · (v a b)⁻¹`.

The definitions and the theorem are those of `MathlibExt.GridNonabelianStokes`.
`nonabelian_lattice_stokes` says the holonomy along the bottom and right edges of the square
`[0,N] × [0,M]` equals an ordered product of plaquette curvatures, each transported to the
base point along the left edge and a row (a lasso), times the holonomy along the left and top
edges. This is the discrete case of Yekutieli's nonabelian Stokes theorem in dimension two
(Yekutieli 2015, §6, with `G = H` and twisting by conjugation), at the level of the
binary-tessellation step of its proof.

In a commutative group the lassos drop out and the product is the plain product of the
curvatures (`GridStokes.boundary_eq_prod`). In general the defect from the abelian answer lies in the
commutator subgroup (`lattice_stokes_abelianization`).
-/

namespace QOU.MassTheory.NonAbelianLatticeStokes

open Finset GridStokes

variable {G : Type*} [Group G]

/-- **Non-abelian lattice Stokes on the square `[0,N] × [0,M]`**: the bottom and right edges are the
surface-ordered curvature times the left and top edges. -/
theorem nonabelian_lattice_stokes (u v : ℕ → ℕ → G) (N M : ℕ) :
    row u 0 N * col v N M = surface u v N M * col v 0 M * row u M N := by
  rw [← boundary_eq_surface, boundary]; group

/-- **The non-abelian correction lies in the commutator subgroup**: in the abelianization of
`G` the boundary holonomy is the plain product of the curvatures. -/
theorem lattice_stokes_abelianization (u v : ℕ → ℕ → G) (N M : ℕ) :
    Abelianization.of (boundary u v N M) =
      ∏ b ∈ range M, ∏ a ∈ range N, Abelianization.of (cell u v a b) := by
  simp only [map_boundary, boundary_eq_prod, map_cell]

/-! ### The cone identity is the scalar case

For an additive group `M` (links in `Multiplicative M`), the connection with horizontal links
`G a b − G (a+1) b` and trivial vertical links has curvature the mixed second difference of
`G`, and `GridStokes.boundary_eq_prod` becomes `ConeJacksonVolume.lattice_stokes_square`. With
`G a b = F (p^(a+b))` that is the cone identity. Commutators vanish because scalar links
commute; a correction needs links that do not. -/

section Scalar

variable {M : Type*} [AddCommGroup M]

/-- The scalar connection of `G`. -/
def scalarU (G : ℕ → ℕ → M) (a b : ℕ) : Multiplicative M :=
  Multiplicative.ofAdd (G a b - G (a + 1) b)

/-- Trivial vertical links. -/
def scalarV (_ _ : ℕ) : Multiplicative M := 1

theorem toAdd_cell_scalar (G : ℕ → ℕ → M) (a b : ℕ) :
    Multiplicative.toAdd (cell (scalarU G) scalarV a b) =
      G a b - G (a + 1) b - G a (b + 1) + G (a + 1) (b + 1) := by
  simp only [cell, scalarU, scalarV, mul_one, inv_one, toAdd_mul, toAdd_inv, toAdd_ofAdd]
  abel

theorem toAdd_row_scalar (G : ℕ → ℕ → M) (b : ℕ) :
    ∀ a : ℕ, Multiplicative.toAdd (row (scalarU G) b a) = G 0 b - G a b
  | 0 => by simp [row]
  | a + 1 => by
    rw [row, toAdd_mul, toAdd_row_scalar G b a, scalarU, toAdd_ofAdd]; abel

theorem col_scalar (a : ℕ) : ∀ b : ℕ, col (scalarV (M := M)) a b = 1
  | 0 => rfl
  | b + 1 => by rw [col, col_scalar a b, scalarV, one_mul]

/-- **Lattice Stokes on a rectangle, from the abelian non-abelian Stokes.** -/
theorem lattice_stokes_rectangle (G : ℕ → ℕ → M) (N K : ℕ) :
    ∑ b ∈ range K, ∑ a ∈ range N, (G a b - G (a + 1) b - G a (b + 1) + G (a + 1) (b + 1)) =
      G 0 0 - G N 0 - G 0 K + G N K := by
  have h := congrArg Multiplicative.toAdd (boundary_eq_prod (scalarU G) scalarV N K)
  simp only [boundary, toAdd_mul, toAdd_inv, toAdd_prod, toAdd_cell_scalar, toAdd_row_scalar,
    col_scalar, toAdd_one] at h
  rw [← h]; abel

/-- The cone identity as the scalar case: same right-hand side as
`ConeJacksonVolume.cone_double_telescope_eq_stokes`, now from `GridStokes.boundary_eq_prod`. -/
theorem cone_identity_of_abelian_stokes {R : Type*} [CommRing R] (p : R) (F : R → M) (N : ℕ) :
    ∑ a ∈ range N, ∑ b ∈ range N,
        QOU.MassTheory.ConeJacksonVolume.jacksonDiff p
          (QOU.MassTheory.ConeJacksonVolume.jacksonDiff p F) (p ^ (a + b)) =
      F (p ^ 0) - F (p ^ N) - F (p ^ N) + F (p ^ (N + N)) := by
  simp only [QOU.MassTheory.ConeJacksonVolume.cone_summand_eq_mixed_difference]
  rw [Finset.sum_comm]
  have := lattice_stokes_rectangle (fun b a => F (p ^ (a + b))) N N
  simp only [add_zero, zero_add] at this
  rw [← this]
  refine Finset.sum_congr rfl (fun b _ => Finset.sum_congr rfl (fun a _ => ?_))
  simp only [add_comm, add_left_comm]

end Scalar

end QOU.MassTheory.NonAbelianLatticeStokes
