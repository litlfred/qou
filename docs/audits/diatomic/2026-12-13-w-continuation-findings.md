# Continuation of the signed Gibbs weight: findings (issue 13793; bean qou-m6pc)

Preregistration `2026-12-13-w-continuation-preregistration.md` committed first. Probe `computations/probes/diatomic_w_continuation_probe.py` (exact: sympy closed forms in q, log q, pi; every location a rational cut, no root finder), output `2026-12-13-w-continuation-output.json`. Scope (a), Conditional, negative; nothing wired.

W(x) = q^x - cos(pi x) q^-x, N*(x) = -x W'(x)/W(x).

| prediction | result |
|---|---|
| P1 single hump near x = 5 with max in 1.9 to 2.3 | **failed**: maximum N* = 5.48 at x = 3.63 (W there is 1.19, not a zero); N* > 0 on three separate windows, (3.009, 3.965), (5.020, 5.953) and (7.035, 7.934) (certified sign-change cuts), not on one connected interval |
| P2 N* = 2 roots with ratio near 2 | **failed**: roots 3.20 and 3.90, ratio 1.22 |
| P3 weight giving peak exactly 2 within 10 percent of 1 | **failed**: |b/a| = 0.44 |
| P4 no bound state at even x | held: N* from -1.01 (x = 2) to -1.63 (x = 14) |

Reading. The integer-k hump of PR 13902 (peak 2.07 at k = 5) is not robust to continuation: the cos continuation moves the maximum to x = 3.63 and raises it to 5.5, because between integers the oscillating term changes W faster than at the integers where it only flips sign. So "N* near 2 at k = 5" was a property of the integer sampling, not of the weight; the near-integer coincidence reported before (2.07) should be dropped as evidence. The one stable feature is structural: even crossing counts never bind, in both the discrete and the continued form, so any bound-state branch of this W lives on odd k (the antisymmetric channel with a negative sign). Choice of continuation of (-1)^k remains free; nothing in the corpus fixes it, so no further test is run on it (that would be selection).

Consequence for the bean: qou-m6pc stays open; what a derivation needs is the volume as a function of k fixed by the Frobenius pairing, not a continuation chosen by hand.

Default if nothing is decided: nothing changes.
