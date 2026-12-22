# Preregistration: continuation of the signed Gibbs weight W (issue 13793; bean qou-m6pc)

Committed before `computations/probes/diatomic_w_continuation_probe.py` is run. Scope (a), Conditional, nothing wired, no measured input. Follows PR 13902 (signed channel (a,b)=(1,-1): N*(k) peaks at 2.07, k=5, odd k only).

Question: is the odd-k branch an artefact of the integer crossing count? Continue W(x) = q^x + b c(x) q^-x, with c(x) = cos(pi x) (analytic) or c(x) = (-1)^floor(x) ... only cos is used (one choice, fixed now), b = -1. Bound condition x W'(x) + N W(x) = 0, N*(x) = -x W'/W.
- P1: with cos continuation N*(x) > 0 on a connected interval around x = 5 and has a single hump, with maximum between 1.9 and 2.3.
- P2: N*(x) = 2 has no solution if the maximum is below 2; otherwise its two roots x1 < x2 have x2/x1 within 20 percent of 2 (a free-ranging statement; nothing in the corpus predicts it).
- P3: the weight ratio b/a at which the maximum equals exactly 2 is within 10 percent of the corpus value |b/a| = 1.
- P4: at x even, N* < 0 for every even x in 2..14 (no bound state), so the branch structure of PR 13902 survives the continuation.
Negatives are reported as such. No bond length is predicted (needs the unit, bean qou-4180).
