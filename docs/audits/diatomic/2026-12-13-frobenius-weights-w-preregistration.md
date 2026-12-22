# Preregistration: W with the Frobenius-pairing weights (issue 13793; bean qou-m6pc)

Committed before `computations/probes/diatomic_frobenius_w_probe.py` is run. Scope (a), Conditional, no measured input.

Weights are not chosen: the two-row Markov trace on H_2(q) at the canonical parameter z_D = q^3/(q^2+1) fixes y_(2) + y_(1,1) = 1 and q y_(2) - y_(1,1)/q = z_D, so y_(2) = (z_D + 1/q)/(q + 1/q), y_(1,1) = (q - z_D)/(q + 1/q) (hand algebra; the probe recomputes it). W(k) = tr(sigma^k) = y_(2) q^k + y_(1,1) (-1/q)^k, N*(k) = -k (W(k+1)-W(k))/W(k).
- P1: y_(1,1)/y_(2) = 0.328 (the ratio of the PR 13880 weights 0.497/1.514), both positive.
- P2: over k = 1..40, N*(k) > 0 only at even k, and max N* < 1 (so no bound state for a strand count N >= 1 at any integer crossing count).
- P3: under the cos continuation (as in the 2026-12-13 continuation test) max over x in (0,40) of N* is also below 1.
If P2 and P3 hold, the Frobenius-weighted two-channel W has no bound state for N >= 1, which closes this construction for qou-m6pc: a different volume map or extra channels are needed.
