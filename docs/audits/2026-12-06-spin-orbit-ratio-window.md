# Spin-orbit factor 1/2 and the shell gaps: the gap test constrains the ratio C/D, and halving C moves away from it (scope a)

Preregistration: `computations/probes/spin_orbit_ratio_window/PREREGISTRATION.md` (committed before the run). Probe and output: same directory. Beans qou-jn4w, qou-frso. Nothing wired, nothing marked Derived, AME2020 not used.

## Literature first
Mayer 1949 and Haxel-Jensen-Suess 1949 (l.s added by hand and fitted); Nilsson modified oscillator (C = -2k, D = -k mu, units of hbar omega); Thomas precession (the half is already inside the exact Dirac reduction, audit 2026-12-05-thomas-half-test); Dirac oscillator (coefficient -2 hbar Omega, independent of q); relativistic mean field (Sulaksono et al. nucl-th/0502014). Corpus on main: the factor 1/2 is not derived (N43 audit 2026-12-05, PRs 12145, 12210, 12215, 12216); the ribbon twist on J forces C/D = 2, which reaches at most 5 of 7 closures at any strength (2026-12-04 audit, PR 11272).

## Result (convention e = n + 3/2 - C l.s - D (l(l+1) - n(n+3)/2), q0 = 1.1099785827513808)
Grid C in [0, 0.30], D in [0, 0.06], 61 x 41 points. Hits out of the seven magic numbers 2, 8, 20, 28, 50, 82, 126:

| hits | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|
| grid points | 54 | 947 | 704 | 332 | 433 | 31 |

- P1 held: a window (>= 6 hits) exists, 464 of 2501 points (18.5 %). It spans C 0.06 to 0.215, D 0.0075 to 0.0435, ratio C/D from 2.18 to 22.7. The 208Pb literature pair (0.14, 0.024), used as comparison only, gives 7 of 7. Best grid point C = 0.105, D = 0.0255.
- P3 held: with D = 0 no candidate reaches 4 hits (3 for C = q0-1, (q0-1)/2, tanh(lambda/2)). The l^2 term is what separates N = 28 and 50 from the oscillator shell.
- P2 FAILED (my prediction was wrong): one frozen candidate lies in the window, C = q0-1 with D = (q0-1)/4, closures 2, 8, 20, 28, 50, 82, 164, i.e. 6 of 7 (126 is missed, 164 is a false positive). C = (q0-1)/2 with the same D gives 4 of 7 (2, 8, 20, 40, 82, 92, 138; an earlier run at a different working precision gave 5 with 50 in place of 92, so that point is a near-tie in the gap ranking, not a stable result); C = tanh(lambda/2) gives 4.

## What this says about the 1/2
- In the l.s convention the closure test prefers the full C = q0 - 1 over (q0 - 1)/2 for the same D = (q0-1)/4 (6 against 4 to 5 hits). Halving C does not restore gaps; it leaves the window. So the shell gaps give no support for the 1/2 and mild support against it.
- C = q0-1 with D = (q0-1)/4 is k = (q0-1)/2 = 0.055 and mu = 1/2 in Nilsson terms. The "premise (q0-1)/2" is then the Nilsson k, the coefficient of l.sigma = 2 l.s. So part of what looks like an underived 1/2 may be the l.s against l.sigma convention. I have not shown that the premise was meant that way; the earlier 5He comparison used (3/2) C in l.s units and C = (q0-1)/2, which is the other reading. The two readings pull in opposite directions (5He for the half, the closure ladder for the full value), and I do not choose between them by either number.
- D = (q0-1)/4 is the named radial choice (orientation weight, normalisation, well scale and radial D are the four choices routed to "Consolidate named choices") and is not derived. The window is wide (18.5 % of the grid), so one candidate landing in it is weak evidence: of 15 frozen candidate pairs, one is in the window, about what chance gives (2.8 expected).
- The twist route (C/D = 2 exactly) sits at the window edge (ratio 2.18 is the smallest in the grid) and fails in practice, as found before.

## Verdict
Not derived (scope a). The factor 1/2 has no derivation, and the closure test does not select it. The more useful constraint is the ratio: a derivation needs a source for D separate from the twist on J, with C/D between about 2.2 and 22. Next step if wanted: derive D from the corpus radial/surface structure (the weyl-surface and asymmetry threads), then fix the l.s against l.sigma normalisation of the premise before any 1/2 argument.

## Checks
Mpmath mpf throughout, no float64, no AME input. `scripts/nonexact-compute-audit.py --check` on the branch merged with main at 2026-12-06: python gate green (2390 files in baseline, 0 new, 0 grown), rust green (85, 0, 0), lean green (0, 0, 0). A first version with `mp.dps = 40` was RED (NEW precision cluster); fixed with `set_compute_dps()`. Setup note: the substrate package needs python-flint and mpmath installed.
