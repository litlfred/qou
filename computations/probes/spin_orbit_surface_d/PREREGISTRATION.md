# Does a derived surface term supply D, and what does the corpus definition say about the 1/2? (frozen before the run)

Follow-up of PR 12343 (issue 12342). Beans qou-jn4w, qou-frso. Scope (a), nothing wired.

## Literature first
Nilsson modified oscillator and the Mayer / Haxel-Jensen-Suess shell model (spin-orbit and l^2 terms); the finite-well to oscillator mapping (Bohr-Mottelson vol. 1, ch. 2: a flat-bottomed well lowers high-l levels, which the l^2 term imitates). Corpus: PR 12343 audit (window C/D 2.18 to 22.7); PR 12323 audit (the cell complex gives the NEUMANN sign of the Weyl surface term, magnitude not derived; the Weyl level law counts levels without angular-momentum labels); PR 12345 audit (heavy asymmetry A-shape lives in the cell terms; a Dirichlet Weyl term closes 26-28 % at A >= 91, not l-resolved); `QOU/MassTheory/FramingSpinOrbitDiracScale.lean` (the corpus definition of C and D, read, not chosen).

## Part 1: the convention, read from the definition (no run)
`nilssonCentroidLevel C D N l aligned = N + 3/2 + D (l(l+1) - N(N+3)/2) + C (l.s)` with l.s = l/2 (aligned), -(l+1)/2 (anti-aligned); `RadialSpinOrbitReductionHypothesis` docstring: C = -2 kappa_Nilsson, D = -kappa mu, hypotheses C = -(q-1), D = -(q-1)/4. I will state which quantity the premise (q0-1)/2 is in that definition.

## Part 2: l-resolved derived surface? (frozen)
The Weyl law is l-blind, so it cannot give D. The only l-resolved surface problem available without a new root-find is the hard-wall (Dirichlet) ball, levels hbar^2 x_{n,l}^2 / (2 m R^2), x_{n,l} = n-th zero of j_l (mpmath besseljzero), R = lambda_bar_pi A^(1/3). In units of hbar omega (corpus hbar omega = (5/4)(3/2)^(1/3) hbar^2/(m lambda_bar_pi^2 A^(1/3))): E/hbar omega = x^2 / (2 (5/4)(3/2)^(1/3) A^(1/3)). The Neumann ball (the derived sign) needs zeros of j_l', which have no closed form and no library routine, so it is NOT run (reported as not done). Add the spin-orbit term C (l.s) with C in {0, -(q0-1), -(q0-1)/2}; gap criterion of PR 12343 (7 largest gaps with cumulative filling <= 184, hits against 2,8,20,28,50,82,126); A in {40, 100, 208}.
Predictions: P1 C = 0 gives <= 3 hits at every A. P2 no (C, A) with C != 0 reaches 6 hits. P3 the three A give different closure sets (the surface term is not scale free).
Decision: a hard-wall l-dependence is a comparison, not a derivation of D. If P2 fails, report the closure set and that the Dirichlet sign is not the derived one.
