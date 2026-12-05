# Does a different knot volume enter the tetrahedron operator at the shell closures? (2026-12-05)

Beans `qou-jn4w`, `qou-brng`. Issue #12124. Preregistration (committed before the run, with an erratum also committed before the run): [`computations/probes/shell_knot_volume/PREREGISTRATION.md`](../../computations/probes/shell_knot_volume/PREREGISTRATION.md). Probe `shell_knot_volume_probe.py`, witness `shell-knot-volume.witness.json`. **Nothing is wired.** No measured value enters; the closure list is a list of integers.

## Owner lead and the answer to "are you always using the same?"

Owner: *"At the Shell gaps when it changes it's because there's a different knot operator.... Are you always using the same? Not volume on the tetrahedra?"* Read from `computations/tetrahedral_3d_simplicial_binding.py`: **yes, production uses the same tetrahedron operator everywhere.** Every tetrahedron with two protons gets `w_tet = b_pair * rho^2`, `rho^2 = [2][3]/[4]`, times the cap radical of its four sites. There is no hyperbolic volume and no shell-dependent knot in that term. Volume enters the corpus in the lepton anchor `m_mu/m_e = Vol(4_1)/hbar_q^2` and the Borromean nucleon word.

## Literature and corpus first

Fold-chain rule Q (`docs/audits/2026-12-03-qtet-fold-ribbon-preregistration.md`, Lean `QTetFoldRibbon`): the length-k prefix of sigma0 sigma1^-1 sigma0 ... closes to the unknot (k = 1, 2), Hopf link (3), figure-eight 4_1 (4), Borromean rings (6), 8_18 (8) and so on. This is the one family the cell geometry produces; the choice of a knot is not made by volume. Tetra-fold audit finding 5 recorded "different knot at magic numbers: not found, not established". Knots thread (PR #12129): 4_1 and the Borromean rings are the structurally used hyperbolic operators; 5_2, 6_2, 6_3, 8_11 are census assignments and are not used here; no rule there picks a hyperbolic knot at a closure.

## Result (6 trials, all failed as predicted P1 to P3)

Closures along N = Z at alpha count n = A/4: 4, 10, 14, 20, 25, 35, 41, 63 (A = 16, 40, 56, 80, 100, 140, 164, 252). Production cell counts there: T = 7, 29, 51, 81, 109, 163, 199, 323 tetrahedra; T2 (two-proton tetrahedra, the weighted ones) equals T at every closure, so maps M1 and M2 coincide.

| map | chain length k at closures 4, 10, 14, 20, 25, 35, 41, 63 | closures in top 12 of the local excess of the volume rebound | V-trial (needs 5 of 8) | link-type trial |
|---|---|---|---|---|
| M1 k = T - 1 | 6, 28, 50, 80, 108, 162, 198, 322 | 1 (n = 35) | fail | fail (components change at 71 % of n) |
| M2 k = T2 - 1 | same | 1 (n = 14) | fail | fail (69 %) |
| M3 k = n | 4, 10, 14, 20, 25, 35, 41, 63 | 3 (n = 10, 14, 20) | fail | fail (changes at 100 % of n) |

Control: the same rebound test on T(n) and T2(n) alone marks 1 closure each, so the cell counts carry no closure signal and the knot volume adds none.

Two readings the table supports, both scope (a):
1. Volume of the fold-chain knot is nearly linear in k (about 2 per letter: 4_1 2.0299, Borromean 7.3277, 8_18 12.351, k = 40: 80.34, k = 80: 161.96), so its second difference only tracks the smooth second difference of k(n). It is not a function that jumps at closures.
2. Under M3 the figure-eight (k = 4) sits at n = 4, the A = 16 closure, and the Borromean rings (k = 6) at n = 6, A = 24, which is not a closure. One coincidence in two operators; with 6 trials counted this is not evidence.

## Limitation found in the run (kept, not tuned)

The preregistered rule set the volume to 0 where SnapPy reports anything but "all tetrahedra positively oriented". At k = 198 and 322 (closures n = 41, 63 under M1/M2) it did, so those two volumes are 0 in the table. A post-run check (not preregistered, 6 random retriangulations): k = 196, 198, 200 are hyperbolic (volumes 397.68, 401.74, 405.81) but k = 197, 199, 320 to 323 stayed degenerate, so the solver, not the link, is the problem at those lengths. The M1/M2 V-trial therefore cannot be decided at two of eight closures; with one of the six decidable closures in the top 12, five of eight is unreachable only if both bad closures were in the top 12 and the remaining six gave four more, which the linear-volume argument in reading 1 makes implausible. I report the trial as failed as run, not as excluded. M3 (all k <= 63) has no such gap and also fails.

## What this settles

Scope (a): for the three chain-length maps and the rule-Q knot family, the fold-chain knot volume does not mark N = 20, 28, 50, 82, 126. It does **not** exclude a different knot assignment (a knot per orbital or per edge row, or the surgery bases 4_1(-1), Borromean(+-1,+-1,+-1) of the knots thread), because no choice rule from the cell geometry has been written down for those, and picking one by its volume against the gaps would be selection against the target. The one structural fact found: the production tetrahedron operator is shell-independent, so any shell-dependent knot operator is a new term, Conditional behind a compiled Lean class, never Derived.

## Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python python3 -u computations/probes/shell_knot_volume/shell_knot_volume_probe.py

(needs `snappy`, `mpmath`, `python-flint`; about 8 minutes, dominated by SnapPy at k > 150.)
