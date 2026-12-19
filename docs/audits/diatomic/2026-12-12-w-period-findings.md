# Signed-channel W and the period coefficient: findings (issue 13793; beans qou-m6pc, qou-f6am)

Preregistration committed first: `2026-12-12-w-period-signed-channel-preregistration.md`. Probe `computations/probes/diatomic_w_period_probe.py`, output `2026-12-12-w-period-output.json`. Scope (a), Conditional readings only; nothing wired, no ACCURACY row, no Lean class (no equation to carry).

## Part A: the period coefficient c (qou-f6am)
Least-squares fit of rho = (|Q|/alpha)(1 + c (pbar-1)) on relative error, 10 NIST molecules, in-sample.

| quantity | value |
|---|---|
| c* | 0.5813 |
| leave-one-out range | 0.5594 to 0.6005 |
| bootstrap 95 percent (10000, seed 0) | 0.5012 to 0.6491 |
| 1/sqrt([3]_q) | 0.5764 (0.8 percent from c*) |

- P1 held: c* is within 5 percent of 1/sqrt([3]_q).
- **P2 failed (prediction wrong, recorded).** I expected the interval to contain at least 3 of the 8 menu constants. It contains exactly one, 1/sqrt([3]_q). The others (1/[3] = 0.33, 1/[2] = 0.49, q-1 = 0.11, 1/q = 0.90, 1/sqrt([2]) = 0.70, 1/2 = 0.5 and 1/[2] = 0.497 only just outside, 1/3) all fall outside. So within this menu the data single out 1/sqrt([3]_q).
- Caveats that keep this a Conditional reading: the menu was fixed by me, and 1/2 and 1/[2] sit just below the interval edge (0.5012); n = 10 with a one-parameter fit; the coefficient of this rule was already known to fit in-sample, so this is a precision statement about c, not a held-out test. No derivation of why a shell adds 1/sqrt(d) is given. The Temperley-Lieb cap-cup normalisation is a pointer, not a proof.

## Part B: signed channel weights in the Gibbs factor (qou-m6pc)
N*(k) = -k (W(k+1)-W(k))/W(k), W = a q^k + b (-1/q)^k.

Signed (a, b) = (1, -1), the Delta_lambda signs of the two H_2 channels:

| k | 1 | 3 | 5 | 7 | 9 | 11 | 13 | 15 |
|---|---|---|---|---|---|---|---|---|
| N* | 0.791 | 1.77 | 2.07 | 1.88 | 1.41 | 0.814 | 0.197 | -0.387 |

At even k, N* is negative (-8.0 at k = 2, -3.1 at k = 14), so there is no bound state. This is the structure the thread was asked to look for: with the opposite-sign channel, bound states exist at every odd k up to 13, peaking at N* = 2.07 at k = 5.

- P3 held: positive N* for odd k to 9, maximum 2.07 at k = 5.
- **P4 failed as written.** The check included negative N* at even k, one of which (k = 2, -7.98) is within 0.02 of an integer; negative N has no meaning, so that failure is an artefact of how I wrote the test. Restricted to N* > 0 the closest approach is k = 5, N* = 2.07, 3.5 percent from 2, which is not exact and not integer. Reported as a post-hoc restriction, not as a pass.
- **P5 failed.** Positive weights with b/a = 0.1, 0.33, 1 have N* > 0 only at even k, as expected, but b/a = 3 and 10 have positive N* at odd k too (large and erratic: 187 at k = 5). Equal positive weights (b/a = 1) give N* = 1.99 at k = 4 and 2.02 at k = 6, which is as close to 2 as the signed case.

Reading. The signed channel gives a bound-state branch with the right shape (a single hump near N = 2), but so does a positive channel with equal weights (even k). So "near N = 2" does not select the sign, and the discrete crossing count k is not a volume with a unit: no integer (k, N) pair solves the condition. The missing piece for qou-m6pc is a map from k to a length together with weights fixed by the Frobenius pairing (the 1.514 / 0.497 weights of PR 13880 are both positive and would need the odd-k branch to come from elsewhere). Stated as an open choice, not resolved: sign of b, and whether k should be continued to non-integer values (the continuation of (-1)^k is a free choice: cos(pi k) versus a modulus).

## Part C: other leads (status only)
- qou-tnur (Tait edge weights): untried arms are relabelling and cable averages on the Tait network; exact computation only to A <= 5.
- qou-4180 (unit kappa_1): no corpus source; V(c) misses by 8.5x. Blocked on the energy-unit choice U-1.
- qou-80vo (GS absorption count): needs a per-molecule word beyond crossing count (InChI map PR 13822); the blind set is reserved for the catalogue thread (PR 13854), so a test here would spend it.

Default if nothing is decided: nothing changes.
