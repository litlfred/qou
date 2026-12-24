# Preregistration: which corpus density sets the Pauli-ladder scale? (2026-12-07)

Written and committed before the probe is run. Scope (a), diagnostic, nothing wired. User 2026-12-07 00:22Z: "Do the
probes and follow any leaves you can". Bean qou-8d6i §3j (a_kin 8.0224 sphere vs 11.6732 FCC), issue #12566.

## Corpus read first
- `computations/pauli_ladder_conditional.py`: d = 8 eps_F/(3A), eps_F = (9 pi/8)^(2/3) (hbar c)^2/(2 m_N r0^2), with
  r0 = r0_FCC = (3/(4 pi sqrt2))^(1/3)(3/2) lambda_pi (owner tap 2026-12-04 16:43Z), so a_kin = eps_F/3 = 11.6732 MeV.
- `coulomb_energy.nuclear_radius_fm`: R = c lambda_pi A^(1/3), with c = q0^2 (owner rulings 2026-12-04).
- `docs/audits/2026-12-06-asymmetry-volume-deficit-is-dos-mass.md`: on the FCC complex, nearest-neighbour hopping at
  filling 1/4 gives m*_DOS/m = 2.4366 (a derived count), so a_band = 11.6732/2.4366 = 4.79 MeV.
- `docs/audits/2026-12-07-sector-share-symmetry-term.md`: the ladder at 11.67 overshoots (r1 band means -1.6 to -4.3 MeV).
- Literature, for comparison only: in a degenerate two-fluid gas, a_kin = hbar^2 k_F^2/(6 m*) (Bethe-Weizsaecker;
  Bethe-Bacher 1936). The textbook kinetic part is about 12 to 13 MeV and the rest of a_sym is a potential part. In the
  corpus model that potential part is carried by the like/pn edge weights.

## Candidates (fixed in advance; each is a corpus Reading, none is fitted)
The ladder step is linear in eps_F, so the step at kinetic scale a is pauli(row) * a / 11.6732.
- K1, FCC continuum (the ruled one): a = 11.6732.
- K2, sphere at r0 = lambda_pi: a = 8.0224.
- K3, Coulomb cell density r0 = q0^2 lambda_pi: a = 8.0224 / q0^4 (computed exactly).
- K4, FCC lattice band (DOS mass): a = 11.6732 / 2.4366 = 4.79.

## Score
Target r0 = need - model on the 1009 beta- rows (`g2_twist_isospin_slope/per_row.json`). Score each candidate by
SSE(r0 - step_a). Decoy null: 2000 seeded a, log-uniform on [1, 30] MeV. Report each candidate's percentile, meaning the
fraction of decoys with a larger SSE. The diagnostic optimum a*, the minimiser over a, is reported and never proposed.
Look-elsewhere: there are 4 candidates, so a single pass at the 95th percentile is expected by chance with probability
about 0.19.

## Predictions
Q1: K1 is not the best of the four (the overshoot in r1 says the ruled scale is too large).
Q2: the diagnostic optimum a* lies between 4.79 and 11.67.
Q3: no candidate beats 99 % of decoys while every other candidate stays below 50 %. In other words, the data do not
single out one density.
Q4: the ordering of K1 to K4 by SSE is the same on odd-A rows alone (pairing removed).

## Falsifiers
Each failure is reported. Nothing is wired. A change of the ruled density would be put to the owner on a card, with
the selection hazard stated.
