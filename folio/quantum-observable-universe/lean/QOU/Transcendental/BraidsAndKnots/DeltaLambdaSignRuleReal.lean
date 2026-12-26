import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import QOU.BraidsAndKnots.DeltaLambdaSignRule

/-!
# Transcendental companion for `QOU.BraidsAndKnots.DeltaLambdaSignRule`

Isolates the `Real.arccos` proton spectral-correction definition behind
`QOU/Transcendental/` (owner ruling 2026-11-27, bean `qou-dk7p`), keeping
`QOU.BraidsAndKnots.DeltaLambdaSignRule` and its algebraic downstream cone
100% free of transcendental/analytic imports.
-/

namespace QOU.BraidKnot.DeltaLambdaSignRule

/-- The spectral correction factor for the proton mass,
`arccos(1 − 3h⁴/2 − h⁶/2) / (8ℏ²)` with `h = q − q⁻¹`, `ℏ = (q−1)/q`. -/
-- Ref: [macdonald1995] https://doi.org/10.1093/oso/9780198534891.001.0001
noncomputable def spectralCorrection (q : ℝ) : ℝ :=
  let hbar_sq := ((q - 1) / q) ^ 2
  Real.arccos (spectralCosArg q) / (8 * hbar_sq)

theorem spectralCorrection_eq (q : ℝ) :
    spectralCorrection q =
      let h := q - 1 / q
      let hbar_sq := ((q - 1) / q) ^ 2
      Real.arccos (1 - 3 * h ^ 4 / 2 - h ^ 6 / 2) / (8 * hbar_sq) := by
  simp only [spectralCorrection, spectralCosArg_eq]

end QOU.BraidKnot.DeltaLambdaSignRule
