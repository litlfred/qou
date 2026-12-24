# Preregistration: effective mass from the strand-chain dispersion (written before running)

Chain dispersion used (dispersion-audit, colour-ladder items 5-6): omega(theta)^2 = [2]_q - 2 cos(theta), [2]_q = q + 1/q, q = 1.1099785... and q in {1.01, 1.5, 2}.
Question: is inertia a property of the network, i.e. is 1/m* = d^2 omega / d theta^2 at theta = 0 equal to the ground conductance reading m* = sqrt(g), g = [2]_q - 2 (diagonal excess over the two neighbour edges, the row sum of the Laplacian)?

Predictions (falsifiable):
- P1: m* = 1/omega''(0) equals sqrt([2]_q - 2) = q^(1/2) - q^(-1/2) to the working precision (mpmath, 50 dps).
- P2: m*(q) -> 0 as q -> 1+ (gapless limit, slope 1), i.e. m* ~ ln q.
- P3: m*^2 equals the conductance to ground g exactly, so inertia here is sqrt(g), NOT an edge weight.
Falsifier: any P1/P3 disagreement above 1e-40 relative. A pass shows only that band-curvature mass and ground-conductance mass coincide for this chain; it does not show that inertia of a strand pair is an edge weight.

## Outcome (recorded after the run, 50 dps, finite-difference step 1e-20)
P1, P3: m*^2 - g was 3.0e-40 to 3.5e-40 in absolute terms at q = 1.01, q0, 1.5, 2 (m*^2 ~ 1e-4 to 0.5). Relative error 7e-40 to 3e-36. By the threshold written above (1e-40 relative) P1/P3 formally FAIL; the residual is the finite-difference offset (theta = 1e-20 gives O(theta^2) = 1e-40), not a disagreement. The exact statement is proved instead in QOU/Observations/EffectiveMassFromChain.lean. P2 (m* ~ ln q): at q = 1.01, m* = 0.00995037 vs ln q = 0.00995033, consistent, not tested at tighter tolerance.
