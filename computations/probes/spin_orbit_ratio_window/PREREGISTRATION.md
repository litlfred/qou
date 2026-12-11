# Spin-orbit factor 1/2 and shell gaps: is the ratio C/D the real obstruction? (frozen before any run)

Thread "Derive spin-orbit factor and shell gaps"; related beans qou-jn4w, qou-frso; issue/PR linked on the PR.

## Literature first (held or read before this probe)
Mayer 1949 and Haxel-Jensen-Suess 1949 (l.s added by hand, fitted); Nilsson modified oscillator (C = -2k, D = -k mu in units of hbar omega, convention e = n + 3/2 + D l(l+1) + C l.s); Thomas 1927 (precession half, already inside the exact Dirac reduction, audit 2026-12-05-thomas-half-test); Dirac-oscillator algebra (Moshinsky-Szczepaniak 1989, from the earlier audit); relativistic mean field (Sulaksono et al. nucl-th/0502014). Corpus on main: PRs 12145, 12210, 12215, 12216, 12262 (factor 1/2 not derived, scope a), 11272 (twist on J forces C/D = 2, best 5 of 7 closures at any strength).

## Question
Earlier work asked whether the 1/2 in C = -(q0-1)/2 is derived (no) and found C/D = 2 fails the closures at every strength. Untested: which part of the (C, D) plane gives the closures at N = 28, 50, 82, 126, and does any corpus-derived pair (C, D) lie in it, for either value of the 1/2? That separates "the 1/2 is wrong" from "the ratio is wrong".

## Method (fixed now)
Levels e = n + 3/2 - C' l.s - D' (l(l+1) - n(n+3)/2), Nilsson centroid form, n <= 12, filling to 184, the sibling probe's gap criterion (7 largest gaps, hits against 2,8,20,28,50,82,126). Grid C' in [0, 0.30], D' in [0, 0.06], 61 x 41 points, mpf. Report the set where hits >= 6 with <= 1 false positive ("window"), and for each corpus candidate pair its hits/closures. Corpus candidates (frozen, no more added after the run): C' in {(q0-1), (q0-1)/2, tanh(lambda/2)}, D' in {0, (q0-1)/8, (q0-1)/4, (q0-1)/2, ln q0}, where q0 = 1.1099785827513808, lambda = ln q0. Also record the window's range of C'/D'.

## Predictions
P1 the window exists (the 7/7 point of the MHO values is inside the grid). P2 no candidate pair with D' > 0 lies in the window. P3 D' = 0 candidates (pure l.s, no l^2) do not reach 6 hits either, because the l^2 term is what separates N=28 and 50 from the oscillator shell.

## Decision rule
If some corpus candidate lies in the window, report it as a coincidence to be derived, not adopted (no fit, scope a). If none, the obstruction is the l^2 coefficient and the ratio, and the 1/2 is secondary: halving C alone cannot restore the gaps. Nothing wired; no empirical input in any proof; AME2020 not used here at all.
