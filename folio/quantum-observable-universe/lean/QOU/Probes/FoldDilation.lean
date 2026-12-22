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
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Tactic

namespace QOU.Probes.FoldDilation

/-- **Determinant obstruction (basis-free on `Module.End R V`).** If `X * C = τ • (C * X)` on a
free finite `R`-module `V` and `det X * det C` is a unit, then `τ ^ finrank R V = 1`. -/
theorem dilation_obstruction {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]
    [Module.Free R V] [Module.Finite R V]
    (X C : Module.End R V) (τ : R) (h : X * C = τ • (C * X))
    (hu : IsUnit (LinearMap.det X * LinearMap.det C)) : τ ^ Module.finrank R V = 1 := by
  have h1 := congrArg LinearMap.det h
  rw [map_mul, LinearMap.det_smul, map_mul] at h1
  have h2 : (τ ^ Module.finrank R V - 1) * (LinearMap.det X * LinearMap.det C) = 0 := by
    linear_combination (-1 : R) * h1
  have h3 : τ ^ Module.finrank R V - 1 = 0 := by
    obtain ⟨u, hu'⟩ := hu
    have := congrArg (· * (↑u⁻¹ : R)) h2
    simpa [← hu', mul_assoc] using this
  exact sub_eq_zero.mp h3

end QOU.Probes.FoldDilation
