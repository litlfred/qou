# Two-coupling g: pair-Schur route with the corpus edge weights

Scope (a), comparison only, nothing wired. Preregistration `computations/probes/two_coupling_g_pair_schur/PREREGISTRATION.md` committed before the run; `probe.py`, `out.txt`, `result.json`. Follows PR 13819, whose R2 arm was not runnable for lack of a weight family.

## Literature
Kron reduction and effective resistance (Kron 1939; Klein-Randic 1993; Dorfler-Bullo 2013). The weights are the corpus family c_uv = sqrt(cap_u cap_v), cap = min(1, 3/deg), on the production fcc shell graph (`2026-12-05-port-cap-is-the-valence-budget.md`); nothing is chosen here.

## Result
Mean effective (Schur) conductance of a bonded pair, weighted graph, A = 28, 65, 120, 200: 1.546, 1.518, 1.508, 1.502, i.e. essentially A-independent (2.9 % drift). Spread of g_needed / C_eff = 2.57 (1/mean R: 2.58); bar 1.3. FAIL. The unweighted control rises 3.68 to 4.83, which makes the spread worse in the other direction; the trivial 1/(A-1) law gives 2.84.

## Reading
A bonded pair in the bulk of a weighted network has an intensive effective conductance, so the Schur route cannot supply the A-dependence the data demand (g_needed/E0 falls 85 to 32). The corpus weights fix the level of a pair conductance (about 1.5 in units of the bond weight) but not the A-law, and say nothing about the scale that converts it to MeV. g stays the U-1 premise. Scope (a): this constrains this weight family on this graph, not Schur-type routes in general.
