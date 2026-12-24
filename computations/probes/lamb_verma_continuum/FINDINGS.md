# Verma-module continuation of the q-Coulomb continuum: findings

Preregistration `PREREGISTRATION.md` (commit `ae8da6c09`, pushed before any code). Probe
`verma_continuum_probe.py`, output `verma_continuum_probe.out.txt`, witness
`verma-continuum.witness.json`. mpmath at the precision module's dps; q0 from `q_parameter`.

## Result

| | a | eta_max | E_th (hartree) | ln k0 - 2.98412855576549761 | TRK - 1 | (E2-E1)/(E3-E1) rel. dev. |
|---|---|---|---|---|---|---|
| q = 1.01 | 4.98e-3 | 315.7 | 1.24e-5 | 1.26e-5 | -7.8e-6 | 2.0e-10 |
| q = 1.001 | 5.00e-4 | 3143 | 1.25e-7 | 1.28e-7 | -7.9e-8 | 2.1e-14 |
| q = 1.0001 | 5.00e-5 | 31417 | 1.25e-9 | 1.40e-9 | -7.9e-10 | 2.1e-18 |
| q0, main (a = ln q0 / 2) | 0.0522 | 30.11 | 1.362e-3 | **1.389e-3** (0.047 %) | -8.6e-4 | 2.45e-6 |
| q0, secondary (a = ln q0) | 0.1043 | 15.05 | 5.463e-3 | 5.557e-3 (0.19 %) | -3.4e-3 | 3.86e-5 |

- **P1 held.** The continuation n -> i eta gives E(eta) = sinh^2(a)/(2 sin^2(a eta)): the
  continuum starts at E_th = sinh^2(a)/2 > 0 and eta runs over the compact interval
  (0, pi/(2a)]. The threshold region k -> 0 that made the real-q q-Gamma weight diverge
  (`lamb_q_continuum`) is not there.
- **P2 held.** ln k0(q) is finite at every q tested and tends to the classical value
  monotonically, with shift of order a^2 (1.26e-5, 1.28e-7, 1.40e-9).
- **P3 failed for the main choice** (shift 0.047 %, predicted > 0.1 %); held for the secondary.
- **P4 failed as stated, and was ill-posed.** The TRK sum Sum f does not involve the energies, so
  deforming only the energies cannot change it; its deviation here is just the strength of the
  continuum beyond eta_max that the compact domain cuts off (erratum: the energy-weighted sum
  rule, `dipole_sum`, is the one that moves: 1.33554 vs 4/3 at q0).
- **P5 failed for the main choice** (2.45e-6 < 1e-4), held for the secondary.

Post-hoc check, not preregistered (`lyman_high_n_posthoc.py`, `.out.txt`): the ratios
(E_n - E_1)/(E_2 - E_1) for n = 3..40 deviate from the rational Coulomb values by up to
4.5e-4 (main, n = 40) and 3.0e-3 (secondary), and exceed the 4.4e-6 bound on measured Lyman
ratios (PR 14119, measured comparison) from n = 4 (main) and n = 3 (secondary). The reason is
structural: sinh(a n) departs from a n once n is of order 1/a, about 19 at q0.

## Reading

The Verma continuation is the first q-object in the Lamb series that carries a well-defined
continuum: finite, with the right q -> 1 limit, a positive threshold and a compact spectral
parameter, as the real-q principal series should have. It shifts ln k0 by only 1.4e-3 at q0.
But the same deformation moves the Rydberg levels at n of order 1/a, and with a of order
ln q0 that is excluded by the Lyman series. So a q-deformed atomic continuum is only admissible
if the atomic deformation scale is far below ln q0, which is the vertex-weight-1 statement again:
the q-structure is invisible in the atomic Lamb loop. The 1/pi loop measure that the Schwinger
term and the 11/24 matching need is still not supplied by any q-object tested. Scope (a): one
family N_a(n) = sinh^2(a n)/sinh^2(a), two values of a, classical strengths. Nothing wired.
