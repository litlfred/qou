import QOU.Transcendental.Observations.BetheLogSeries

/-!
# The 2s Bethe logarithm: the definitions

In the variable `z = p/κ` the 2s integrand is a rational function `ratTwo z` minus one series over
the levels `k = n + 2` of the P wave, with energy denominators `k − 2z`.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open QOU.Observations.BetheLogSeries

/-- The part of the 2s integrand with no energy denominator. -/
noncomputable def ratTwo (z : ℝ) : ℝ :=
  2 * (19 * z ^ 3 - z ^ 2 - 3 * z + 1) / (z * (1 + z) ^ 5)

/-- The level `k = n + 2`: `64 z (4z² − 1) q^k / ((1 − z²)³ (k − 2z))`, with the factor `q²` cleared. -/
noncomputable def gTwo (n : ℕ) (z : ℝ) : ℝ :=
  64 * z * (4 * z ^ 2 - 1) * (1 - z) * qq z ^ n / ((1 + z) ^ 7 * (n + 2 - 2 * z))

end QOU.Observations.CoulombDipoleResolvent
