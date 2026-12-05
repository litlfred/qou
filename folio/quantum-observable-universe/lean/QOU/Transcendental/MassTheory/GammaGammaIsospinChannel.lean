import QOU.MassTheory.GammaGammaIsospinChannel
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The γγ bond with the isospin projectors: the deuteron floor

The structural facts (the C1 sum rule `μ₊ + μ₋ = μ_G`, the C4/C5 average, and the order
consequences) are proved over a commutative ring in `QOU.MassTheory.GammaGammaIsospinChannel`.
This file keeps the reading of the C1 sign pattern under the live law `B = −α·log μ`: a
`T = 0` channel bound by more than `α·log(1/(μ_G − 1))`.

Archimedean step: T2 signPattern_forces_deuteron_floor (monotonicity of `Real.log`; the
algebraic input is `minus_lt_of_signPattern`, `μ₋ < μ_G − 1`).
-/

namespace QOU.Mass.GammaGammaIsospinChannel

section Binding

/-- **The deuteron floor forced by the C1 sign pattern.** Under the live law
`B = −α·log μ` with `α > 0`: if `μ₊ + μ₋ = μ_G`, the `T = 1` channel is unbound
(`μ₊ > 1`) and the `T = 0` ratio is positive, then the `T = 0` binding exceeds
`α·log(1/(μ_G − 1))`. With `μ_G − 1 = h⁴·c(q)` of order `10⁻³` at the anchor, this is a
deuteron bound by several `α`, which is what the pattern costs under C1. -/
theorem signPattern_forces_deuteron_floor (α μp μm μG : ℝ) (hα : 0 < α)
    (hsum : μp + μm = μG) (hp : 1 < μp) (hm : 0 < μm) :
    α * Real.log (1 / (μG - 1)) < -α * Real.log μm := by
  have hlt : μm < μG - 1 := minus_lt_of_signPattern μp μm μG hsum hp
  have hG1 : 0 < μG - 1 := lt_trans hm hlt
  have hlog : Real.log μm < Real.log (μG - 1) := Real.log_lt_log hm hlt
  rw [one_div, Real.log_inv]
  nlinarith

/-- The same floor stated against a ceiling on the bare deviation: if `μ_G − 1 ≤ ε`,
the C1 sign pattern forces `B_{T=0} > α·log(1/ε)`. -/
theorem signPattern_forces_deuteron_floor_of_le (α μp μm μG ε : ℝ) (hα : 0 < α)
    (hsum : μp + μm = μG) (hp : 1 < μp) (hm : 0 < μm) (hε : μG - 1 ≤ ε) :
    α * Real.log (1 / ε) < -α * Real.log μm := by
  have hlt : μm < μG - 1 := minus_lt_of_signPattern μp μm μG hsum hp
  have hG1 : 0 < μG - 1 := lt_trans hm hlt
  have hmε : μm < ε := lt_of_lt_of_le hlt hε
  have hlog : Real.log μm < Real.log ε := Real.log_lt_log hm hmε
  rw [one_div, Real.log_inv]
  nlinarith

end Binding

end QOU.Mass.GammaGammaIsospinChannel
