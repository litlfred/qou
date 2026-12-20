# Preregistration: Coulomb and Kron mechanisms for the force-constant unit (issue #13793)

Committed before `computations/probes/diatomic_kappa_unit_probe.py` runs. Scope (a), Conditional readings only; no Lean class, so no ACCURACY row. Target: measured kappa = mu (omega_e/E_h)^2 in E_h/a0^2 for H2, HD, D2, N2, CO, HCl (computations/data/nist-webbook-*, earlier probe output). Bond order n: H2, HD, D2, HCl 1; N2, CO 3 (InChI thread table, an ansatz).

Literature first: the corpus has the Kron ladder conductance `1 - 1/q` per colour step (`2026-12-04-binding-error-anatomy.md`, `mtower-network-reading`, Dirichlet-to-Neumann) and a Coulomb edge weight (`2026-12-05-tait-edge-weight-derivation.md`). Neither is stated as a force constant, so each needs a reading with a free choice, declared below. The textbook reference is that the curvature of a Coulomb pair potential is 2/r^3; this is stated as the candidate, not as a derivation.

## Candidates (every free choice listed)
- C1, Coulomb curvature: kappa = 2 n / rho^3 (two unit charges at separation rho a0; n bonds in parallel). Free choices: unit charges, parallel counting, and rho taken as the MEASURED r_e (so C1 tests kappa given r_e, not a derivation of r_e).
- K1, Kron: kappa = n (1 - 1/q0), a dimensionless conductance read as E_h/a0^2. Free choice: the unit assignment (no dimensional rule fixes it); uses q0 only.
- K2, Kron squared: kappa = n (1 - 1/q0)^2 (energy-like quadratic in the conductance, hbar_q^2 per step). Same unit free choice.
Pass criterion: within 30 percent of measured kappa for the molecule.

## Predictions (stated before scoring)
- P1: C1 fails (outside 30 percent) for at least 4 of the 6 molecules (expected H2 about +97 percent, N2 about -54 percent, HCl about -57 percent).
- P2: K1 and K2 fail for all six (K1 about 0.099 against 0.37 to 1.47; K2 an order of magnitude smaller).
- P3: no candidate reproduces the spread of kappa across the six (factor 4.4); report the ratio of predicted to measured spread.
- P4: C1 with the bond-order multiplier is worse than C1 without it for N2 (the n factor pushes N2 and CO the wrong way relative to rho^-3 falling with rho).
Free choices counted: C1 three, K1 and K2 one each.
Open ask: O2, F2, NO, Cl2 pages not available from the owner for now; the n = 2 held-out test stays open.
