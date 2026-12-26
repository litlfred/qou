# H₂⁺ rovibrational levels from the two-centre Coulomb problem and Born–Oppenheimer: findings (2026-12-15, issue 14736)

Scope (a). Conditional on `PressureGreenCoulomb` and the Coulomb scale reading (Bohr survey, 2026-12-15). Nothing wired, no ACCURACY row, no content block, no Lean. Preregistration committed first (`f773fe2c6`): [`2026-12-15-h2plus-born-oppenheimer-preregistration.md`](2026-12-15-h2plus-born-oppenheimer-preregistration.md). Probe: [`computations/probes/h2plus/h2plus_bo_probe.py`](../../../computations/probes/h2plus/h2plus_bo_probe.py) with the solver [`two_centre.py`](../../../computations/probes/h2plus/two_centre.py); witness `h2plus-bo-probe.witness.json`; comparison inputs in `h2plus-inputs.json`. The only model number is μ = m_p/2 from the CAL-2 mass ratio (`codata_2022_source.MASS_RATIO_P_E`).

**Disclosure.** Before the full run, the two-centre solver was checked once at R = 2 a₀ (the P1 literature value) to confirm the recurrence derivation. No level was computed before the full run.

## Result

**All five spectral predictions (P2 to P6) hold, each within 0.06 %, with no fitted parameter.**

| Quantity (cm⁻¹) | Born–Oppenheimer, this probe | Three-body nonrelativistic target (Korobov) | Error |
|---|---|---|---|
| ΔG_{1/2} = E(1,0) − E(0,0) | 2192.0213 | 2191.0995 | +0.042 % |
| G(2) − G(0) | 4256.7099 | 4254.9895 | +0.040 % |
| E(0,1) − E(0,0) | 58.2652 | 58.2320 | +0.057 % |
| E(0,2) − E(0,0) | 174.3310 | 174.2316 | +0.057 % |
| D₀ (v = 0, N = 0) | 21375.9304 | 21379.2923 | −0.016 % |
| ΔG_{1/2} / [E(0,1) − E(0,0)] (unit-free) | 37.62144 | 37.62710 | −0.015 % |

Measured fundamental (Doran et al. 2024): 2191.126 614(17) cm⁻¹; the probe is +0.041 % from it.

Mathematics check P1: U(2 a₀) = −0.602 634 214 494 946 461 5 E_h (Bates–Ledsham–Stewart −0.602 634 214 494 9, agrees to all quoted digits); R_e = 1.997 193 3 a₀ (predicted 1.99719, holds); U(R_e) = −0.602 634 619 E_h. My preregistered U(R_e) = −0.602634 was wrong in the seventh digit (I recalled U(2), not U(R_e)); the computed value agrees with the literature minimum. Recorded as a failed recall, not a failure of the method.

Dunham record (not scored): ω_e = 2324.35 cm⁻¹, B_e = 29.966 cm⁻¹.

Convergence: continued fractions unchanged between depth 120 and 240 at R = 2 and R = 6.5 (difference 0 at 30 digits); levels move by at most 2.7 × 10⁻⁸ cm⁻¹ between the 117-point and 146-point grids.

## Reading
- The step skipped by every earlier diatomic attempt, the electronic curve, is what carries the spectrum. With it, the vibrational ladder bends the right way (anharmonic softening: G(2) − G(0) < 2ΔG_{1/2}) and the rotational ladder has the measured shape, with nothing taken from the braid side except the Coulomb input.
- The residual pattern is the known Born–Oppenheimer one: spacings too large by 4 to 6 × 10⁻⁴, the size of m_e/μ ≈ 1.1 × 10⁻³ times an order-one factor. The next derived corrections are the adiabatic (diagonal) term, computable from the same two-centre wavefunction, and the nonadiabatic term. Both are mathematics of the same Hamiltonian, so the ladder can be pushed toward the three-body values with no new input. Not run here: it would need its own preregistration.
- What is QOU and what is not: everything after the Coulomb Hamiltonian is standard mathematics. The QOU content is the Conditional claim that the Coulomb potential, its α and the CAL-2 mass ratio come from the aether (`PressureGreenCoulomb`). The result shows that claim, if proved, reaches the molecular spectrum at the 10⁻⁴ level at once.

## Non-exactness
The probe uses root finding and eigenvalue iteration, so it is a new crossing of the `nonexact-compute` strangler ratchet (`scripts/strangler-ratchet-diff.py`: `h2plus_bo_probe.py` rootfind 1, precision 1; `two_centre.py` rootfind 2). It does not go on a merge path until the owner decides between admitting it (exclusion line, as for the sodium probe), keeping only the findings, or a certified-interval version.

## Next (each needs a preregistration and, for Lean or content, an owner card)
1. Adiabatic correction from the same wavefunction; HD⁺ and D₂⁺ by the mass ratio alone (targets to be read after preregistration).
2. Lean: Born–Oppenheimer mass-ratio order lemmas (B_e ∝ m_e/μ, ω_e ∝ (m_e/μ)^{1/2}), ring-first.
3. H₂ (two electrons): same two steps, harder electronic step.
