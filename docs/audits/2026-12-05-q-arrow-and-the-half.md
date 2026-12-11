# The arrow from real q != 1, and whether it gives the 1/2 (2026-12-05)

Scope (a), nothing wired. Issue 12124, PR 12145. Preregistration (with the q-to-1 scan addendum, both pushed before their runs): computations/probes/q_arrow_half/PREREGISTRATION.md. Probes: q_arrow_probe.py, q_scan_probe.py, witnesses q-arrow.witness.json, q-scan.witness.json. Owner hint: "Positive real q not 1 gives direction."

## H2: does the orientation-odd part give the 1/2? No, it gives (q-1)/(q+1)-type factors
Decompose the forward coupling F(q) = q-1 under the bar involution (q -> 1/q, sigma <-> sigma^-1): odd part O = (q-1)(q+1)/(2q) = h/2 (h = q - 1/q), even part E = (q-1)^2/(2q). Exact sympy identities against the premise P = (q-1)/2:
- O/P = (q+1)/q, limit 2 at q=1; E/P = (q-1)/q; none of O, E, O-E, D+O/(O+E), D+E/O equals P.
- E/O = (q-1)/(q+1) = tanh(lambda/2) = T exactly.
- P = T (q+1)/2 exactly. At q0: P = 0.0549893, T = 0.0521231, P/T = 1.054989 (= (q0+1)/2). Both lie in the Nilsson window 0.05-0.08.
So the premise and tanh(lambda/2) agree to first order in q-1 (both tend to (q-1)/2) and differ by the factor (q+1)/2, which is 1.055 at q0. The "1/2" in the premise is the q -> 1 limit of 1/(q+1) times (q-1); it is not an orientation-odd quantity. Replacing the premise by tanh(lambda/2) is a different reading (kappa 0.0521), named, not adopted.

## H1: does q != 1 select forward-only? An arrow exists, but different quantities point opposite ways
At q0: the forward step exceeds the backward one (D+ - D- = (q-1)^2/q > 0) and |q| > |-1/q|, both pointing forward. The convention-D ILP cost points backward (backward cheaper in 8 of 9 (n,L) cases). So the arrow from q != 1 is real, but it is not a unique selector of forward. Preregistered verdict: REFUTED as a unique selector.

## q -> 1 scan (H3, lengths 2-4; gap G = min E(forward) - min E(backward))
| q | h | G/h at L=2 | L=3 | L=4 |
|---|---|---|---|---|
| q0 = 1.10998 | 0.20906 | 1.0163 | 3.0489 | 4.5734 |
| t=0.25 | 0.05425 | 1.0011 | 3.0033 | 4.5050 |
| t=0.1 | 0.02188 | 1.00018 | 3.00054 | 4.50081 |
| t=0.01 | 0.002198 | 1.0000018 | 3.0000054 | 4.5000082 |
| 1/q0 = 0.90092 | -0.20906 | 1.0163 | 3.0489 | 4.5734 |

Results by the preregistered rules: LINEAR IN h: yes (G/h varies by under 10% for t <= 0.25 at every length; it tends to 1, 3, 4.5 as q -> 1). SIGN FIXED: yes (G has the sign of h at every q > 1 tested, and the opposite sign at the bar-image 1/q0, with the same magnitude). So the cost gap closes linearly in h and is exactly odd under q -> 1/q; for real q > 1 the preferred direction under this cost is backward, set by sign(h).

## Reading
The hint is right that real q != 1 supplies an orientation-odd quantity, proportional to h and vanishing at q=1. But (1) it gives a direction that depends on which quantity is asked (step size and eigenvalue forward; this cost backward), so it does not pick forward-only by itself, and (2) it does not produce the 1/2: the odd/even ratio is tanh(lambda/2), and the premise differs from it by (q+1)/2.

## Caveats
H3 words of length at most 4 only for the scan; the cost's backward preference is the trace asymmetry noted in the H4/H5 audit. F(q) = q-1 is the corpus two-field forward coupling; other choices of F were not tested.
