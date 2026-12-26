import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# `prop:toroidal-harmonics-delta-lambda` — the toroidal coordinate as `cosh 2η`

The algebraic content of the block (change of variables, loop values, and
`2x = q² + q⁻²` for `x = 1/(2 z z₋) - 1`) is
`QOU.MassTheory.Backing.ToroidalHarmonicsDeltaLambda.toroidal_harmonics_delta_lambda`, over
commutative rings. This module holds its one archimedean reading: over `ℝ` with `q = e^η`, the
toroidal coordinate `(q² + q⁻²)/2` is `cosh 2η`.

Archimedean step: T2 toroidal_coordinate_cosh

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/toroidal-harmonics-delta-lambda.md
-/

namespace QOU.Transcendental.MassTheory.Backing.ToroidalHarmonicsDeltaLambda

/-- Over `ℝ` with `q = e^η`, the toroidal coordinate `(q² + q⁻²)/2` is `cosh 2η`. -/
theorem toroidal_coordinate_cosh (η : ℝ) :
    (Real.exp η ^ 2 + (Real.exp η)⁻¹ ^ 2) / 2 = Real.cosh (2 * η) := by
  rw [Real.cosh_eq, ← Real.exp_neg, ← Real.exp_nat_mul, ← Real.exp_nat_mul]
  push_cast; ring_nf

end QOU.Transcendental.MassTheory.Backing.ToroidalHarmonicsDeltaLambda
