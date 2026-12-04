# Tetrahedral folding at magic shells: step-by-step activation, binding, rebound (PREREGISTRATION)

Date: 2026-12-04. Written before any number below was computed. Diagnostic only:
nothing here enters production, a proof, or the scorecard. AME2020 values are used
only as comparisons, never as inputs to a model statement.

## Literature first

- Wefelmeier (1937), Wheeler (1937), Hafstad and Teller (1938): alpha-particle model;
  binding of the 4n nuclei is about n·B(4He) plus a constant energy per alpha-alpha
  contact ("bond"), counted on close-packed clusters (8Be 1 bond, 12C 3, 16O 6).
- Dennison (1954), Bijker and Iachello (PRL 112, 152501, 2014): 16O as a tetrahedron
  of four alphas (T_d symmetry) is supported by its rotational spectrum.
- Everling; Cook and Dallacasa (FCC model): harmonic-oscillator shells are nested
  tetrahedral layers. Per species the closures are 2·Te(N) = 2, 8, 20, 40, 70, 112,
  168, where Te(N) = (N+1)(N+2)(N+3)/6 is the tetrahedral number.
- Mayer, Haxel–Jensen–Suess (1949): the observed 28, 50, 82, 126 need a spin-orbit
  term that lowers the top j = l + 1/2 subshell of the next oscillator shell
  (size 2(N+1)) into the closed shell below.
- Corpus: `QOU.BraidsAndKnots.BraidWordOnShellAndMagicReadout` already proves the split
  (N+1)(N+2) = 2(N+1) + N(N+1) that yields 2, 8, 20, 28, 50, 82, 126.
  `prop:high-energy-impact-folding-rebound` gives the fold staircase: cumulative fold
  thresholds E_1 < ... < E_m, rebound E_rebound = E_cm − ΔE_fold, hysteresis = ΔE_fold.

## Definitions (chosen here, stated so they can be disputed)

Along the N = Z alpha chain (n alphas, A = 4n):

- binding B(n);
- activation a(n) := S_α(n) = B(n) − B(n−1) − B(1): the energy to unfold the n-th
  alpha back out, read as the n-th fold threshold of the staircase;
- rebound jump r(n) := a(n) − a(n+1): how much easier the next fold is to undo. A
  large positive r(n) is a closure signature.

Geometry: alphas on FCC sites, a "bond" is a nearest-neighbour contact; C(n) = most
contacts any n-site FCC cluster can have (search, so a lower bound if the search is
not exhaustive).

## Predictions

- P1. AME r(n) > 2 MeV at n = 4 (16O), 10 (40Ca) and 14 (56Ni).
- P2. Production model (`mass-table-comprehensive` `B_pred_MeV`) shows no r(n) > 2 MeV
  at n = 10 or n = 14.
- P3. The 10-alpha tetrahedral pyramid (side 3) is NOT a most-contact FCC cluster, so
  pure contact counting does not pick out 40Ca.
- P4. Adding the edge row of the next tetrahedral layer (4 sites, giving 14 alphas =
  56Ni geometry) gains fewer contacts than the best 4-site addition to the pyramid.
  So contact counting disfavours the spin-orbit intruder geometry.
- P5. AME (B(n) − n·B(1))/C(n) is within ±15 % of its mean for n = 2..10
  (Hafstad–Teller bond energy roughly constant).
- P6. The fold-ribbon readout word (σ0σ1⁻¹)^m changes closure type (knot vs
  3-component link) exactly at 3 | m; no corpus dictionary maps m to alpha count, so
  no claim about magic numbers will be made from it.

A failed prediction is reported as failed.
