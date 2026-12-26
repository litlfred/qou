/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under MIT license. Authors: Claude (Anthropic).

# Algebraic Factorization of the Hecke Skein Deformation `h = ℏ_q · (q + 1)`

Proves over any commutative ring (`q` a unit) that the Hecke skein deformation `h = q - q⁻¹`
factors into the QOU quantum Planck share `ℏ_q = (q - 1) / q` times `(q + 1)`:

  `q - q⁻¹ = ((q - 1) / q) * (q + 1)`.

`hecke_skein_factorization_ring` is the ring form, with `Ring.inverse q` for `q⁻¹`.

The archimedean `Real.log` corollary `log(1/h) = log(1/ℏ_q) - log(1 + q)` lives in
`QOU.Transcendental.InformationTheory.HeckeLogDecompositionReal`.

Ref: [leitner2026] def:boltzmann-constant
-/
import QOU.BraidsAndKnots.QSubstrate
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

namespace QOU.Information

/-- Over any commutative ring, for a unit `q`, `q - q⁻¹ = ((q - 1) q⁻¹) (q + 1)`. -/
theorem hecke_skein_factorization_ring {R : Type*} [CommRing R] (q : R) (hq : IsUnit q) :
    q - Ring.inverse q = ((q - 1) * Ring.inverse q) * (q + 1) := by
  linear_combination -q * Ring.mul_inverse_cancel q hq

/-- The Hecke deformation `h := q - q⁻¹` factors as `ℏ_q · (q + 1)` where
    `ℏ_q = (q - 1)/q` is the QOU quantum Planck constant. -/
theorem hecke_skein_factorization (q : ℝ) (hq : 0 < q) :
    q - q⁻¹ = ((q - 1) / q) * (q + 1) :=
  by simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv] using
    hecke_skein_factorization_ring q hq.ne'.isUnit

end QOU.Information
