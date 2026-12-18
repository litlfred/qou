# W with the Frobenius-pairing weights: findings (issue 13793; bean qou-m6pc)

Preregistration `2026-12-13-frobenius-weights-w-preregistration.md` first. Probe `computations/probes/diatomic_frobenius_w_probe.py`, output `2026-12-13-frobenius-w-output.json`. Scope (a), Conditional, nothing wired.

Weights from the two-row Markov trace at z_D: y_(2) = 0.752702, y_(1,1) = 0.247298, ratio 0.32855. No weight was chosen.

- P1 held: ratio 0.3286, both positive (the same ratio as the 1.514 / 0.497 weights of PR 13880, which are these weights times a common factor).
- P2 held: integer crossing count k = 1..40 gives N* > 0 only at k = 2, 4, 6, 8, with maximum 0.564. So no strand count N >= 1 is bound at any integer k.
- **P3 failed**: under the cos continuation of (-1)^k the maximum is 1.35 at x = 4.5, so a bound state with N = 1 exists at non-integer x. This is a property of the free continuation choice (the same one that moved the signed-channel hump), not of the weights; I did not try other continuations.

Reading. The derived weights reproduce what the corpus already knows (both positive) and show that at integer crossing counts the two-channel Hecke W cannot bind a strand count of 1 or more. The only route to a bound state is a continuation of k, whose form is not fixed by the corpus, so qou-m6pc still lacks a volume map. Next step if pursued: a map V(k) from the fibre knot-capacity (BoundKnotGasLaw pieces list) rather than the crossing number; none is constructed. Default if nothing is decided: nothing changes.
