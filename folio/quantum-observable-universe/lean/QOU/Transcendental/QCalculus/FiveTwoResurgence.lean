import QOU.Transcendental.QCalculus.FiveTwoResurgence.FiveTwoBorel
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ExistsIsCrit
import QOU.Transcendental.MathlibExt.PowerStateExtension.ExistsPowerExtension

/-!
# The Borel transforms of the state integrals of the knot `5₂`

-- Ref: [garoufalidis-gu-marino2023peacock], [fantini-wheeler2024].

The action of the state integral of `5₂` has three critical points: two complex ones, which belong to the two complex embeddings
of the trace field, and a real one. Each of them gives an asymptotic power series in `b²`. `fiveTwo_borel` finds all singular points
of the three Borel transforms on the sheet over the disc, with integer Stokes constants from the matrices `S⁺`, `S⁻`.

*Why.* The three integrals are defined for `|b| < 1` by the difference equation of order three. As functions of `τ = −b²` they
are given on the left half plane, and combinations of them on the two right quadrants. On the imaginary axis neighbours differ by
a combination of the same functions, with coefficients that are power series in `e^{−2π/|τ|}` (`QCalculus.FiveTwoJumpSeries`). On the
positive real axis they differ by four times the conjugate function. A theorem on such families (`Complex.CauchyHeine`)
turns each term of the difference into one singular point.

The chain: `ImagAxis` … `StateConj` (the relations between the integrals), `RealAxis` … `CrudeJets` (their size), `Rates` … `AxisJump` (the
jumps), `FiveTwoSectors` … `BorelMinus` (the complex saddle points), `ThirdDefs` … `BorelThird` (the real one), `LeadLimit`, `LeadCoeff` and
`ThirdSecond` … `ThirdLead` (the leading coefficients), `VolumeExpo` (the volume), `FiveTwoBorel` (the theorem).

This file shows that the hypotheses of the theorem can be satisfied.

Archimedean step: T3 fiveTwo_hypotheses
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev

/-- **The hypotheses of `fiveTwo_borel` hold:** the critical point, the two analytic functions of `(ζ, b)` and a radius exist. -/
theorem fiveTwo_hypotheses : ∃ (z : ℂ) (p c : ℝ) (G G' : ℂ → ℂ → ℂ) (δ : ℝ), IsCrit z p c ∧ IsPower 2 1 G ∧ IsPower 1 2 G' ∧ 0 < δ ∧
    δ < -(thirdExpo c + (expo z).im) ∧ δ ≤ 2 ∧ δ ≤ -(2 * (expo z).re) := by
  obtain ⟨z, p, c, h⟩ := exists_isCrit
  obtain ⟨G, g1, g2⟩ := exists_power_extension (A := 2) (D := 1) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨G', g1', g2'⟩ := exists_power_extension (A := 1) (D := 2) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨r1, -, r2⟩ := rates h
  obtain ⟨δ, hδ⟩ : ∃ δ, δ = min (-(thirdExpo c + (expo z).im) / 2) (min 2 (-(2 * (expo z).re))) := ⟨_, rfl⟩
  have k : δ ≤ -(thirdExpo c + (expo z).im) / 2 ∧ δ ≤ 2 ∧ δ ≤ -(2 * (expo z).re) := by
    simpa only [le_min_iff] using hδ.le
  refine ⟨z, p, c, G, G', δ, h, ⟨g1, g2⟩, ⟨g1', g2'⟩, ?_, by linarith [k.1], k.2.1, k.2.2⟩
  rw [hδ]
  exact lt_min (by linarith) (lt_min two_pos (by linarith))

end QOU.QCalculus.FiveTwoResurgence
