/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.Tactic.Group
import QOU.MassTheory.ConeJacksonVolume

/-!
# Non-abelian lattice Stokes on a square

A lattice connection on the grid `ℕ × ℕ` with values in a group `G` assigns a horizontal link
`u a b` (from `(a,b)` to `(a+1,b)`) and a vertical link `v a b` (from `(a,b)` to `(a,b+1)`).
The curvature of the plaquette at `(a,b)` is the holonomy around it,
`κ a b = u a b · v (a+1) b · (u a (b+1))⁻¹ · (v a b)⁻¹`.

`nonabelian_lattice_stokes` says the holonomy along the bottom and right edges of the square
`[0,N] × [0,M]` equals an ordered product of plaquette curvatures, each transported to the
base point along the left edge and a row (a lasso), times the holonomy along the left and top
edges. This is the discrete case of Yekutieli's nonabelian Stokes theorem in dimension two
(Yekutieli 2015, §6, with `G = H` and twisting by conjugation), at the level of the
binary-tessellation step of its proof.

In a commutative group the lassos drop out and the product is the plain product of the
curvatures (`abelian_lattice_stokes`). In general the defect from the abelian answer lies in the
commutator subgroup (`lattice_stokes_abelianization`).
-/

namespace QOU.MassTheory.NonAbelianLatticeStokes

open Finset

variable {G : Type*} [Group G]

/-- Plaquette curvature: the holonomy around the unit square at `(a,b)`. -/
def curv (u v : ℕ → ℕ → G) (a b : ℕ) : G :=
  u a b * v (a + 1) b * (u a (b + 1))⁻¹ * (v a b)⁻¹

/-- Ordered holonomy along row `b` from `(0,b)` to `(a,b)`. -/
def rowHol (u : ℕ → ℕ → G) (b : ℕ) : ℕ → G
  | 0 => 1
  | a + 1 => rowHol u b a * u a b

/-- Ordered holonomy along column `a` from `(a,0)` to `(a,b)`. -/
def colHol (v : ℕ → ℕ → G) (a : ℕ) : ℕ → G
  | 0 => 1
  | b + 1 => colHol v a b * v a b

/-- Lassoed curvature of the first `a` plaquettes of row `b`, later plaquettes on the left. -/
def rowCurv (u v : ℕ → ℕ → G) (b : ℕ) : ℕ → G
  | 0 => 1
  | a + 1 => (rowHol u b a * curv u v a b * (rowHol u b a)⁻¹) * rowCurv u v b a

/-- Lassoed curvature of the first `M` rows of width `N`. -/
def squareCurv (u v : ℕ → ℕ → G) (N : ℕ) : ℕ → G
  | 0 => 1
  | b + 1 => squareCurv u v N b * (colHol v 0 b * rowCurv u v b N * (colHol v 0 b)⁻¹)

lemma link_exchange (u v : ℕ → ℕ → G) (a b : ℕ) :
    u a b * v (a + 1) b = curv u v a b * v a b * u a (b + 1) := by
  simp only [curv]; group

/-- **Stokes on one row of plaquettes.** -/
theorem row_stokes (u v : ℕ → ℕ → G) (b : ℕ) :
    ∀ a : ℕ, rowHol u b a * v a b = rowCurv u v b a * v 0 b * rowHol u (b + 1) a
  | 0 => by simp [rowHol, rowCurv]
  | a + 1 => by
    have ih := row_stokes u v b a
    have ih' : v a b = (rowHol u b a)⁻¹ * (rowCurv u v b a * v 0 b * rowHol u (b + 1) a) := by
      rw [← ih]; group
    simp only [rowHol, rowCurv]
    rw [mul_assoc (rowHol u b a), link_exchange, ih']
    group

/-- **Non-abelian lattice Stokes on the square `[0,N] × [0,M]`.** -/
theorem nonabelian_lattice_stokes (u v : ℕ → ℕ → G) (N : ℕ) :
    ∀ M : ℕ, rowHol u 0 N * colHol v N M =
      squareCurv u v N M * colHol v 0 M * rowHol u M N
  | 0 => by simp [colHol, squareCurv]
  | M + 1 => by
    have ih := nonabelian_lattice_stokes u v N M
    have r := row_stokes u v M N
    simp only [colHol, squareCurv]
    rw [← mul_assoc, ih, mul_assoc (squareCurv u v N M * colHol v 0 M), r]
    group

/-- The boundary loop of the square is the lassoed curvature. -/
theorem boundary_holonomy_eq (u v : ℕ → ℕ → G) (N M : ℕ) :
    rowHol u 0 N * colHol v N M * (rowHol u M N)⁻¹ * (colHol v 0 M)⁻¹ =
      squareCurv u v N M := by
  rw [nonabelian_lattice_stokes]; group

section Abelian

variable {A : Type*} [CommGroup A]

theorem rowCurv_comm (u v : ℕ → ℕ → A) (b : ℕ) :
    ∀ a : ℕ, rowCurv u v b a = ∏ i ∈ range a, curv u v i b
  | 0 => by simp [rowCurv]
  | a + 1 => by
    rw [rowCurv, rowCurv_comm u v b a, prod_range_succ, mul_inv_cancel_comm, mul_comm]

theorem squareCurv_comm (u v : ℕ → ℕ → A) (N : ℕ) :
    ∀ M : ℕ, squareCurv u v N M = ∏ b ∈ range M, ∏ a ∈ range N, curv u v a b
  | 0 => by simp [squareCurv]
  | M + 1 => by
    rw [squareCurv, squareCurv_comm u v N M, prod_range_succ, rowCurv_comm,
      mul_inv_cancel_comm]

/-- **Abelian lattice Stokes**: the boundary holonomy is the product of all curvatures. -/
theorem abelian_lattice_stokes (u v : ℕ → ℕ → A) (N M : ℕ) :
    rowHol u 0 N * colHol v N M * (rowHol u M N)⁻¹ * (colHol v 0 M)⁻¹ =
      ∏ b ∈ range M, ∏ a ∈ range N, curv u v a b := by
  rw [boundary_holonomy_eq, squareCurv_comm]

end Abelian

/-- **The non-abelian correction lies in the commutator subgroup**: in the abelianization of
`G` the boundary holonomy is the plain product of the curvatures. -/
theorem lattice_stokes_abelianization (u v : ℕ → ℕ → G) (N M : ℕ) :
    Abelianization.of
        (rowHol u 0 N * colHol v N M * (rowHol u M N)⁻¹ * (colHol v 0 M)⁻¹) =
      ∏ b ∈ range M, ∏ a ∈ range N, Abelianization.of (curv u v a b) := by
  rw [boundary_holonomy_eq]
  have hrow : ∀ b a, Abelianization.of (rowCurv u v b a) =
      ∏ i ∈ range a, Abelianization.of (curv u v i b) := by
    intro b a
    induction a with
    | zero => simp [rowCurv]
    | succ a ih =>
      rw [rowCurv, map_mul, map_mul, map_mul, map_inv, ih, prod_range_succ,
        mul_inv_cancel_comm, mul_comm]
  induction M with
  | zero => simp [squareCurv]
  | succ M ih =>
    rw [squareCurv, map_mul, ih, map_mul, map_mul, map_inv, hrow, prod_range_succ,
      mul_inv_cancel_comm]

/-! ### The cone identity is the scalar case

For an additive group `M` (links in `Multiplicative M`), the connection with horizontal links
`G a b − G (a+1) b` and trivial vertical links has curvature the mixed second difference of
`G`, and `abelian_lattice_stokes` becomes `ConeJacksonVolume.lattice_stokes_square`. With
`G a b = F (p^(a+b))` that is the cone identity. Commutators vanish because scalar links
commute; a correction needs links that do not. -/

section Scalar

variable {M : Type*} [AddCommGroup M]

/-- The scalar connection of `G`. -/
def scalarU (G : ℕ → ℕ → M) (a b : ℕ) : Multiplicative M :=
  Multiplicative.ofAdd (G a b - G (a + 1) b)

/-- Trivial vertical links. -/
def scalarV (_ _ : ℕ) : Multiplicative M := 1

theorem toAdd_curv_scalar (G : ℕ → ℕ → M) (a b : ℕ) :
    Multiplicative.toAdd (curv (scalarU G) scalarV a b) =
      G a b - G (a + 1) b - G a (b + 1) + G (a + 1) (b + 1) := by
  simp only [curv, scalarU, scalarV, mul_one, inv_one, toAdd_mul, toAdd_inv, toAdd_ofAdd]
  abel

theorem toAdd_rowHol_scalar (G : ℕ → ℕ → M) (b : ℕ) :
    ∀ a : ℕ, Multiplicative.toAdd (rowHol (scalarU G) b a) = G 0 b - G a b
  | 0 => by simp [rowHol]
  | a + 1 => by
    rw [rowHol, toAdd_mul, toAdd_rowHol_scalar G b a, scalarU, toAdd_ofAdd]; abel

theorem colHol_scalar (a : ℕ) : ∀ b : ℕ, colHol (scalarV (M := M)) a b = 1
  | 0 => rfl
  | b + 1 => by rw [colHol, colHol_scalar a b, scalarV, one_mul]

/-- **Lattice Stokes on a rectangle, from the abelian non-abelian Stokes.** -/
theorem lattice_stokes_rectangle (G : ℕ → ℕ → M) (N K : ℕ) :
    ∑ b ∈ range K, ∑ a ∈ range N, (G a b - G (a + 1) b - G a (b + 1) + G (a + 1) (b + 1)) =
      G 0 0 - G N 0 - G 0 K + G N K := by
  have h := congrArg Multiplicative.toAdd (abelian_lattice_stokes (scalarU G) scalarV N K)
  simp only [toAdd_mul, toAdd_inv, toAdd_prod, toAdd_curv_scalar, toAdd_rowHol_scalar,
    colHol_scalar, toAdd_one] at h
  rw [← h]; abel

/-- The cone identity as the scalar case: same right-hand side as
`ConeJacksonVolume.cone_double_telescope_eq_stokes`, now from `abelian_lattice_stokes`. -/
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
