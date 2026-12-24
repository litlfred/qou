# Result: O and C p2/p4 term ratios (bean qou-zf1c)

Run 2026-12-19 after the preregistration commit 5789165b6. **Not blind** (see the preregistration). Script
`computations/benchmarks/p_shell_ratio_zf1c.py`, witness `computations/benchmarks/p-shell-ratio-zf1c.witness.json`.

| Route | R(C) | R(O) | R(C)/R(O) | O1 (5 %) | O2 (2 %) |
|---|---|---|---|---|---|
| One configuration (Proved) | 1.5 (+33.1 %) | 1.5 (+32.1 %) | 1 (obs 0.99291) | fail | pass |
| Route Z (first order in 1/Z) | 1.07811 (-4.35 %) | 1.14928 (+1.24 %) | 0.93807 (-5.5 %) | pass | fail |
| Route Q (reported) | 1.55440 | 1.55440 | 1 | not scored | not scored |
| NIST ASD | 1.12716 | 1.13520 | 0.99291 | | |

O3 (sign bit, no route): C 3P is normal (3P0 lowest), O 3P inverted (3P2 lowest). Recorded for a future route.

Targets: NIST ASD levels of C I and O I, https://physics.nist.gov/cgi-bin/ASD/energy1.pl?spectrum=C+I (and O+I),
accessed 2026-12-19; E(3P) is the (2J+1)-weighted centroid. Comparison only.

## Reading

- The particle-hole symmetry (one configuration) gets the ratio R(C)/R(O) right to 0.7 %, but each R is a third too
  high: the configuration interaction that lowers 1S is missing.
- Route Z fixes the magnitudes (within 5 %) but breaks the particle-hole ratio by 5.5 %, because its first-order 1/Z
  term is not particle-hole symmetric between Z = 6 and Z = 8.
- Neither route passes both. The bean stays open: it is blocked on multi-electron Coulomb matrix elements in the
  braid model, and O3 has no route.

## Deviations from the preregistration

None. The route Z values match rem:p-shell-term-ratio-comparison (1.078112, 1.149282).
