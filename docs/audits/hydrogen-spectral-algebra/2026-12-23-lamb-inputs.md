# The Lamb shift inputs: photon, Bethe logarithm, constants of the bracket

Date: 2026-12-23. Continues `2026-12-23-coulomb-derivation-gaps.md`, which left these three
inputs open. Asked by the owner: "Can we close any deivation gaps in the
mass/binding/beta/alpha/balmer/lamb shift work?"

All Lean below is sorry-free. Algebra is over commutative rings, without division; analytic
statements are real and sit under `QOU/Transcendental/`. No measured value enters. Lamb results stay
out of the paper (owner ruling 2026-12-14).

## Result

| Input | Status |
|---|---|
| Two polarisations | Proved from a massless gauge field in 3+1 dimensions. That the photon is such a field is a modelling choice. |
| Bethe logarithm, 1s | Proved as an exact series, from the radial Coulomb equation alone. |
| Constant 5/6 of the low/high split | Proved, given the sum over the three polarisations of a massive mode. |
| Constant −1/5 (vacuum polarisation) | The integral is proved. The dispersion relation that leads to it is cited. |
| Constant 3/8 (magnetic moment) | On main already, given the cited sum rule of `AnomalousMomentSumRule`. |
| Constant −3/8 (slope of the electric form factor) | **Open. It is a hypothesis.** |

Given these constants, the 1s bracket is `ln (Zα)⁻² − ln k₀ + 19/30`, and both the cutoff `K` and the photon
mass `λ` cancel (`LambBracketConstants.bracket_assembly`).

## 1. The photon

`Observations/PhotonPolarisationCount` and `Observations/PhotonPolarisationSum`, over any commutative ring, with 2 not assumed invertible.

* `physEquiv`: `k^⊥/⟨k⟩` is isomorphic to `{k, n}^⊥`, the transverse vectors; `phys_isometry` says the
  form is preserved.
* `transverse_rank`: the transverse space has rank two less than the space, when it is free.
  `two_polarisations`: from 4 this gives 2.
* `conserved_sum`: for a conserved current the sum over polarisations is `δᵢⱼ − kᵢkⱼ` on a unit `k`.
* `average_projector`: its angular mean is `(d − 1)/d`, so 2/3 in three dimensions.

## 2. The Bethe logarithm of 1s

Units: the energy variable is `k = κ² − p²`, which is `2μ` times the photon energy, and `p²` is one rydberg.
In the radial function `u = rR` at `ℓ = 1`, the dipole of the ground state is `v = r e^{−pr}`
(`CoulombDipoleResolvent.grad_ground`), and
`T_κ = −d²/dr² + 2/r² − 2p/r + κ²`. All names are in `Transcendental/Observations/CoulombDipoleResolvent`.

1. `resolvent_ode`: an explicit integral `χ` solves `T_κ χ = v`. The ring identity behind it is `kernel_identity`.
2. `resS_unique`: for `κ ≥ p > 0` it is the only solution that vanishes at 0 and at infinity.
3. `integrand_eq`: with `y = p/κ` and `0 < y < 1`, the integrand of the cutoff integral equals, term by term, the
   integrand of the series already in `BetheLogSeries`.
4. `bethe_log_oneS`: with `M(κ) = ⟨v, χ_κ⟩`, as `K → ∞`,

   `ln(K/p²) − p ∫₀^K (1/(4p³) − k M(√(p² + k))) dk  →  2 + 4 ln 2 + Σ_{k ≥ 1} (2/k − I_k)`.

   Each `I_k` is a rational number plus a rational multiple of `ln(2k/(k − 1))` for `k ≥ 2` (`I1S_closed`).

This closes the link that `2026-12-19-bethe-log-so42-findings.md` recorded as open for 1s. The so(4,2) integral is not used,
and neither is completeness of the hydrogen states.

**Reading it as a mean over states** does need the spectral theorem. `bethe_log_sum_over_states`
takes a finite measure `μ` on `x > 0` with total mass `1/(4p³)`, first moment `1/p`, `x ln x` integrable, and
`∫ dμ/(x + k) = M(√(p² + k))` for all `k > 0`. It concludes
`p ∫ x ln(x/p²) dμ = 2 + 4 ln 2 + Σ (2/k − I_k)`. The mass and the first moment are proved to be `‖v‖²`
and `⟨v, T_p v⟩` (`DipoleNorm`, `DipoleForm`). The existence of `μ` is a hypothesis
here. The thread "Prove hydrogen spectrum is complete" reports it proved, on the branch `claude/project-thread-5b6um8`
that builds on this one: `DipoleStates.dipole_resolution` gives the measure, and `DipoleStates.bethe_log_states` writes the
left side as a sum over the P levels plus an integral over the continuum.

Excited states are not covered. For `nS` with `n ≥ 3` the integral needs principal values at the lower levels.

## 3. The constants of the bracket

* **5/6.** `LambBracketConstants/MassiveModeIntegral` gives the integral over a massive mode exactly at every
  cutoff `K`, and `MassiveModeLimit` its constant, `1 − 1/(3(d − 1))` in `d` dimensions, so 5/6 for `d = 3`.
* **−1/5.** `UehlingContactIntegral`: `∫₄^∞ (1 + 2/t) √(1 − 4/t) dt/t² = 1/5`.
* **Assembly.** `matching_constant` and `bracket_assembly`, over a commutative ring. The slope constant −3/8 enters as a named
  hypothesis.

`19/30 = 5/6 − 1/5`; the two terms `3/8` and `−3/8` cancel for the 1s state.

## What is chosen, and what is open

Modelling choices:

1. The photon is a massless gauge field (a vector potential) in 3+1 dimensions.
2. It couples minimally, in the dipole approximation, and at second order, with one photon present.
3. The term of the free electron is subtracted (mass renormalisation).
4. The potential is Coulomb, with its given size.
5. The low and high parts are joined with a small photon mass. It is a device of the calculation and cancels.

Open or cited:

1. **−3/8.** The textbook route is a loop with a virtual photon, which the owner's ruling of 2026-11-16 excludes. The other known
   route is the second-order sum of Kroll and Lamb and of French and Weisskopf. There the electron and photon of each intermediate state are on their mass
   shells, and energy is not conserved in that state. Whether QOU accepts that sum is a question for the owner. The Bethe logarithm above is the
   low-energy part of the same kind of sum.
2. The sum rule behind 3/8, and the dispersion relation with the pair-production rate behind −1/5, are cited, not proved.
3. The excited states. (The measure `μ` of section 2 is on the branch named there, not yet on main.)

## Literature

Opened for this note:

* U. Jentschura and P. Mohr, [quant-ph/0504001](https://arxiv.org/pdf/quant-ph/0504001). It defines the Bethe logarithm through the
  Schrödinger–Coulomb propagator, as an integral over one variable, and also as a spectral expression. Its worked example is 4P. The use of
  the Coulomb resolvent is therefore classical.
* G. Alber, [arXiv 2604.06806](https://arxiv.org/pdf/2604.06806). It uses SU(1,1) matrix elements in place of a sum over
  states, and solves no radial equation.
* [hep-ph/0101197](https://ar5iv.labs.arxiv.org/html/hep-ph/0101197), "Everyone makes mistakes − including Feynman". It recalls Feynman's error in
  matching the nonrelativistic and relativistic parts, found by French. The missing piece is the longitudinal
  polarisation of the massive photon, which is why the sum over three polarisations matters for 5/6.

Cited from memory, not re-read: Bethe, Phys. Rev. 72 (1947) 339;
[Kroll and Lamb](https://link.aps.org/doi/10.1103/PhysRev.75.388), Phys. Rev. 75 (1949) 388; French and Weisskopf, Phys. Rev. 75 (1949) 1240;
[Eides, Grotch and Shelyuto](https://arxiv.org/abs/hep-ph/0002158).

What is new here, as far as this search shows, is the Lean proof and the ring-level form, not the physics.
