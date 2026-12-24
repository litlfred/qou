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
| Bethe logarithm, 2s | Proved the same way: 10/3 plus one exact series (section 2a). |
| Bethe logarithm, 2p | Proved: `256 ln 2/2187 − 2992/25515` plus one exact series (section 2b). |
| Joining the low and high sums | Proved that the cutoff cancels and which constant is left (section 5). That the bound-state sum splits into these two sums is not proved. |
| Constant 5/6 of the low/high split | Proved, given the sum over the three polarisations of a massive mode. |
| Constant −1/5 (vacuum polarisation) | The integral is proved. The dispersion relation that leads to it is cited. |
| Constant 3/8 (magnetic moment) | On main already, given the cited sum rule of `AnomalousMomentSumRule`. |
| Constant −3/8 (slope of the electric form factor) | Proved, from a sum over real-particle states (section 4). |

Given these constants, the 1s bracket is `ln (Zα)⁻² − ln k₀ + 19/30`, and both the cutoff `K` and the photon
mass `λ` cancel (`LambBracketConstants.bracket_assembly`). Section 4 reaches the same bracket with no photon mass, and without
3/8 or −3/8 as inputs (`LambRealStateSum.bracket_from_states`).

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

## 2a. The Bethe logarithm of 2s

Now `p` is the scale of the 2s state, so `4p²` is one rydberg (times `Z²`), the coupling term is `4p/r`, and the dipole is
`v = r(2 − pr) e^{−pr} = 2 (r e^{−pr}) − p (r² e^{−pr})`.

1. `twoP_ode`: `r² e^{−pr}` is the 2p state, at the same energy as 2s. The resolvent acts on it as `1/(κ² − p²)`. So only
   `r e^{−pr}` needs an integral, and that is the 1s integral `χ` at an independent coupling (`resC_ode`).
2. `resTwo_ode` and `resTwo_unique`: the explicit solution, and its uniqueness for every `κ > p`. The potential is negative on an interval
   when `κ² < 2p²`; the comparison function is the 2p state plus a small constant (`unique_of_supersolution`).
3. `matTwo_eq`: `M₂(κ) = 4 M(κ) − 3/(4p³(κ² − p²))`, with `M` the 1s matrix element taken at the coupling of 2s.
4. `bethe_log_twoS`: with `q = ((1 − z)/(1 + z))²`, as `K → ∞`,

   `ln(K/4p²) − (p/2) ∫₀^K (1/(4p³) − k M₂(√(p² + k))) dk  →  10/3 + Σ_{k ≥ 2} ∫₀¹ 64 z(4z² − 1) q^k / ((1 − z²)³ (k − 2z)) dz`.

   The norm `1/(4p³)` and `⟨v, (H − E)v⟩ = 2/p` are `dipTwo_norm` and `dipTwo_form`.

A numerical evaluation of the right side, outside Lean, gives 2.811769893120563515, by two different quadratures. Jentschura and Mohr
([hep-ph/0405137](https://arxiv.org/pdf/hep-ph/0405137), eq. 5b) print 2.811 769 893 120 563 520(1). The two agree to 17 digits and differ in the
18th by more than the stated error; the cause of that last difference was not looked for.

The 1s lemmas were restated at an independent coupling for this, and the 1s results are now special cases (`resC_ode`, `matC_hasSum`,
`pairing_power`, `energy_cov`, `cutoff_limit`). For `nS` with `n ≥ 3` the integral needs principal values at the lower levels, and is not done.

## 2b. The Bethe logarithm of 2p

The gradient of `u = r² e^{−pr}` has an S part `(3r − pr²) e^{−pr}` and a D part `−pr² e^{−pr}`, with angular weights 1/3 and 2/3.

1. **One ladder step.** `lift_ode`: with `A† = −d/dr + g`, if `y` solves the equation with potential `g² + g′ + c` and source `φ`, then `A†y` solves
   the one with `g² − g′ + c` and source `A†φ`. With `g = 2p − 1/r` it goes from the P wave to the S wave, and with `g = 2/r − p` to the D wave. So both
   resolvents come from the P wave solution of section 2a (`resPS_ode`, `resPD_ode`).
2. **Uniqueness.** `resPD_unique` for every `κ > p`. `resPS_unique` for every `κ > p` except `κ = 2p`, the 1s level.
3. **Matrix elements.** With `k = κ² − p²` and `M` the P wave matrix element,
   `‖v‖² − k M_S = (3/p − 4p²kM)/(3p² − k)` (`matPS_eq`) and `‖v‖² − k M_D = 16p²M − 3/(pk)` (`matPD_eq`).
4. **The 1s level** lies below 2p, so the integral over `k` has a pole at `k = 3p²`. Its weight is `512/(729p³)`
   (`twoP_oneS_overlap`). It is taken out and put back as `ln(K − 3p²) − ln(3p²)`, the principal value.
5. `bethe_log_twoP`: with the 2s normaliser, the limit as `K → ∞` is

   `256 ln 2/2187 − 2992/25515 + (1/9) Σ_{k ≥ 3} ∫₀¹ 192 z³ (3 − 11z²) q^{k−2} / ((1 + z)⁸ (k − 2z)) dz`.

   There is no logarithm of `K`, because the S and D parts cancel at large `k`.

A numerical evaluation outside Lean gives −0.0300167086302129. The value quoted in the literature is `ln k₀(2P) = −0.030 016 708 630 …`
(from memory, not re-read).

## 3. The constants of the bracket

* **5/6.** `LambBracketConstants/MassiveModeIntegral` gives the integral over a massive mode exactly at every
  cutoff `K`, and `MassiveModeLimit` its constant, `1 − 1/(3(d − 1))` in `d` dimensions, so 5/6 for `d = 3`.
* **−1/5.** `UehlingContactIntegral`: `∫₄^∞ (1 + 2/t) √(1 − 4/t) dt/t² = 1/5`.
* **Assembly.** `matching_constant` and `bracket_assembly`, over a commutative ring. The slope constant −3/8 is a named
  hypothesis of this theorem; section 4 proves it.

`19/30 = 5/6 − 1/5`; the two terms `3/8` and `−3/8` cancel for the 1s state.

## 4. The constant −3/8, from real-particle states

The owner allowed this route for −3/8 on 2026-12-23. It is second-order perturbation theory for an electron in a weak
static charge, with the negative-energy states filled, as in Kroll and Lamb and in French and Weisskopf. Each
electron, positron and photon has its real mass, the photon has two polarisations and no mass, and the Coulomb interaction
is instantaneous. Energy is not conserved in the intermediate states.

Files: `Observations/LambRealStateSum/` (commutative ring) and `Transcendental/Observations/LambRealStateSum/` (real).

1. `Mode` is one photon momentum `k`, with `m = 2` and `k = x − 1/x`; every energy denominator is an inverse supplied with its
   equation. The electron goes from momentum `−2t(a, b)` to `2t(a, b)`, with `t³ = 0` and `b` along the photon.
2. `Mode.mode_sum`: the change of the charge matrix element is `(a² g_x + b² g_z) t²`, with `g_x`, `g_z` explicit. The orders zero
   and one vanish, so the charge is not changed. `modeAlong` shows the hypotheses can be met with `t² ≠ 0`.
3. `Mode.free_electron`: the mass operator `δβ + m_x α_x p_x + m_z α_z p_z` is fixed by asking that a free electron keep its energy to
   second order in its momentum, for each photon momentum.
4. `radial`: `2g_x + g_z = −x(17x¹⁰ + 71x⁸ + 4x⁶ + 24x⁴ + 11x² + 1) / (2(x² − 1)³(x² + 1)⁵)`.
5. `high_energy_integral`: the sum over `k > K`, exact at every cutoff. With `X − 1/X = 2K/m` it is

   `−ln(2K/m) + ln X + (27X⁶ + 99X⁴ + 37X² − 3)/(24X²(X² + 1)³)`.
6. `high_energy_constant`: as `K → 0` the sum is `ln(m/2K) + 5/6`.
7. `slope_constant`: this 5/6 holds the slope of the electric form factor and the magnetic part 3/8 together. In terms of a photon mass
   (matching constant 5/6 of section 3) the slope alone has the constant `5/6 − 5/6 − 3/8 = −3/8`.

**The mass operator matters.** If only `δβ` is subtracted, the same sum gives 23/24 in place of 5/6. The difference, 1/8,
is the change of the kinetic energy that a cutoff on `|k|` leaves behind, since such a cutoff is not covariant. The term `α·p`
removes it. This is the point at which French and Weisskopf introduce their mass operator. The values 23/24 and 1/8 were computed in
exact arithmetic and are not in Lean.

## 5. Joining the two sums at the cutoff

`cutoff_scale` says that the low-energy sum of section 2 depends on the cutoff only through its size in rydbergs. `cutoff_join` then adds it to
the high-energy sum of section 4, with electron mass 1, `p = Zα` and `k = 2K`. For any family of cutoffs with `K → 0` and `K/p² → ∞`,

`low + high − ln(1/p²)  →  5/6 − (2 + 4 ln 2 + Σ (2/k − I_k))`.

No particular dependence of `K` on `Zα` is assumed, and the logarithms of `K` cancel exactly, before any limit. This is the 1s case.

### What is missing

What it does not prove is that the full sum over the states of a bound electron equals low plus high up to terms that vanish. In units `m = 1`, and
after the factor `α(Zα)⁴` is taken out, two estimates are needed, for one family `K` with `(Zα)² ≪ K ≪ 1`:

* **Below `K`:** the full second-order sum for the Dirac electron in the Coulomb field, less its free-electron part, differs from the dipole sum of section 2
  by a term that tends to 0. This covers the photon's wavelength, recoil, spin and the negative-energy states.
* **Above `K`:** the same sum differs from the free scattering sum of section 4, taken at first order in the Coulomb field, by a term that tends to 0. This covers
  the higher orders of the binding.

Given both, `cutoff_join` gives the whole result at once, so nothing else is missing for 1s.

Hainzl and Seiringer ([math-ph/0205044](https://arxiv.org/pdf/math-ph/0205044)) prove a theorem of this kind for the nonrelativistic electron (the Pauli–Fierz model):
to leading order in `α` the shift is finite once the mass is renormalised, and for small `Zα` it agrees with Bethe's formula. They do not use the dipole approximation.
Their model has no positrons, so it gives neither 5/6 nor 19/30. A search on 2026-12-23 found no proof of the relativistic statement. It was a short search,
so this is not evidence that none exists.

## What is chosen, and what is open

Modelling choices:

1. The photon is a massless gauge field (a vector potential) in 3+1 dimensions.
2. It couples minimally, in the dipole approximation, and at second order, with one photon present.
3. The term of the free electron is subtracted (mass renormalisation).
4. The potential is Coulomb, with its given size.
   For section 4: the negative-energy states are filled (hole theory), and the electron obeys the Dirac equation.
5. Section 3 joins the low and high parts with a small photon mass, a device that cancels. Section 4 does without it.

Open or cited:

1. The dispersion relation with the pair-production rate behind −1/5 is cited, not proved. The sum rule behind 3/8 is cited too, but the
   bracket no longer uses it. It is used only to split 5/6 into the magnetic part and −3/8.
2. That the sum over the states of a bound electron splits at `K`, with `(Zα)² m ≪ K ≪ m`, into the low-energy sum of section 2 and the
   high-energy sum of section 4 is the standard argument, and is not proved. Given the two sums, their joining is proved (section 5).
3. Excited states other than 2s and 2p. (The measure `μ` of section 2 is on the branch named there, not yet on main.)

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

* P. Labelle and S. M. Zebarjad, [hep-ph/9611313](https://arxiv.org/pdf/hep-ph/9611313). In the Coulomb gauge with time-ordered perturbation theory it
  finds `ln(m/2Λ) + 11/24` for the slope part, with `11/24 = −3/8 + 5/6`. Section 4 agrees, since `5/6 = 11/24 + 3/8`.
* J. B. French and V. F. Weisskopf, [Phys. Rev. 75 (1949) 1240](https://journals.aps.org/pr/abstract/10.1103/PhysRev.75.1240), abstract only.
  It uses conventional perturbation theory with a mass operator fixed by the free-electron self-energy and a covariant level shift.
* H. Bethe, [Phys. Rev. 72 (1947) 339](https://www.physics.umd.edu/grt/taj/624c/Bethe1947.pdf). It takes `K = m` and leaves the relativistic value open.

Cited from memory, not re-read:
[Kroll and Lamb](https://link.aps.org/doi/10.1103/PhysRev.75.388), Phys. Rev. 75 (1949) 388;
[Eides, Grotch and Shelyuto](https://arxiv.org/abs/hep-ph/0002158).

What is new here, as far as this search shows, is the Lean proof and the ring-level form, not the physics.
