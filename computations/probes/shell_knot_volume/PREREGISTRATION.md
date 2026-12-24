# Preregistration: does a different knot (volume) enter the tetrahedron operator at the shell closures?

Written 2026-12-05 before any run of `shell_knot_volume_probe.py`. Owner lead (thread "Derive nuclear
shell gaps at N=50, 82, 126"), verbatim: *"At the Shell gaps when it changes it's because there's a
different knot operator.... Are you always using the same? Not volume on the tetrahedra? Maybe there's
a different knot volume coming in."* Beans `qou-jn4w`, `qou-brng`. Nothing is wired. No measured value
enters the probe (the closure list is a list of integers).

## Code audit (read from `computations/tetrahedral_3d_simplicial_binding.py`, not run)

Production gives every tetrahedron the same weight `w_tet = b_pair * rho^2`, `rho^2 = [2][3]/[4]`
(a q-integer ratio), times the cap radical of its four sites, and counts only tetrahedra with exactly
two protons. No hyperbolic volume and no shell-dependent knot appears in the tetrahedron term. So the
answer to "are you always using the same?" is yes. Hyperbolic volume enters the corpus only in the lepton
anchor `m_mu/m_e = Vol(4_1)/hbar_q^2`.

## Literature first

- Fold-chain knots: `QOU.QTetFoldRibbon` and `docs/audits/2026-12-03-qtet-fold-ribbon-preregistration.md`
  (rule Q: hinge t reads sigma_{t mod 2}^{(-1)^t}; closure of the length-k prefix of
  sigma0 sigma1^-1 sigma0 sigma1^-1 ... on 3 strands). Tetra-fold audit finding 5: only knot-versus-link at
  every third tetrahedron was found; "different knot at magic numbers: not found", marked not established.
- Closures of (sigma1 sigma2^-1)^m are Turk's-head type links; hyperbolic volumes from SnapPy
  (Culler, Dunfield, Goerner, Weeks), arbitrary precision (`high_precision()`).
- Shell closures as oscillator pyramids plus one edge row: `docs/audits/2026-12-04-tetra-fold-magic-shell.md`.

## Setup (all fixed here)

Closures along N = Z, alpha count n = A/4: oscillator 2, 8, 20, 40, 70 -> n = 1, 4, 10, 20, 35;
spin-orbit 28, 50, 82, 126 -> n = 14, 25, 41, 63. Set C = {1, 4, 10, 14, 20, 25, 35, 41, 63} (9).
Window W = {3, ..., 62} (60 values of n). Production complex (layer fold, F1) at A = 4n gives T(n)
tetrahedra and T2(n) tetrahedra with exactly two protons (the production-weighted ones), proton
assignment as in `evaluate`.

Three chain-length maps, all stated before the run (a mapping is a Reading, not derived):
M1 k = T(n) - 1 (folds of a chain through all tetrahedra), M2 k = T2(n) - 1, M3 k = n (one fold per alpha).
Knot K_k: closure of the length-k prefix of sigma0 sigma1^-1 sigma0 ... on 3 strands (k = 1, 2: unknot).
V(k) = hyperbolic volume if SnapPy reports all tetrahedra positively oriented, else 0 (flagged).
Volume-rebound R(n) = 2V(k(n)) - V(k(n-1)) - V(k(n+1)) (mpf, same form as the alpha rebound r(n) of
the tetra-fold audit). Local excess z(n) = R(n) - median(R(n-3..n+3)) removes the smooth trend.

## Trials (6, counted; no others will be run and reported as the result)

For each map M1, M2, M3:
- **V-trial.** Pass if at least 6 of the 9 closures in C lie among the 12 largest z(n) over W
  (chance for one closure 20 %; at least 6 of 9 by chance < 0.3 %).
- **L-trial (link type).** Let c(n) be the number of link components of K_{k(n)}. Pass if c changes
  (c(n-1) != c(n) or c(n) != c(n+1)) at all 9 closures and at fewer than 80 % of the n in W.

Control (not a trial, reported only): the same V-test applied to T(n) and T2(n) themselves
(z of the second difference), to see whether the cell counts alone already mark the closures.

## Predictions, stated before the run

P1: all three V-trials fail. V(k) is nearly linear in k (about 2 per letter), so R(n) is dominated
by the smooth second difference of k(n) and z removes it; closures are not marked.
P2: all three L-trials fail (component count is 1 or 3 by 3 | k only, a number-theoretic pattern with no tie to n in C).
P3: the control also fails, so cell counts carry no closure signal, and the knot adds none.
A pass is a positive result and will be reported with the look-elsewhere count (6 trials).
Scope: a failure is scope (a): these maps and this operator form, not an exclusion of a different
knot assignment. A scope-(b) claim would need a proved invariant, and none is offered.

## Erratum (written before any run, same day)

The text above puts closures n = 1 and n = 63 outside W = {3..62}, so "6 of 9 in W" cannot be
evaluated as written. Corrected, before the run: W = {2, ..., 63} (62 values; the medians use the
available part of the window n-3..n+3 at the ends). The closure n = 1 (A = 4) has no rebound (it needs
n = 0) and is dropped, leaving 8 closures C' = {4, 10, 14, 20, 25, 35, 41, 63}. V-trial passes if at least
5 of the 8 lie among the 12 largest z over W (chance for one closure 19 %; at least 5 of 8 by chance
about 0.4 %). L-trial: c changes at all 8 closures and at fewer than 80 % of the n in W. Trial count
stays 6. Predictions P1-P3 unchanged.
