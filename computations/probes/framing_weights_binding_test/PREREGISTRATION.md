# Framing-weight substitutions on the 2542-nucleus binding table (preregistered 2026-12-06, before the run)

Scope (a), nothing wired. Table: `../binding_error_budget/rows_cache.json` (per-row terms, production formula
`B = share*edge_unc + face + tet + hinge - Cc + shell - ladder_shift`). Classification from PR 12423.

Tests
- A. Edge-share base: z_D (control, production) vs 1/[2] vs 1/2, exponent n_t/n_e unchanged.
- B. Coulomb shape coefficient 3/5 -> [3]/[5] (dimension swap, -2.83 %) and -> Jackson q^-2[3]/[5] (-21.13 %),
  applied to Cc on (i) all rows, (ii) A > 16 rows only (where the uniform ball is the production default).
Not testable on this cache: spin-orbit candidates (the cached `shell` column is a witness residual, not a
spin-orbit term) and the Pauli degeneracy (applied inside `ladder_shift`, not cached). Reported as untested.

Predictions (written before running)
- P1: z_D has the lowest mean error of the three bases; 1/[2] and 1/2 raise the all-nuclei mean by > 1 point.
- P2: [3]/[5] on Cc moves the all-nuclei mean by < 0.3 point.
- P3: Jackson on Cc moves the all-nuclei mean by > 1 point (A > 16 rows).
- P4: relative mass shift |dB|/(A*931.494) stays below 2e-3 for every row in every test.
Binding errors are signed relative to B_AME; a substitution that lowers the mean without a derivation is NOT adopted
(anti-fit rule): this table ranks routes by derivation first.

## Results (run after this file was written; witness framing-binding.witness.json)
2542 rows, control = production (z_D base, 3/5). Columns: mean|err|%, weighted|err|%, mean signed %.
- Control 3.432 / 1.975 / -2.669. A: 1/[2] 16.17 / 15.26; 1/2 15.86 / 14.93 (P1 confirmed: z_D wins by ~12 pts).
- B: [3]/[5] all rows 3.357 / 2.002 (mean -0.075 pt, weighted +0.03 pt; P2 confirmed, no real move); A>16 only 3.363 / 2.003.
  Jackson 6.027 / 5.997 (P3 confirmed: +2.6 pt worse). Max relative mass shift 1.0e-4 ([3]/[5]), 7.8e-4 (Jackson) (P4 confirmed, < 2e-3).
- Spin-orbit and Pauli degeneracy: untested (cache has no spin-orbit term; ladder is internal to ladder_shift).
- Caveat: ladder_shift copied verbatim into the probe because qou_substrate fails to import in this container.
