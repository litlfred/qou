import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# Chiral face patches, the photon matrix without division, and midpoint leakage

Follow-ups to bean `qou-g2ph` (options doc §6). Pure algebra; the physical reading is speculative
and stays out of this file.

## 1. Goldberg–Coxeter `GC(2,1)`: a chiral patch matches only its mirror

Eisenstein integers `a + bω` (`ω = e^{iπ/3}`, `ω² = ω − 1`) are pairs `(a, b)` with `emul`.
On a face of the icosahedron, the coarse vertices of `GC(z)` sit at the ideal `z ℤ[ω]` of the
fine lattice. For `z = 2 + ω` (`T = 7`):

* `seven_split`: `7 = (2 + ω)(3 − ω)`, and `3 − ω` is the conjugate `z̄`.
* `rotation_invariant`: the pattern `z ℤ[ω]` is invariant under the rotation `ω` (60°).
* `conj_maps_to_mirror`: complex conjugation (a reflection of the face plane) sends `z u` to
  `z̄ ū`, so it maps the pattern onto the mirror pattern `z̄ ℤ[ω]`.
* `not_self_mirror`: `z ∉ z̄ ℤ[ω]`. Hence no reflection preserves the pattern: it is chiral, and
  a patch can be matched facet for facet only by its mirror (the orientation-preserving maps of
  the plane are the rotations; a side-swapping 3D map preserving the plane's orientation is a
  reflection of space, so the matching ball is the mirror ball).
* `concentric_only_coarse`: a point in both `z ℤ[ω]` and `z̄ ℤ[ω]` lies in `7 ℤ[ω]`, i.e. in
  fine coordinates scaled by `1/7` only the coarse lattice: concentric `GC(2,1)` and `GC(1,2)`
  share no fine vertex.

## 2. The photon recoupling matrix over any commutative ring

`M = (d² − 1)(d² − 2) · F` for the matrix `F` of `QOU.QTetrahedron.PhotonSixJ`:
`M_sq`: `M · M = ((d² − 1)(d² − 2))² · 1`, and `M_selfadjoint`: `M · D = D · Mᵀ` with
`D = diag(1, d² − 1, d⁴ − 3d² + 1)`. No division and no hypothesis.

## 3. Face-midpoint 1 → 4 subdivision is not Kron-exact

Two unit triangles `abc`, `abd` sharing `ab`, each split by edge midpoints into four (unit
conductance on all 16 fine edges). Eliminating the 5 midpoints gives the reduced entry
`L'(c, d) = −2/21 ≠ 0` (`midpoint_leak`), while `c` and `d` are not adjacent in the mesh.
So no choice of conductances at the coarse level reproduces the reduced network: midpoint
subdivision leaks between non-adjacent vertices. (The 1 → 3 face-centre and 1 → 4
cell-centroid steps do not leak: their new vertices are pairwise non-adjacent.)
-/

namespace QOU.QTetrahedron.ChiralPatch

/-! ## 1. Eisenstein patches -/

/-- Multiplication in `ℤ[ω]`, `ω² = ω − 1`, on pairs `a + bω`. -/
def emul (x y : ℤ × ℤ) : ℤ × ℤ := (x.1 * y.1 - x.2 * y.2, x.1 * y.2 + x.2 * y.1 + x.2 * y.2)

/-- Complex conjugation: `ω̄ = 1 − ω`. -/
def econj (x : ℤ × ℤ) : ℤ × ℤ := (x.1 + x.2, -x.2)

def z : ℤ × ℤ := (2, 1)
def zb : ℤ × ℤ := (3, -1)
def ω : ℤ × ℤ := (0, 1)

theorem conj_z : econj z = zb := rfl

theorem seven_split : emul z zb = (7, 0) := rfl

theorem rotation_invariant (u : ℤ × ℤ) : emul ω (emul z u) = emul z (emul ω u) := by
  simp only [emul, ω, z, Prod.mk.injEq]; constructor <;> ring

theorem conj_maps_to_mirror (u : ℤ × ℤ) : econj (emul z u) = emul zb (econj u) := by
  simp only [emul, econj, z, zb, Prod.mk.injEq]; constructor <;> ring

theorem not_self_mirror (v : ℤ × ℤ) : emul zb v ≠ z := by
  simp only [emul, zb, z, ne_eq, Prod.mk.injEq]; omega

theorem concentric_only_coarse (u v : ℤ × ℤ) (h : emul z u = emul zb v) :
    (emul z u).1 % 7 = 0 ∧ (emul z u).2 % 7 = 0 := by
  simp only [emul, z, zb, Prod.mk.injEq] at h ⊢; omega

/-! ## 2. The photon matrix without division -/

section Ring

variable {R : Type*} [CommRing R]

/-- `(d² − 1)(d² − 2)` times the photon recoupling matrix. -/
def M (d : R) : Matrix (Fin 3) (Fin 3) R :=
  let D4 := d ^ 4 - 3 * d ^ 2 + 1
  !![d ^ 2 - 2, d ^ 2 - 2, d ^ 2 - 2;
     (d ^ 2 - 1) * (d ^ 2 - 2), (d ^ 2 - 1) * (d ^ 2 - 3), -(d ^ 2 - 1);
     D4 * (d ^ 2 - 2), -D4, 1]

/-- The quantum-dimension weights. -/
def Dg (d : R) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.diagonal ![1, d ^ 2 - 1, d ^ 4 - 3 * d ^ 2 + 1]

theorem M_sq (d : R) : M d * M d = ((d ^ 2 - 1) * (d ^ 2 - 2)) ^ 2 • (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [M, Matrix.mul_apply, Fin.sum_univ_three, Matrix.one_apply] <;> ring

theorem M_selfadjoint (d : R) : M d * Dg d = Dg d * (M d).transpose := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [M, Dg, Matrix.mul_apply, Fin.sum_univ_three, Matrix.diagonal] <;> ring

end Ring

/-! ## 3. Midpoint leakage -/

/-- The midpoint block of the fine Laplacian (order `m_ab, m_bc, m_ca, m_bd, m_da`). -/
def LII : Matrix (Fin 5) (Fin 5) ℚ :=
  !![6, -1, -1, -1, -1; -1, 4, -1, 0, 0; -1, -1, 4, 0, 0; -1, 0, 0, 4, -1; -1, 0, 0, -1, 4]

/-- Couplings of `d` to the midpoints, and of `c` to the midpoints. -/
def LId : Fin 5 → ℚ := ![0, 0, 0, -1, -1]
def LcI : Fin 5 → ℚ := ![0, -1, -1, 0, 0]

/-- The solution of `LII · X = LId`. -/
def X : Fin 5 → ℚ := ![-1/7, -1/21, -1/21, -8/21, -8/21]

/-- **Midpoint subdivision leaks.** `X` solves the midpoint system, and the Schur complement
entry `L'(c,d) = L(c,d) − LcI · X = 0 − LcI · X` is `−2/21`, although `c` and `d` are not
adjacent. -/
theorem midpoint_leak : LII.mulVec X = LId ∧ (0 : ℚ) - LcI ⬝ᵥ X = -2 / 21 := by
  refine ⟨?_, ?_⟩
  · ext i; fin_cases i <;>
      simp [LII, X, LId, Matrix.mulVec, dotProduct, Fin.sum_univ_five] <;> norm_num
  · simp [LcI, X, dotProduct, Fin.sum_univ_five]; norm_num

end QOU.QTetrahedron.ChiralPatch
