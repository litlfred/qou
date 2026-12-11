import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/-!
# QOU.Core.BetaRecoilEndpoint — the electron endpoint in `n → p e ν̄`

In units where `c = 1` and the neutrino is massless, the largest total electron energy `E`
in neutron β decay is reached when the proton and the antineutrino move together, so their
invariant mass is `m_p`. Division-free, that endpoint is fixed by

  `2 m_n E = m_n² − m_p² + m_e²`.

* `recoilEndpoint_spec`: under that relation, `(m_n − E)² − (E² − m_e²) = m_p²`.
* `massDiff_sub_recoilEndpoint`: the mass difference overstates `E` by exactly
  `((m_n − m_p)² − m_e²) / (2 m_n)`, i.e. `2 m_n ((m_n − m_p) − E) = (m_n − m_p)² − m_e²`.
* `recoilEndpoint_le_massDiff`: when the decay is open (`0 ≤ m_e ≤ m_n − m_p`, `m_n > 0`),
  `E ≤ m_n − m_p`.

This is the endpoint of the phase-space integral in
`QOU.Transcendental.StandardModel.NeutronPhaseSpaceIntegral`. The masses are variables; no
measured value enters.
-/

namespace QOU.Core.BetaRecoilEndpoint

variable {R : Type*} [CommRing R]

/-- At the endpoint the proton–neutrino system has invariant mass `m_p`. -/
theorem recoilEndpoint_spec (mn mp me E : R) (hE : 2 * mn * E = mn ^ 2 - mp ^ 2 + me ^ 2) :
    (mn - E) ^ 2 - (E ^ 2 - me ^ 2) = mp ^ 2 := by
  linear_combination -hE

/-- The mass-difference endpoint exceeds the recoil endpoint by
`((m_n − m_p)² − m_e²) / (2 m_n)`, stated without division. -/
theorem massDiff_sub_recoilEndpoint (mn mp me E : R)
    (hE : 2 * mn * E = mn ^ 2 - mp ^ 2 + me ^ 2) :
    2 * mn * ((mn - mp) - E) = (mn - mp) ^ 2 - me ^ 2 := by
  linear_combination -hE

/-- When the decay is open, the recoil endpoint is at most the mass difference. -/
theorem recoilEndpoint_le_massDiff {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (mn mp me E : K) (hE : 2 * mn * E = mn ^ 2 - mp ^ 2 + me ^ 2)
    (hmn : 0 < mn) (hme : 0 ≤ me) (hopen : me ≤ mn - mp) :
    E ≤ mn - mp := by
  have h := massDiff_sub_recoilEndpoint mn mp me E hE
  have hnum : 0 ≤ (mn - mp) ^ 2 - me ^ 2 := by nlinarith
  nlinarith
end QOU.Core.BetaRecoilEndpoint
