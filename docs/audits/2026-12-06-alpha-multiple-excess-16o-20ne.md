# Where the 16O and 20Ne alpha-multiple excess comes from (scope a, nothing wired)

Date 2026-12-06. Preregistration `computations/probes/alpha_multiple_excess/PREREGISTRATION.md` (committed before any per-term number). Probe `excess_probe.py`, output `excess_probe.out.txt`, witness `alpha-multiple-excess.witness.json`. mpmath, `set_compute_dps`, corpus `coulomb_energy_mev`, proton pin, production shell term. Baselines: S0 (production, share 1/2) and LE (uncapped z_D^(n_t/n_e) edge share plus Pauli ladder; the ladder is exactly 0 at N = Z so D is unchanged by it).

## Literature first
Held: `2026-12-05-uploads-ten-papers-review.md` (Elhatisari et al. alpha-alpha lattice test, PR 12225), `2026-08-02-alpha-cluster-su4-extensive-term.md`, `2026-07-12-su4-supermultiplet-alpha-cluster-truncation.md`, `2026-11-28-alpha-cluster-fcc-saturation-audit.md`. Named from memory, not re-read: Hafstad and Teller 1938 (binding of alpha-particle nuclei as a constant energy per alpha-alpha contact). `library/INDEX.md` has no brief for Hafstad-Teller or Wefelmeier; not ingested.

## Identity
D_model - D_AME = err(n alpha) - n err(4He), err = B_model - B_AME. Asserted at 20 digits in the probe.

## Result (MeV)
| | 8Be | 12C | 16O | 20Ne |
|---|---|---|---|---|
| D AME | -0.09 | 7.27 | 14.44 | 19.17 |
| D LE | 5.74 | 15.44 | 41.14 | 44.18 |
| excess LE | 5.83 | 8.16 | 26.71 | 25.01 |
| err(n alpha) LE | -4.80 | -7.79 | +5.44 | -1.57 |
| -n err(4He) LE (4He is -5.32) | 10.63 | 15.95 | 21.26 | 26.58 |
| carrier fraction LE | 1.82 | 1.95 | 0.80 | 1.06 |
| carrier fraction S0 (4He -8.13) | 3.63 | 4.35 | 1.44 | 1.89 |

At 16O and 20Ne the excess is 80 to 106 % (LE) and 144 to 189 % (S0) the 4He under-binding seen through the subtraction. The nuclei themselves are within +4.3 % (16O) and -1.0 % (20Ne) under LE. The "inter-alpha over-binding" and the 4He deficit are one defect measured two ways (consistent with the 4He thread, PR 12335: 4He is 20.167 against 28.296; share 1 alone gives 8Be minus 2 4He = -8.32).

## Per-term D_t = X(n alpha) - n X(4He), S0 (LE edge is larger by 1.4 to 3.0)
| term | 8Be | 12C | 16O | 20Ne |
|---|---|---|---|---|
| edges | 6.35 | 14.98 | 25.41 | 34.94 |
| triangles | 2.30 | 6.04 | 12.34 | 16.74 |
| tetrahedra | -2.56 | -3.54 | -3.34 | 0.02 |
| hinges | 0.18 | 0.43 | 0.72 | 2.10 |
| Coulomb | -1.88 | -5.03 | -9.27 | -12.95 |
| shell | 0 | 0 | +11.17 | -0.12 |

## Predictions scored
- P1 held: carrier fraction at least 0.80 everywhere (table).
- **P2 failed.** I predicted cells above edges. Edges exceed cells at all four under both baselines (S0 edge minus cells 15.7 at 16O, 16.1 at 20Ne). Cells carry 9.7 and 18.9 MeV, so cells matter more with A (as in PR 12229) but the edge term is larger.
- **P3 failed at 16O.** The shell term is zero below A = 16 by scope (`nuclear_shell_term.A_MIN`), so D(16O) carries shell(16O) = +11.2 (S0) / +12.5 (LE) MeV with no counterpart in the subtraction; 20Ne gets -0.12 / +0.43 (held there). That is 42 % of the 16O excess. Lifting A_MIN to see shell(4He) gives +38.6 MeV, meaningless (Strutinsky smoothing outside its scope); I do not read it as evidence.
- P4 held: the multiplier on D_C needed to remove the excess alone is 2.1 to 4.1 (16O 3.4 S0 / 3.9 LE; 20Ne 2.7 / 2.9). The cluster-shape range is +4 to +7 % (PR 11214), so Coulomb and placement of the alphas cannot carry it.
- P5 held: maximum vertex-disjoint tetrahedra in the model complex are 1, 1, 2, 3 for A = 8, 12, 16, 20 against 2, 3, 4, 5 needed. The model nuclei are not alpha packings; inter-alpha contacts cannot be counted in them without an assumed partition. Edges beyond k copies of 4He: 6, 14, 24, 33.

## Contact energy
AME alone: D / contacts = 2.42 (12C, 3 contacts), 2.41 (16O, 6 contacts), 2.40 (20Ne, if 8; 2.13 if 9, count not settled). The 12C and 16O counts are geometric (triangle, tetrahedron). Model D without shell per contact (counts 1, 3, 6, 8): S0 4.39, 4.29, 4.31, 5.10; LE 5.74, 5.14, 4.78, 5.47: roughly flat, about 1.8 to 2.1 times the AME value, and that includes Coulomb as the corpus has it. Each extra edge carries 1.06 MeV at S0, 2.3 edges per AME contact.

## Verdict
Bar not met (no mechanism takes |excess| under 5 MeV at 16O and 20Ne with 8Be, 12C not worse). Negative, scope (a). Diagnosis: the excess at 16O and 20Ne is mainly the A = 4 under-binding through the subtraction; the 16O-only 12 MeV shell piece is a scope edge. Diagnostic only (not a rule): scoring D with AME 4He gives errors -4.80, -7.79, +5.44, -1.57 under LE; a share on the four 4He edges alone cannot reach AME at 4He (1.14 needed, above the pair weight), matching PR 12335.

## What it does not show
No mechanism for 4He; the shell scope edge is not repaired. Whether the model's flat contact energy being about twice the AME value is a real second defect or the same one is not separated (it is the same numbers). Not tested: a derived inter-alpha contact count in a true alpha packing.
