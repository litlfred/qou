# Edge share near-match as an unknown-mechanism column (scope a; nothing Derived)

Probe `computations/probes/edge_share_unknown_mechanism/` (preregistered first), Lean `QOU/Transcendental/Nuclear/BulkShareUnknownMechanism.lean` (exit 0, no sorryAx). Compared against AME2020, 2542 nuclei, proton pin, same table and conventions as `ladder_plus_one_cell_edge_share`.

## Literature
Prior corpus searches (PR 12494, 12333, 12151, 12425; Y-Delta / Tutte-Potts / TL review `yd-rmatrix-literature`) found no known mechanism: Markov stabilisation gives one z_D per added strand, so only exponent V-2; a triangle that closes an existing cycle (2-handle/skein) has no Markov-step account. The uploaded Gamma/zeta papers are unrelated. This audit did not find a new source.

## What is known
- Exact algebra: z_D = q^3/(q^2+1); z_D(1) = 1/2; z_D/tau(e) = q^2; (1+o)/(1-o) = q^2, z_D = q(1+o)/2.
- Arithmetic fact: z_D(q0)^sqrt2 = 1/2 (1 + 3.2e-4); x(q0) = ln(1/2)/ln z_D = 1.414877.
- Proved in Lean: x(q) = log_zD(1/2) reproduces 1/2 at every q (a definition, no content); the constant-sqrt2 rule at q=1 gives (1/2)^sqrt2 < 1/2, so it has no classical limit equal to the classical bulk share. The near-match is therefore q0-specific numerology, not a q-uniform identity.
- Missing, so a mechanism must supply: why a triangle closing a cycle contributes z_D^(sqrt2) / what factor a 2-handle carries; why the switch from z_D to the bulk value happens at two cells. The gap is not only the mechanism of the exponent: the jump itself (1/2 to z_D at one cell) is equally unexplained, and it is the part that moves accuracy.

## Downstream (before = wired one-cell row L1; after = unknown mechanism U_sqrt2)
| quantity | production P | L1 | U_sqrt2 |
|---|---|---|---|
| binding mean / weighted error, all 2542 | 6.11 / 4.55 % | 2.907 / 2.140 % | 2.908 / 2.144 % |
| light A<=20 mean | 15.79 % | 13.70 % | 13.70 % |
| heavy A>=60 mean / weighted | 4.87 / 4.23 % | 1.921 / 1.953 % | 1.923 / 1.958 % |
| 2H, 3H error | -48.8, -29.8 % | -37.3, -21.3 % | same |
| beta-minus dB error, mean abs (all, 2244 pairs) | 4.869 MeV | 4.846 MeV | 4.846 MeV |
| mirror dB error, mean abs (110 pairs) | 14.17 MeV | 14.16 MeV | 14.16 MeV |
| 4He B error | -28.7 % | -23.7 % | -23.7 % |
| D(16O) excess over AME (MeV) | 22.6 | 27.8 | 27.8 |
| D(20Ne), D(24Mg) excess (MeV) | 21.6, 21.3 | 25.8, 25.2 | 25.8, 25.2 |
Mirror and Coulomb: the Coulomb term does not read the edge share; the mirror change is through the pair weights only. The beta numbers are binding-difference errors on the table (masses cancel), not the scored composite Q_beta, which needs the contact budget. Alpha multiples get slightly worse under L1 and U_sqrt2 because 4He binds more while the n-alpha excess is carried by the contact terms (consistent with PR 12347).

## Selection hazard
Exponent scan (one-cell share fixed at z_D, bulk z_D^y): weighted-error minimum at y = 1.47 (1.92 %), mean-error minimum at 1.44; weighted error within 0.05 points of its minimum for y in [1.45, 1.49]. sqrt2 = 1.414 is below that range (2.14 %). Decoys: y = 1.2 / 4/3 / 1.3 / 1.6 / phi / pi/2 / e/2 give weighted error 4.98 / 2.91 / 3.36 / 2.90 / 3.12 / 2.58 / 2.62 %, all worse than sqrt2; y = 1.5 gives 2.01 %, BETTER than sqrt2 in the weighted metric (prediction P3 fails for 1.5) and worse in the mean (3.07 vs 2.91 %). So the data fix the bulk exponent only to about +-0.03; the 0.032 % match is far below that resolution and is not evidence for sqrt2. Grammar null (109 exponents from small rationals, small radicals, pi, e, phi, ln 2, ln 3): a random target in [1.2, 1.7] lands within the observed miss of some grammar exponent with probability 5.7 %. And the real accuracy gain (6.11 to 2.91 %) comes from the one-cell jump, not from the exponent: the near-match changes nothing (0.004 points).

## Verdict
Wired as a Conditional row binding_edge_share_unknown_mechanism (never Derived), class with no instance. Honest summary: it is numerically the same row as the one-cell share; putting in the unknown mechanism does nothing to compute accuracy downstream; improving accuracy needs the jump and the heavy-A share (data optimum 0.487 not 0.5) explained, not the sqrt2.
