# Two-coupling g: redo of the pair-Schur test on the full 3A-strand network

Scope (a), comparison only, nothing wired. Preregistration `computations/probes/two_coupling_g_3A_strands/PREREGISTRATION.md` committed before the run; `probe.py`, `out.txt`, `result.json`. Answers the owner standing note "all strands" for PRs 13724, 13819, 13825.

## Audit of the earlier tests
PRs 13825 and 13819 (R1, R3) used one node per nucleon, level (a) in `2026-12-03-strand-level-audit.md`. PR 13724's demand g_needed uses no network, but its A-laws were nucleon-level too. So the earlier negatives were nucleon-level negatives.

## Literature
Effective resistance / Kron reduction (Klein-Randic 1993; Dorfler-Bullo 2013); corpus weights and the one-strand-per-end bond rule (`2026-12-05-port-cap-is-the-valence-budget.md`, `BondPortNeutrality`).

## Result
Network: 3A strand nodes (84, 195, 360, 600 at A = 28, 65, 120, 200), intra-nucleon complete graph of weight w_in, bond weights c_uv between one strand per end (strand of u carrying the bond to v = index of v among u's displacement-sorted neighbours mod 3; assumption stated, the corpus fixes one strand per end but not which). Mean effective conductance between the two bond-endpoint strands:
- w_in = 1: 1.093, 1.063, 1.055, 1.049; spread of g_needed/C_eff = 2.54
- w_in = 3: 1.321, 1.293, 1.284, 1.278; spread 2.56
- w_in = 10: 1.464, 1.436, 1.427, 1.421; spread 2.57
Bar 1.3: FAIL for every w_in. The conductance drifts 4 % over A = 28 to 200, as in the collapsed network, so the pair-Schur negative holds on the full strand network under this assignment rule. Amendment: the PR 13825 negative is now "nucleon-level and strand-level". Limit: the strand-assignment rule and w_in are stated choices (the corpus does not fix which strand carries which bond); the result is flat across the three values tried, not across all assignments. Arithmetic: python-flint ball arithmetic, 200 bits, no float64.
