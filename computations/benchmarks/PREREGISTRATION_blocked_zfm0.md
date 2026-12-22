# Preregistration of the blocked zero-fit benchmarks (milestone qou-zfm0), 2026-12-19

Each bean below has its observable and pass test fixed here, so that when a route exists it is scored against a target
chosen before the route. **None is run today: no QOU route exists, so there is nothing to compare.** Nothing here closes
a bean. Measured values appear nowhere in this file.

| Bean | Observable (dimensionless) | Pass test | Missing QOU input |
|---|---|---|---|
| qou-zf1b | O1 (E(2P3/2) - E(2P1/2)) / (R_inf h c) vs alpha^2/16; O2 A(3->2)/A(4->2) Einstein-A ratio | O1 within alpha^4 relative; O2 within 5 % | A derived Dirac/Sommerfeld level formula; dipole matrix elements of the Coulomb states |
| qou-zf1d | T(b 1Sigma_g+)/T(a 1Delta_g) of O2 (one configuration gives 2); sign bit: triplet ground state | ratio within 5 %; sign exact | O2 is not built in molecular-construction; no two-electron pi*^2 exchange integral |
| qou-zf1e | nu(3nu1+nu3)/nu3 of H2O; first the anharmonicity sign | sign first (overtone below harmonic), then within 2 % | An anharmonic ladder (qou-zf3c failed its shape test; range open in qou-zf3f). The harmonic isotopologue part is already run in zf3d (B1, B2 pass) |
| qou-zf1f | (nu(+1) - nu(0))/nu(0) of the C2 Swan band heads | within 5 % | C2 excited states (d 3Pi_g, a 3Pi_u) and their vibration |
| qou-zf2b | exact-match count of ground terms Z = 1..36 vs NIST ASD; Hund third-rule sign past half filling | reported as a count; no bar | The two Phi_1 comparisons of rem:shell-filling-rule-aufbau-hund |
| qou-zf3a | process: HITRAN line lists for H2O, H2, D2, CO, CO2, CH4, O2 | n/a | Owner's HITRANonline account and the hitran.org host; HAPI fetch to a private store |
| qou-zf4b | Delta_f H differences / E_h for alkane isomers and rings (Table 3.3b B1-B8 widened to CCCBDB) | within the Table 3.3b bar | A molecule-by-molecule toolbox decomposition beyond B1-B8; left for a later run |
| qou-zf5a | alpha(C_nH_2n+2)/alpha(CH4), C6 ratios | within 10 % | Any dispersion/polarizability derivation (derivation task) |
| qou-zf5b | elution order of n-hexane, 2-MP, 3-MP, 2,2-DMB, 2,3-DMB, cyclohexane, benzene on squalane | sign per pair | Waits on zf5a |
| qou-zf6a | fraction of correctly ordered SMRT isomer pairs | reported | Waits on zfe5 |

Each pass test above is the one the result will use; a later preregistration may only add routes, not move a bar.
