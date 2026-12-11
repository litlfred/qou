import QOU.Information.IdealGasSiteCounting

/-!
# The quantum pressure, well formed: traced Boltzmann elements, `Conf(U)`, one-site volume step

`def:quantum-pressure` (information-theory chapter) writes `Z_q(U) = tr_Ad Σ_K e^{-β S_q(K)}`.
As written the trace is applied to a sum of scalars, and `Conf(U)`, the exponential and
`∂/∂V_q` are left undefined. This file supplies the ring-level objects that make the
definition well formed, reusing the divided-power site counting of
`QOU.Information.IdealGasSiteCounting` (owner rulings 2026-11-29, 2026-12-03: divided powers
until the archimedean layer).

Data, over a commutative ring `R`:
* an additive group `H` of algebra elements (the Hecke tower `H_∞(q)`), and an additive trace
  `tr : H →+ R` (the Jones–Markov trace `tr_M`; only additivity is used, so any `R`-linear
  trace qualifies);
* a finite set `S` of one-fibre knot states, with a Boltzmann element `b s ∈ H` for each
  (the element whose trace is the state's weight; at the archimedean layer, `e^{-β S_q}` in
  divided powers, `Σ_n γ_n(-β S_q)`);
* the region is a finite set of `U` sites, and the quantum volume is the site count.

`Conf_N(U)` is the set of assignments of a site and a state to each of `N` knots,
`(Fin U × S)^N`, taken up to permutation of the knots. Its partition function is the divided
power `Z_N(U) = γ_N(U z)` of the traced fugacity `z = tr(Σ_s b s)`.

Proved (sorry-free):
* `tracedFugacity_eq_sum` — the trace is applied to an algebra element; it equals the sum of
  the traced weights, so `tr` of a sum is never a trace of scalars.
* `partitionSum_traced` — the sum over labelled configurations of the product of traced
  weights is `(U z)^N`.
* `factorial_mul_partitionZ` — `N! · Z_N(U)` is that labelled sum: `Z_N(U)` counts `Conf_N(U)`.
* `partitionZ_scaling` — `U^N Z_N(U') = U'^N Z_N(U)`: the one-site volume step, division-free.

The volume derivative is then the derivative in the site count of the real extension of
`F = -T log Z`, at the archimedean layer: `QOU.Information.IdealGasSiteCounting.freeEnergyExt`,
`freeEnergy_eq` (agreement at every positive site count) and `pV_eq_NT` (`-V dF/dV = N T`), in
`QOU/Transcendental/Information/IdealGasFreeEnergy.lean`.

What is NOT claimed: no value of any weight, temperature or volume; no interaction between
knots (the knots here are independent, so the boundary term of `rem:quantum-pressure-remark`
is not constructed).
-/

namespace QOU.Information.QuantumPressureWellFormed

open Finset QOU.Information.IdealGasSiteCounting

variable {R : Type*} [CommRing R] {H : Type*} [AddCommGroup H]
variable {S : Type*} [Fintype S]

/-- The traced fugacity `z = tr(Σ_s b s)`: the trace of an algebra element. -/
def tracedFugacity (tr : H →+ R) (b : S → H) : R := tr (∑ s, b s)

/-- The trace of the summed Boltzmann elements is the sum of the traced weights. -/
theorem tracedFugacity_eq_sum (tr : H →+ R) (b : S → H) :
    tracedFugacity tr b = onePart (fun s => tr (b s)) := by
  simp [tracedFugacity, onePart, map_sum]

/-- The labelled configuration sum of traced weights over `(Fin U × S)^N` is `(U z)^N`. -/
theorem partitionSum_traced (tr : H →+ R) (b : S → H) (N U : ℕ) :
    partitionSum N U (fun s => tr (b s)) = ((U : R) * tracedFugacity tr b) ^ N := by
  rw [partitionSum_eq, tracedFugacity_eq_sum]

variable {I : Ideal R} (hI : DividedPowers I)

/-- The partition function on `Conf_N(U)`: the divided power `γ_N(U z)`. -/
def partitionZ (tr : H →+ R) (b : S → H) (N U : ℕ) : R :=
  dpPartition hI N U (tracedFugacity tr b)

/-- `N! · Z_N(U)` is the labelled configuration sum: `Z_N(U)` counts configurations up to
permutation of the `N` knots. -/
theorem factorial_mul_partitionZ (tr : H →+ R) (b : S → H) (N U : ℕ)
    (hz : tracedFugacity tr b ∈ I) :
    (N.factorial : R) * partitionZ hI tr b N U = partitionSum N U (fun s => tr (b s)) := by
  rw [partitionZ, tracedFugacity_eq_sum] at *
  exact factorial_mul_dpPartition hI N U _ hz

/-- **One-site volume step, division-free.** `U^N Z_N(U') = U'^N Z_N(U)`. -/
theorem partitionZ_scaling (tr : H →+ R) (b : S → H) (N U U' : ℕ)
    (hz : tracedFugacity tr b ∈ I) :
    (U : R) ^ N * partitionZ hI tr b N U' = (U' : R) ^ N * partitionZ hI tr b N U :=
  dpPartition_scaling hI N U U' _ hz

end QOU.Information.QuantumPressureWellFormed
