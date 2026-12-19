# Preregistration: held-out n = 2 and halogen test of the bond-order rule (issue #13793)

Committed before `computations/probes/diatomic_heldout_probe.py` runs. Data: NIST pages for O2, F2, NO, Cl2 (computations/data/nist-webbook-*), supplied by the owner on 2026-12-12. Rule frozen from the earlier preregistration (`2026-12-12-bond-order-rule-preregistration.md`): kappa_X = n_X kappa(H2), kappa = mu (omega_e/E_h)^2. No change to the rule, to n, or to the 15 percent pass line is allowed after scoring.

Disclosure: I read the omega_e values off the pages and made a rough mental estimate of the kappa ratios before writing this, so the predictions below are not blind.

Bond orders (InChI-thread ansatz, valence structure): F2 1, Cl2 1, O2 2. NO is a radical with order 2.5, not an integer crossing count; it is scored at n = 2.5 as a diagnostic only and not counted toward the pass tally.

## Predictions
- H1: O2 (n = 2) ratio within 15 percent of 2 (the clean n = 2 test; my rough estimate says about 2.0).
- H2: F2 (n = 1) within 15 percent of 1 (estimate 0.8, borderline).
- H3: Cl2 (n = 1) fails (estimate 0.56): the rule does not hold along the halogens.
- H4: NO at n = 2.5 within 15 percent (diagnostic).
- H5: tally over all ten molecules now measured: the rule passes for HD, D2, O2 and fails for N2, Cl2 at 15 percent; it is not a rule of n alone because the n = 1 spread is 0.56 to 1.0.
- H6: the effective charge zeta = kappa rho^3/(2n) for F2, Cl2, O2 is not in the 2.0 to 2.3 band of N2, CO, HCl, so no single heavy-atom value exists.
