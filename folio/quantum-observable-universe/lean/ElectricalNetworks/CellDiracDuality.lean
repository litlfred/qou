import Mathlib.Data.Matrix.ColumnRowPartitioned
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The cellular Dirac operator and duality of a cell complex

For a 2-dimensional cell complex write `d₀ : C⁰ → C¹` (vertices to edges) and `d₁ : C¹ → C²`
(edges to faces) as matrices, with `d₁ d₀ = 0`. Put the even cochains `C⁰ ⊕ C²` against the odd
ones `C¹` and let `B = [d₀ᵀ ; d₁]` (rows `V ⊕ F`, columns `E`). The cellular Dirac operator is
`D = [[0, B], [Bᵀ, 0]]`, so `D² = diag(B Bᵀ, Bᵀ B)`.

1. **`D²` is the Hodge Laplacian** (`dirac_even_sq`, `dirac_odd_sq`). `B Bᵀ = diag(d₀ᵀ d₀, d₁ d₁ᵀ)`
   (the vertex and face Laplacians; the cross terms are `d₁ d₀ = 0` and its transpose), and
   `Bᵀ B = d₀ d₀ᵀ + d₁ᵀ d₁` (the edge Laplacian `Δ₁`).
2. **The dual complex has the same Dirac operator with vertices and faces exchanged**
   (`dual_B_eq_swap`). The dual complex has one vertex per face and one face per vertex, and its
   coboundaries are the transposes: `d₀* = d₁ᵀ`, `d₁* = d₀ᵀ`, again with `d₁* d₀* = 0`
   (`dual_complex`). Its `B*` is `B` with the two row blocks swapped.
3. **The tetrahedron is self-dual at the cochain level** (`tet_d1_d0`, `tet_face_lap_eq_vertex_lap`,
   `tet_self_dual`). For the boundary of a tetrahedron with outward orientation, `d₁ d₀ = 0`,
   the face Laplacian equals the vertex Laplacian (both are the Laplacian of `K₄`), and the dual
   coboundary `d₁ᵀ` is the primal coboundary `d₀` with each edge relabelled by its opposite edge
   (`01 ↔ 23`, `02 ↔ 13`, `03 ↔ 12`) and a sign fixed by orientation.

With conductances `c` on the edges, the weighted vertex Laplacian is `d₀ᵀ C d₀`; the dual's
weighted vertex Laplacian, built from the same transposed incidence, is `d₁ C⁻¹ d₁ᵀ`. This is the
`c ↦ 1/c` of `StarTriangleDuality`. Pure linear algebra over a commutative ring; no physical
input.
-/

namespace MathlibExt.Electrical.CellDirac

open Matrix

variable {R : Type*} [CommRing R] {V E F : Type*} [Fintype V] [Fintype E] [Fintype F]

/-- The odd-to-even block of the cellular Dirac operator: rows `V ⊕ F`, columns `E`. -/
def diracB (d0 : Matrix E V R) (d1 : Matrix F E R) : Matrix (V ⊕ F) E R :=
  Matrix.fromRows d0ᵀ d1

/-- **`B Bᵀ` is the even Hodge Laplacian** `diag(d₀ᵀ d₀, d₁ d₁ᵀ)` when `d₁ d₀ = 0`. -/
theorem dirac_even_sq (d0 : Matrix E V R) (d1 : Matrix F E R) (h : d1 * d0 = 0) :
    diracB d0 d1 * (diracB d0 d1)ᵀ = Matrix.fromBlocks (d0ᵀ * d0) 0 0 (d1 * d1ᵀ) := by
  have h' : d0ᵀ * d1ᵀ = 0 := by rw [← Matrix.transpose_mul, h, Matrix.transpose_zero]
  rw [diracB, Matrix.transpose_fromRows, Matrix.fromRows_mul_fromCols, Matrix.transpose_transpose,
    h, h']

/-- **`Bᵀ B` is the edge Hodge Laplacian** `Δ₁ = d₀ d₀ᵀ + d₁ᵀ d₁`. -/
theorem dirac_odd_sq (d0 : Matrix E V R) (d1 : Matrix F E R) :
    (diracB d0 d1)ᵀ * diracB d0 d1 = d0 * d0ᵀ + d1ᵀ * d1 := by
  rw [diracB, Matrix.transpose_fromRows, Matrix.fromCols_mul_fromRows, Matrix.transpose_transpose]

/-- **The dual complex is a complex.** With `d₀* = d₁ᵀ` and `d₁* = d₀ᵀ`, `d₁* d₀* = 0`. -/
theorem dual_complex (d0 : Matrix E V R) (d1 : Matrix F E R) (h : d1 * d0 = 0) :
    d0ᵀ * d1ᵀ = 0 := by
  rw [← Matrix.transpose_mul, h, Matrix.transpose_zero]

/-- **The dual's Dirac block is the primal one with vertices and faces swapped.** -/
theorem dual_B_eq_swap (d0 : Matrix E V R) (d1 : Matrix F E R) :
    diracB d1ᵀ d0ᵀ = (diracB d0 d1).submatrix Sum.swap id := by
  ext i e
  rcases i with v | f <;> simp [diracB, Matrix.fromRows, Matrix.submatrix] <;> rfl

/-! ## The tetrahedron -/

/-- Coboundary `d₀` of the tetrahedron boundary: edges `01,02,03,12,13,23` oriented low → high. -/
def tetD0 : Matrix (Fin 6) (Fin 4) ℤ :=
  !![-1, 1, 0, 0;
     -1, 0, 1, 0;
     -1, 0, 0, 1;
      0, -1, 1, 0;
      0, -1, 0, 1;
      0, 0, -1, 1]

/-- Coboundary `d₁`: row `v` is the face opposite vertex `v`, outward orientation
(`∂[0123] = [123] − [023] + [013] − [012]`). -/
def tetD1 : Matrix (Fin 4) (Fin 6) ℤ :=
  !![0, 0, 0, 1, -1, 1;
     0, -1, 1, 0, 0, -1;
     1, 0, -1, 0, 1, 0;
     -1, 1, 0, -1, 0, 0]

/-- The Laplacian of `K₄`. -/
def lapK4 : Matrix (Fin 4) (Fin 4) ℤ :=
  !![3, -1, -1, -1;
     -1, 3, -1, -1;
     -1, -1, 3, -1;
     -1, -1, -1, 3]

/-- The opposite-edge relabelling `01 ↔ 23`, `02 ↔ 13`, `03 ↔ 12`. -/
def oppEdge : Fin 6 → Fin 6 := ![5, 4, 3, 2, 1, 0]

/-- The orientation signs of the self-duality. -/
def oppSign : Fin 6 → ℤ := ![-1, 1, -1, -1, 1, -1]

theorem tet_d1_d0 : tetD1 * tetD0 = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

theorem tet_vertex_lap : tetD0ᵀ * tetD0 = lapK4 := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

/-- **Face Laplacian = vertex Laplacian on the tetrahedron** (both are `K₄`, with the face
opposite `v` in the place of `v`). -/
theorem tet_face_lap_eq_vertex_lap : tetD1 * tetD1ᵀ = tetD0ᵀ * tetD0 := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

/-- **Cochain-level self-duality of the tetrahedron.** The dual coboundary `d₁ᵀ` (dual edges to
dual vertices = faces) is the primal coboundary `d₀` read through the opposite-edge relabelling,
up to an orientation sign on each edge. -/
theorem tet_self_dual (e : Fin 6) (v : Fin 4) : tetD1ᵀ e v = oppSign e * tetD0 (oppEdge e) v := by
  fin_cases e <;> fin_cases v <;> rfl

end MathlibExt.Electrical.CellDirac
