import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPChannels
import QOU.Transcendental.Observations.BetheLogSeries

/-!
# The 2p Bethe logarithm: the definitions

`sumTwoP p κ` is three times the angular mean of the two channels (weights `1/3` and `2/3`), with the
1s level taken out of the S channel. That level lies below 2p, at `k = 3p²`; its weight times its
energy is `−3p² · 512/(729p³) = −512/(243p)`, and its logarithm is put back in closed form.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open QOU.Observations.BetheLogSeries

/-- `‖v‖² − k⟨v, (H − E + k)⁻¹v⟩` for the S channel without its 1s level, plus twice the D channel. -/
noncomputable def sumTwoP (p κ : ℝ) : ℝ :=
  3 / (4 * p ^ 3) - (κ ^ 2 - p ^ 2) * matPS p κ - 512 / (243 * p) / (3 * p ^ 2 - (κ ^ 2 - p ^ 2))
    + 2 * (3 / (4 * p ^ 3) - (κ ^ 2 - p ^ 2) * matPD p κ)

/-- The part of the 2p integrand with no energy denominator beyond the lowest P level. -/
noncomputable def ratP (z : ℝ) : ℝ :=
  8 * (18922 * z ^ 7 + 457 * z ^ 6 - 2490 * z ^ 5 + 9356 * z ^ 4 + 6812 * z ^ 3 + 2343 * z ^ 2
    + 640 * z + 64) / (243 * z * (1 + z) ^ 8 * (2 * z + 1))

/-- The P level `k = n + 3` of the 2p series: `192 z³ (3 − 11z²) q^{k−2} / ((1 + z)⁸ (k − 2z))`. -/
noncomputable def gTwoP (n : ℕ) (z : ℝ) : ℝ :=
  192 * z ^ 3 * (3 - 11 * z ^ 2) * qq z ^ (n + 1) / ((1 + z) ^ 8 * (n + 3 - 2 * z))

end QOU.Observations.CoulombDipoleResolvent
