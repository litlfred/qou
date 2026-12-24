import QOU.Transcendental.MassTheory.MobiusRegulator.IntegralInvSqOfPos

/-!
# `MobiusRegulator`, step 2 of 7: `bfhw_regularization_integral`

Split from `QOU.Transcendental.MassTheory.MobiusRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MobiusRegulator.lean`.

Archimedean step: T3 bfhw_regularization_integral
-/

open Filter Topology intervalIntegral
namespace QOU.MobiusRegulator

/-- **BFHW eq. (3), the integral as printed.**  For a closed curve of
arclength `l > 0` and cutoff `ε > 0`,
`∫₀^l [2 ∫_ε^{l/2} v⁻² dv] du = 2l/ε − 4`.  (BFHW work with `ε < l/2`; the
oriented interval integral makes the identity hold for every `ε > 0`, so that
hypothesis is not needed and is not assumed.) -/
theorem bfhw_regularization_integral (l ε : ℝ) (hl : 0 < l) (hε : 0 < ε) :
    ∫ _u in (0 : ℝ)..l, 2 * ∫ v in ε..l / 2, (v ^ 2)⁻¹ = 2 * l / ε - 4 := by
  rw [integral_inv_sq_of_pos hε (by linarith), intervalIntegral.integral_const,
    smul_eq_mul]
  have hε0 : ε ≠ 0 := hε.ne'
  have hl0 : l ≠ 0 := hl.ne'
  field_simp
  ring

end QOU.MobiusRegulator
