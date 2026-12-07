/-
Copyright (c) 2026 litlfred. All rights reserved.

# A finite fold cannot be the plane-Casimir dilation (scope a, Conditional)

Companion to `computations/probes/doppler_fold/fold_dilation_probe.py`. The plane Casimir of
`DopplerBranching.bandOp` satisfies `C T = τ T C` for the unit shift `T` on `ℓ(ℤ)`. If an
invertible operator `X` on a finite-dimensional space (a fold word acting on a Hecke irrep) and an
invertible `C` (a Jucys–Murphy element) satisfied the same relation `X C = τ C X`, taking
determinants forces `τ ^ n = 1`. So for `τ ≠` a root of unity of order dividing `n`, no fold
word is that dilation on any finite irrep. Generic `[CommRing R]`, no division (§7c).
-/
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

namespace QOU.Probes.FoldDilation

open Matrix

/-- **Determinant obstruction.** If `X * C = τ • (C * X)` and `det X * det C` is a unit, then
`τ ^ n = 1`. -/
theorem dilation_obstruction {R : Type*} [CommRing R] {n : ℕ}
    (X C : Matrix (Fin n) (Fin n) R) (τ : R) (h : X * C = τ • (C * X))
    (hu : IsUnit (X.det * C.det)) : τ ^ n = 1 := by
  have h1 := congrArg Matrix.det h
  rw [Matrix.det_mul, Matrix.det_smul, Matrix.det_mul, Fintype.card_fin] at h1
  have h2 : (τ ^ n - 1) * (X.det * C.det) = 0 := by
    linear_combination (-1 : R) * h1
  have h3 : τ ^ n - 1 = 0 := by
    obtain ⟨u, hu'⟩ := hu
    have := congrArg (· * (↑u⁻¹ : R)) h2
    simpa [← hu', mul_assoc] using this
  exact sub_eq_zero.mp h3

#print axioms dilation_obstruction

end QOU.Probes.FoldDilation
