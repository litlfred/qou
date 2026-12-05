# Uncapped edge-row knot rule, and candidate sources of (q0-1)/2 (qou-jn4w, issue 12124)

Preregistrations (pushed before running): computations/probes/shell_knot_uncapped/PREREGISTRATION.md, computations/probes/dirac_ls_reduction_factor/PREREGISTRATION.md. Nothing wired; no measured value enters.

## Uncapped edge-row rule R3/R4 (2 trials, both fail, scope a)
Exponents max(g,1), gains up to 6. R3: closure hits 1/8, control 4/8; R4: closure 1/8, control 4/8. Fail (control above 3). 40 to 42 of 64 nuclei give a SnapPy hyperbolic solution; the rest (words of 30 to 36 crossings) return no all-positive solution and are counted as no change, not retried. 18 and 13 distinct volumes. None of the 14 PR 12129 knots, 4_1 or Borromean appears. The knots are not the census knots: they are 18 to 36 crossing words.

## Lattice Dirac reduction factor (3 candidates, none derives the premise)
Premise (q0-1)/2 = 0.0549893. Window 0.05 to 0.08.
- T1 two-site edge, spin-flip over symmetric hop = tanh(lambda/2) = (q-1)/(q+1) = 0.0521231: inside the window, 5.2 % below the premise, not equal.
- T2 tetrahedral cell, 4 sites 6 edges, spinor hop q^(+-1/2): smallest nonzero level gap over mean gap 0.0381 (-31 %), over bandwidth 0.0127; outside the window. The exact spectrum is three doublets near -1 and one at 3.007, so the spin-dependent splitting is of order 0.05 absolute, consistent in size with T1 but not a clean ratio. The definition of the ratio in the preregistration was loose; I report both readings as computed, no third reading tried.
- T3 lattice momentum: [P,x] has cosh(lambda p/2) >= 1, so it can only raise l.s/(hbar Omega) above 2 (scope b).

Reading: the premise is of the same size as the natural edge quantity tanh(lambda/2) = (q-1)/(q+1), differing from (q-1)/2 by the factor 2/(q+1) = 0.948. That is a structural hint, not a derivation; adopting tanh(lambda/2) in place of the premise would be selection by closeness and is not proposed. Literature (Dirac oscillator, relativistic mean-field spin-orbit) not yet read for this audit; to do before any follow-up.
