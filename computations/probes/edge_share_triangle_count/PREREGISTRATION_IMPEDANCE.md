# Preregistration: edge-share exponent from an impedance (network) calculation, scope (a)

Written and committed before any network quantity was computed. Nothing wired, no fit, no free parameter. Arithmetic: python-flint arb balls (rigorous multiprecision, 128-bit) for the linear algebra, mpmath mpf (30 dps) for everything else; no float64 in any computed quantity.

## Literature first
Corpus (corpus-search CLI unavailable, disclosed): PR 12091 (network conductance vs the repulsive strength c: negative, chance level; it used pair conductances of K_n and the FCC cluster, NOT per-edge shares, so this is not a repeat), PRs 12006/12016 (response matrix, FCC cluster energy as a lattice response), PR 11988 (weighted K4 spectrum), star-triangle audit (Y-Delta keeps edge count), PRs 12151/12242/12245/12251/12264 (share is nucleus-level N1 = z_D^min(1,n_t/n_e); exponent assumed; face letters do not derive it). External: Rayleigh/Foster: for unit conductances the effective resistance across an edge, R_e, is the fraction of a unit current that flows through the direct edge (the edge's leverage score), and sum_e R_e = A - 1 (Foster's theorem, A vertices, connected graph).

## Network
Unit-conductance network on the 1-skeleton of the PR 12115 evaluator complex for each A (edge_caps), connected (asserted). R_e = (e_u - e_v)^T L^+ (e_u - e_v), from the grounded-Laplacian inverse.

## Candidate readouts (fixed now; shares)
- NL: s_e = R_e (direct-current fraction; lone edge gives 1).
- NZ1: s_e = z_D^(1 - R_e) (Markov step on the current that does not take the direct route).
- NZ4: s = z_D^(beta1/n_e), beta1 = n_e - (A-1) (cycle fraction; equals the mean of NZ1's exponent by Foster).
- N1 (baseline from PR 12151): s = z_D^min(1, n_t/n_e). R0: 1/2. R1: z_D.
Nucleus-level share for per-edge candidates: s_eff = sum_e b_e s_e / sum_e b_e with b_e the corpus pair strengths (b_pair, b_like by proton/neutron labelling, as in common.py parts()).

## Assembly and population
One assembly (the 'K' column of PR 12151 addendum 4): B_pred = s_eff * S + cells_prod - Coulomb, S = sum_e b_e, cells_prod = b_strong_MeV - capped edge sum from the production evaluator, Coulomb = corpus coulomb_energy.coulomb_energy_mev(Z, A) (labelled; the lattice column is NOT used). Population: AME2020 rows with A >= 2, Z,N >= 1 and measured (not estimated) binding, as in the binding-error-anatomy probe (2542 expected; the count found is reported; it may differ by a few rows, as the anatomy audit notes). Also reported: production 'P' = (b_strong - Coulomb - B)/B for validation against that audit's 29.73 % mean absolute error.

## Predictions declared now
P1: NL fails: lone edge fine (^2H share 1) but ^3H share 2/3 and bulk shares near (A-1)/n_e ~ 0.25 to 0.3, so the bulk median signed error is below -10 %.
P2: NZ1 and NZ4 share the same light-nucleus pattern (^2H exact 1; ^3H 1 - ... = z_D^(1/3)); I expect ^4He error to be better than N1's -18.8 % (smaller exponent 1/2 vs 2/3 gives larger share) in absolute value.
P3: NZ4 over-shares in the bulk: beta1/n_e tends to about 0.74, share about 0.70 against z_D = 0.613, so I expect a positive bulk median signed bias above +2 % at A in 28..40, worse than N1.
P4: No candidate beats N1 on the whole-population median absolute error by more than 2 percentage points.
## Verdict rule
A readout is "supported" only if all hold: ^2H, ^3H, ^3He, ^4He signed errors within 5 %; whole-population median signed error within 2 %; maximum per-A band median within 8.4 % (N1's value). Anything else is reported with its numbers. A pass would still not derive the exponent (scope (a)); it would be a candidate for a Lean class and an owner decision.
