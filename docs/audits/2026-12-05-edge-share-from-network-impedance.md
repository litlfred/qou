# Edge-share exponent from a network impedance calculation: not supported (2548 nuclei, corpus Coulomb)

Scope (a). Preregistered first: `computations/probes/edge_share_triangle_count/PREREGISTRATION_IMPEDANCE.md` (committed before any network quantity was computed). Probe `impedance_probe.py`, witness `impedance.witness.json`. Arithmetic: python-flint arb balls (128-bit, rigorous) for the linear algebra and mpmath mpf (30 dps) for the rest; no float64 computation. Nothing wired, no free parameter. Coulomb column: corpus `coulomb_energy.coulomb_energy_mev` (labelled; not the lattice column).

## Literature first
Corpus (corpus-search CLI unavailable, disclosed): PR 12091 tested network conductance against the repulsive strength c (negative, chance level) with pair conductances of K_n and FCC clusters, not per-edge shares, so this is not a repeat; PRs 12006/12016 (response matrix, FCC cluster energy), 11988 (weighted K4 spectrum), the Potts star-triangle audit, and PRs 12151/12242/12245/12251/12264 (the share is nucleus-level and the exponent has stayed assumed). External: effective resistance of an edge in a unit-conductance network is the fraction of a unit current taking the direct edge (its leverage score), and the leverages sum to A - 1 (Foster's theorem).

## Candidates (fixed in the preregistration)
NL: s_e = R_e. NZ1: s_e = z_D^(1 - R_e). NZ4: s = z_D^(beta1/n_e), beta1 = n_e - (A - 1). Baselines N1 = z_D^min(1, n_t/n_e), R0 = 1/2, R1 = z_D. Shares weighted by the corpus bond strengths. One assembly: B = s_eff S + cells_prod - Coulomb (the K column of PR 12151).

## Result
Population: 2548 AME2020 rows with a measured binding (A >= 2; the anatomy audit's 2548 vs the production 2542); 2542 have A >= 5 and carry the whole-population statistics.

Signed error (%) at the light nuclei:
| | 2H | 3H | 3He | 4He | 16O | 40Ca | 208Pb |
|---|---|---|---|---|---|---|---|
| N1 | +2.4 | -3.6 | -4.0 | -18.8 | -5.5 | -0.3 | +10.2 |
| NL | +2.4 | -17.3 | -19.1 | -28.7 | -31.5 | -33.0 | -38.6 |
| NZ1 / NZ4 | +2.4 | -3.6 | -4.0 | -16.0 | +0.5 | +7.5 | +18.6 |

Whole population (A >= 5), signed median / median absolute / worst per-A band median:
| | median signed | median abs | max per-A band |
|---|---|---|---|
| R0 | -5.0 | 5.1 | 16.9 |
| N1 | +7.7 | 7.8 | 16.3 |
| NL | -36.9 | 36.9 | 39.9 |
| NZ1 | +15.7 | 15.7 | 25.4 |
| NZ4 | +15.7 | 15.7 | 25.4 |

By range, median signed error: A 5..40: N1 +0.9, NZ4 +8.6; A 41..100: N1 +3.3, NZ4 +11.0; A 101..295: N1 +9.8, NZ4 +18.2.

All four preregistered predictions held: P1 (NL bulk median -34 %, far below -10 %), P2 (4He -16.0 % against N1's -18.8 %, smaller in magnitude), P3 (NZ4 over-shares: +8.6 % at A 5..40 against N1's +0.9 %), P4 (no network candidate beats N1 on median absolute error). Verdict rule: no candidate is supported (NL fails at every light nucleus above 2H; NZ1/NZ4 fail the bulk bias and the per-A band; 4He stays 16 % short).

## What the numbers say
- The direct-current fraction (NL) is a wrong scale: its shares run 0.67 (3H), 0.5 (4He) down to 0.21 (A = 260), i.e. the network thinks most of each bond's current takes other routes, which the binding does not support.
- NZ1 and NZ4 agree to 4 digits: by Foster's theorem the mean leverage is (A - 1)/n_e, and weighting by bond strength barely moves it. So the non-uniform leverage structure of the complex adds nothing beyond the cycle fraction beta1/n_e, which is a count (edges minus a spanning tree), not an impedance fact beyond Foster's identity.
- The cycle fraction tends to 0.74 (share 0.68 to 0.70), above z_D = 0.613, so NZ4 over-binds throughout; it improves 4He (2.8 points) but spoils the bulk.
- Heavy nuclei: every candidate that stays near z_D or above over-binds A > 100 by 10 to 18 %, while R0 (a share of 1/2) has median -3.8 % there. In this assembly the edge share that the whole population wants falls below z_D at large A; that is the production cap's absence being absorbed by s (the cap of 3/deg acts only on edges), so the large-A number is not evidence for or against any exponent.
- Validation caveat: my production column P (bs - Coulomb - B)/B gives a mean absolute error of 23.8 % on A >= 5, not the 29.73 % of the binding-error anatomy audit (which scores a different assembly over A >= 2); P is a reference for the cap, not a reproduction of that figure.

## Disposition
Negative, scope (a): the per-edge current fraction and the cycle fraction of the unit-conductance network do not give the share. Not tested: non-unit conductances (e.g. weighting edges by their strength before computing leverages), face conductances, or a response-matrix readout including the Coulomb network of PRs 12006/12016; those need their own preregistration.
