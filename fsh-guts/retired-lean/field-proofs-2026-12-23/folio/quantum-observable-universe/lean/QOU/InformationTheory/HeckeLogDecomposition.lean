/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under MIT license. Authors: Claude (Anthropic).

# Algebraic Factorization of the Hecke Skein Deformation `h = ℏ_q · (q + 1)`

Proves over any field `K` (`q ≠ 0`) that the Hecke skein deformation `h = q - q⁻¹`
factors into the QOU quantum Planck share `ℏ_q = (q - 1) / q` times `(q + 1)`:

  `q - q⁻¹ = ((q - 1) / q) * (q + 1)`.

The archimedean `Real.log` corollary `log(1/h) = log(1/ℏ_q) - log(1 + q)` lives in
`QOU.Transcendental.InformationTheory.HeckeLogDecompositionReal`.

Ref: [leitner2026] def:boltzmann-constant
-/
import QOU.BraidsAndKnots.QSubstrate
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

set_option autoImplicit false

namespace QOU.Information

/-- Over any field `K`, for `q ≠ 0`, `q - q⁻¹ = ((q - 1) / q) * (q + 1)`. -/
theorem hecke_skein_factorization_field {K : Type*} [Field K] (q : K) (hq : q ≠ 0) :
    q - q⁻¹ = ((q - 1) / q) * (q + 1) := by
  field_simp [hq]
  ring

/-- The Hecke deformation `h := q - q⁻¹` factors as `ℏ_q · (q + 1)` where
    `ℏ_q = (q - 1)/q` is the QOU quantum Planck constant. -/
theorem hecke_skein_factorization (q : ℝ) (hq : 0 < q) :
    q - q⁻¹ = ((q - 1) / q) * (q + 1) :=
  hecke_skein_factorization_field q (ne_of_gt hq)

end QOU.Information
