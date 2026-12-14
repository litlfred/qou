import QOU.Transcendental.MassTheory.MobiusRegulator.BfhwRegularizationIntegral

/-!
# `MobiusRegulator`, step 3 of 7: `bfhw_regularization_term`

Split from `QOU.Transcendental.MassTheory.MobiusRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MobiusRegulator.lean`.

Archimedean step: T3 bfhw_regularization_term
-/

open Filter Topology intervalIntegral
namespace QOU.MobiusRegulator

/-- **BFHW eq. (3), the signed term.**  The arc-distance term enters
`E_ε(γ)` (eq. (1)) with a minus sign; its contribution is `4 − 2l/ε`. -/
theorem bfhw_regularization_term (l ε : ℝ) (hl : 0 < l) (hε : 0 < ε) :
    -(∫ _u in (0 : ℝ)..l, 2 * ∫ v in ε..l / 2, (v ^ 2)⁻¹) = 4 - 2 * l / ε := by
  rw [bfhw_regularization_integral l ε hl hε]
  ring

end QOU.MobiusRegulator
