# Preregistration: is the 1/2 a Thomas half? (2026-12-05)

Pushed before running thomas_half_probe.py. Scope (a). Nothing wired. Last item of the shell-gap arc unless something hits.

Open exception from docs/audits/2026-12-05-forward-only-spin-orbit-literature.md: the corpus premise (q0-1)/2 is exactly half of the two-field coupling q-1. Thomas could explain it only if the tensor (Reeb) coupling that sets kappa carries a separable Thomas piece.

## Test
Exact symbolic (sympy) reduction of H = alpha.(p - i m beta f r) + beta m + V(r), V = k r^2/2, to the upper two-component equation, extracting the coefficient c(r) of sigma.L by acting on two exact l=1 spinors with sigma.L = +1 and -2 (difference over 3). Three sectors: vector only (f=0), tensor only (V=0), both.

## Outcome rules
- REFUTED (Thomas does not supply the 1/2) iff: (i) vector-only c equals V'/(4 m^2 r) at leading order (the Thomas half already inside); (ii) tensor-only c equals -f at leading order with no factor 1/2 and no dependence on V; (iii) in the combined case c is the sum of the two at leading order, so no cross piece rescales the tensor term by 1/2.
- SUPPORTED iff the tensor-only coefficient differs from the (g-independent) Dirac value by exactly 1/2 or the combined case rescales the tensor term by 1/2.
- Anything else: report as inconclusive with the measured c.
Controls: sigma.L eigenvalues of the two test spinors checked exactly; f=0,V=0 gives c=0.
