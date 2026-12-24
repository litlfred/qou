# Preregistration: where does the 4He binding deficit come from? (written before any decomposition number)

Scope (a): probe only, nothing wired, no derived status claimed. mpmath at `set_compute_dps`, no float64, corpus `coulomb_energy_mev`, proton pin, production placement of PR 12115 (`TetrahedralSimplicialEvaluator`). AME2020 enters only at the comparison boundary, never in a derivation or a candidate rule.

Known before the run (status doc 2026-12-06): production 4He is underbound by about 28.7 % (about 8.1 MeV of 28.30). The K4 quartet has 6 edges, 4 faces, 1 tetrahedron, 0 octahedra.

## Question
Which term of B(4He) = edges + faces + tetrahedron + hinges - Coulomb (+ pairing + shell + ladder, whichever are nonzero at A = 4) carries the deficit?

## Decomposition (reported, each in MeV and as a fraction of the deficit)
E_edge(s) at the production capped rule and at the uncapped share 1/2; faces; tetrahedron; hinges; Coulomb (column named: corpus coulomb_energy_mev); pairing, shell, ladder (value at A = 4, stated even if zero).

## Single-term tests, one trial each, bar fixed now
T1 edge share: the share s* on all six edges that closes the deficit with every other term fixed. Candidate derived shares: 1/2, z_D, 1 (no cap), min(1, 3/deg) cap, min(1, 2/t). Supported only if some candidate that is already in the corpus lands within 1.0 MeV (3.5 %) of AME. Otherwise the report is s* and the ratio s*/candidate.
T2 cell weight: the common multiplier on faces + tetrahedron that closes the deficit. Supported only if it is within 5 % of a corpus value (1, rho_q1, z_D); else report the multiplier.
T3 cap: B with the cap removed on edges, and on cells. Supported only if it closes more than 50 % of the deficit and does not move 2H or 3H by more than 2 %.
T4 spin-isospin singlet term: the residual after the best of T1-T3, expressed in units of b_pair and of the Wigner SU(4) singlet fraction of the K4 quartet. Report only; no value is derived here (Reading, no Lean class).
T5 Coulomb: set Coulomb to zero and to the lattice column; supported as the cause only if removing it entirely recovers at least 50 % of the deficit. Prediction: it recovers under 10 % (corpus Coulomb at 4He is under 1 MeV).

## Cross-checks
Each candidate that is not excluded is rerun on 3H, 3He and 8Be - 2 x 4He (PR 12229 value +4.39 vs -0.09). A rule that fixes 4He and moves 8Be - 2 x 4He or 3H by more than the single-term bars is recorded as a trade, not a fix.

## Prediction
Edge share and the single-tetrahedron cell weight together carry most of it; Coulomb under 10 %; no single derived corpus value passes T1 or T2; residual is a missing singlet term (T4). Negative on T1-T3 is the expected outcome and is reported as such.

## Not done
Nothing is added to the model. No fit of s*, only inversion for diagnosis; s* is never used as a candidate.
