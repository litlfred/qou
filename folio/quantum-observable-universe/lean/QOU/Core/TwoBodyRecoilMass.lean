import Mathlib.Tactic.Ring

/-!
# QOU.Core.TwoBodyRecoilMass — the H + p reduced mass against its nonadiabatic expansion

In the H₂⁺ nonadiabatic step (issue 14736, `computations/probes/h2plus/h2plus_nonadiabatic_probe.py`)
the vibrational kinetic coefficient at large `R` is `1/(2μ) − W/μ²` with `μ = M/2` and `W → 1/8`
(`M = m_p/m_e`), that is `1/M − 1/(2M²) = (2M − 1)/(2M²)`. The exact coefficient for the
separated H atom and proton is `1/(2μ_red)` with `μ_red = M(M + 1)/(2M + 1)`, that is
`(2M + 1)/(2M(M + 1))`. The two agree to order `M⁻³`: their difference is `1/(2M²(M + 1))`.

Clearing the denominators `2M²(M + 1)` turns both facts into ring identities, stated here over
any commutative ring, with no fraction.

## Results (no axiom, no `sorry`)

* `recoil_numerator_gap` — `(2M + 1)·M − (2M − 1)(M + 1) = 1`: the cleared numerators of the
  exact and the expanded coefficient differ by exactly one.
* `reduced_mass_square` — `4 M (M + 1) = (2M + 1)² − 1`, i.e. `μ_red = (2M + 1)/4 − 1/(4(2M + 1))`:
  the reduced mass is `M/2 + 1/4` up to a term of order `1/M`.
-/

namespace QOU.Core.TwoBodyRecoilMass

variable {R : Type*} [CommRing R]

theorem recoil_numerator_gap (M : R) : (2 * M + 1) * M - (2 * M - 1) * (M + 1) = 1 := by ring

theorem reduced_mass_square (M : R) : 4 * M * (M + 1) = (2 * M + 1) ^ 2 - 1 := by ring

end QOU.Core.TwoBodyRecoilMass
