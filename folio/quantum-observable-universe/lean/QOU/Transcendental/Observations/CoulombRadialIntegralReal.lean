import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Integrable
import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Moments
import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Rule
import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Boundary
import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Positive

/-!
# QOU.Transcendental.Observations.CoulombRadialIntegralReal — the radial integrals over `ℝ`

`QOU.Observations.CoulombRadialIntegral` and `CoulombContact` are stated for any functional that
integrates by parts (`IsRadialIntegral`, `IsBoundaryIntegral`). The integral itself is analytic and
kept here, behind the transcendental boundary: for `a > −1` and `c > 0`,

  `radialReal a c Q = ∫₀^∞ r^a e^{−cr} Q(r) dr`

is such a functional (`isRadialIntegral_real`, `isBoundaryIntegral_real`) with `radialReal a c 1 ≠ 0`
(`radialReal_one_pos`). So the averages proved there are the averages of the hydrogen states, and
the hypotheses are not vacuous. The integration-by-parts rule is the recurrence of the Gamma
function. One archimedean statement per module.
-/
