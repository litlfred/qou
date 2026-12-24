import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-!
# Change of lattice basis scales a determinant by the integer determinant

Pure matrix algebra over any commutative ring `R`: pushing an integer change-of-basis matrix
`U` into `R` and multiplying `B` by it multiplies `det B` by `(det U : R)`. Moved from
`QOU.Transcendental.StandardModel.OneLoopEdgeLattice` (which stated it over `ℂ`) by the
per-theorem transcendental strangler (issue #11909), generalised from `ℂ` to a
commutative ring; names and namespace are unchanged, and the `ℂ` case is the instance `R := ℂ`.
No `sorry`, no axiom, no empirical input.
-/

namespace QOU.OneLoopEdgeLattice

variable {R : Type*} [CommRing R]

/-- Changing the integral basis of the row lattice multiplies the determinant by
the determinant of the change-of-basis matrix. -/
theorem det_basis_change {n : ℕ} (U : Matrix (Fin n) (Fin n) ℤ)
    (B : Matrix (Fin n) (Fin n) R) :
    (U.map (fun k : ℤ => (k : R)) * B).det = ((U.det : ℤ) : R) * B.det := by
  rw [Matrix.det_mul]
  congr 1
  exact (RingHom.map_det (Int.castRingHom R) U).symm

/-- A unimodular change of basis leaves the determinant fixed up to sign.  So
the 1-loop determinant is well defined — DG's `τ` carries an undetermined sign
anyway — once the edge rows are a lattice BASIS, e.g. a Hermite normal form. -/
theorem det_basis_change_unimodular {n : ℕ} (U : Matrix (Fin n) (Fin n) ℤ)
    (B : Matrix (Fin n) (Fin n) R) (hU : U.det = 1 ∨ U.det = -1) :
    (U.map (fun k : ℤ => (k : R)) * B).det = B.det ∨
    (U.map (fun k : ℤ => (k : R)) * B).det = -B.det := by
  rcases hU with h | h <;> rw [det_basis_change, h] <;> simp

/-- Rows generating a SUBLATTICE of index `k` scale the determinant by `k`.

This is the failure mode.  An independent subset of the edge rows spans the
right complex subspace, so it looks correct, but need not generate the lattice;
the determinant is then off by the index.  Measured index: exactly `2`, on
`L5a1`, `L6a4` and `L7a1`, in roughly one randomised triangulation in thirty. -/
theorem det_sublattice_index {n : ℕ} (U : Matrix (Fin n) (Fin n) ℤ)
    (B : Matrix (Fin n) (Fin n) R) (k : ℤ) (hU : U.det = k) :
    (U.map (fun k : ℤ => (k : R)) * B).det = (k : R) * B.det := by
  rw [det_basis_change, hU]

/-- **Cross-index determinant relation for two sublattices of indices `k₁, k₂`.** -/
theorem det_sublattice_index_cross_eq {n : ℕ} (U₁ U₂ : Matrix (Fin n) (Fin n) ℤ)
    (B : Matrix (Fin n) (Fin n) R) (k₁ k₂ : ℤ) (hU₁ : U₁.det = k₁) (hU₂ : U₂.det = k₂) :
    (k₂ : R) * (U₁.map (fun k : ℤ => (k : R)) * B).det =
      (k₁ : R) * (U₂.map (fun k : ℤ => (k : R)) * B).det := by
  rw [det_sublattice_index U₁ B k₁ hU₁, det_sublattice_index U₂ B k₂ hU₂]
  ring

end QOU.OneLoopEdgeLattice
