# C9-Λ round 3: electron anchor with the core's weight rule (preregistration)

Written 2026-12-03 ~22:50Z, before computing; started on the recommended option of the pending
card (option B), work that can be discarded if another option is chosen. Issue #10846.

The core's weights (`epsPc`, `epsNc` in `NineStrandBetaAmplitude`) are a K-weight `q^(2u−n)` times
the matrix trace of the word in the 3-dimensional `(2,1)` weight space (`wpA1`, `wpA2Inv` for the
proton, `wnB1`, `wnB2Inv` for the neutron). Here the electron word `σ₁σ₂σ₁` is weighted the same way.
A state needs `tr 1 = 1`, so the matrix trace is divided by 3.

| id | electron weight | expectation |
|---|---|---|
| B1 | `tr_{W_p}(σ₁σ₂σ₁)/3` | not within 1 % |
| B2 | `tr_{W_n}(σ₁σ₂σ₁)/3` | equal to B1 if the two weight spaces are isomorphic as H₃-modules |
| B3 | B1 times the K-weight of one down strand, `q⁻¹` | not within 1 % |

If none lands within 1 %, the one-temperature principle is excluded with every electron weight
on record (Markov state, round 2; weight-space trace, here), at scope (a). The choice among B1–B3
is itself a normalisation choice; a hit in only one of them would not count as forced.
