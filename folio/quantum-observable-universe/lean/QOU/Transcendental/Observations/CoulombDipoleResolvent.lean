import QOU.Observations.CoulombDipoleResolvent
import QOU.Transcendental.Observations.BetheLogSeries
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# The Coulomb resolvent on an exponential: the definitions

The radial Coulomb operator `T u = −u″ + ν(ν − 1)u/r² − 2βκ u/r + κ² u` (`ν = ℓ + 1`) is inverted on
`r^{ν−1} e^{−pr}` by one explicit integral, with no sum over states. Each result is its own module:

* `ResolventOde` (`resolvent_ode`): `T χ = 2κ (1 − t)^{−2ν} r^{ν−1} e^{−pr}` for real `ν > β`;
* `ResolventUnique` (`resS_unique`): it is the only solution that vanishes at `0` and at `∞`;
* `Pairing`, `MatrixElementSeries`: the matrix element, as an integral and as a series;
* `BetheIntegrand` (`integrand_eq`): for 1s, with `y = p/κ`, the integrand of the low-energy shift is
  the sum of the terms `gq k y` of the 1S Bethe-log series, exactly, at every `0 < y < 1`;
* `BetheLogOneS` (`bethe_log_oneS`): hence the Bethe logarithm of 1s, defined by the resolvent, is
  `2 + 4 ln 2 + Σ_k (2/k − I_k)`. Neither completeness of the spectrum nor the so(4,2) integral is used;
* `SpectralBridge`, `SumOverStates`: for a spectral measure of the dipole, the same number is the usual
  logarithmic mean over states. Completeness is what supplies such a measure.

Energies are `k = κ² − p²`, that is `2μ` times the photon energy; `p²` is one rydberg.
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory Set

/-- The scale `λ(s) = κ (1 + ts)/(1 − ts)` of the kernel; `λ(0) = κ`, `λ(1) = κ (1 + t)/(1 − t)`. -/
noncomputable def lam (κ t s : ℝ) : ℝ := κ * (1 + t * s) / (1 - t * s)

/-- The weight `s^{ν−β−1} (1 − ts)^{−2ν}`; `β` is the coupling in units of `κ`. -/
noncomputable def wt (ν β t s : ℝ) : ℝ := s ^ (ν - β - 1) * (1 - t * s) ^ (-(2 * ν))

/-- `∫₀¹ wt(s) λ(s)^j e^{−λ(s) r} ds`. -/
noncomputable def moment (ν β κ t : ℝ) (j : ℕ) (r : ℝ) : ℝ :=
  ∫ s in (0:ℝ)..1, wt ν β t s * lam κ t s ^ j * exp (-(lam κ t s * r))

/-- The solution `χ(r) = r^ν ∫₀¹ wt(s) e^{−λ(s) r} ds` of `T χ = 2κ (1 − t)^{−2ν} r^{ν−1} e^{−pr}`. -/
noncomputable def chi (ν β κ t r : ℝ) : ℝ := r ^ ν * moment ν β κ t 0 r

/-- The chart `t = (p − κ)/(p + κ)` of a state of scale `p` seen at scale `κ`. -/
noncomputable def tS (p κ : ℝ) : ℝ := (p - κ) / (p + κ)

/-- The radial part `r e^{−pr}` of the gradient of the 1s state of scale `p` (P wave, `u = rR`). -/
noncomputable def dip (p r : ℝ) : ℝ := r * exp (-(p * r))

/-- The solution of `−χ″ + 2χ/r² − 2pχ/r + κ²χ = r e^{−pr}`: the resolvent on the 1s dipole. -/
noncomputable def resS (p κ r : ℝ) : ℝ := (1 - tS p κ) ^ 4 / (2 * κ) * chi 2 (p / κ) κ (tS p κ) r

/-- The matrix element `⟨v, (T_κ)⁻¹ v⟩` of the resolvent on the 1s dipole `v = r e^{−pr}`. -/
noncomputable def matS (p κ : ℝ) : ℝ := ∫ r in Ioi (0:ℝ), dip p r * resS p κ r

end QOU.Observations.CoulombDipoleResolvent
