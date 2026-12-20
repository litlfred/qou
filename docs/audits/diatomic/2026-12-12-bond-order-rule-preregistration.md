# Preregistration: bond-order rule for the diatomic force constant (issue #13793)

Committed before the probe `computations/probes/diatomic_bond_order_probe.py` runs. Scope (a), Conditional ansatz, never Derived. No Lean class exists, so no ACCURACY row can follow.

## Inputs
- Bond order n per molecule from the InChI thread's table (`computations/probes/inchi_braid_map/molecule_table.json`, PR 13822, an ansatz: order b is b crossings, single kink, Hopf, trefoil): H2 1, HD 1, D2 1, N2 3, CO 3, HCl 1. InChI itself has no bond order; n is read from the structure.
- kappa_X = mu_X (omega_e / E_h)^2 in E_h/a0^2 from NIST (computations/data/nist-webbook-*), atomic masses, as in the earlier probe.

## Rule under test
kappa_X = n_X * kappa_1, one unit kappa_1. The corpus does not supply kappa_1 (the V(c) value 0.04355 was 8.5 times too small), so the test is of the RATIOS only; the unit is taken from H2 (one free scale, declared).

## Predictions (stated before scoring)
- B1: kappa(N2)/kappa(H2) = 3, kappa(CO)/kappa(H2) = 3, kappa(HCl)/kappa(H2) = 1. My expectation from the earlier table (4.0, 3.3, 0.9): HCl and CO within 15 percent, N2 not (miss about 33 percent). So the rule passes on 2 of 3 and fails on N2.
- B2: the exponent p in kappa ratio = n^p, read from each ratio, is not constant: N2 about 1.26, CO about 1.09. Diagnostic only; a fitted p would be a fit and is not adopted.
- B3: kappa_1 with the corpus value 4 (ln q)^2 times n misses by 7.6 to 34 times for all molecules (already known; restated for completeness).
- B4: r_e is not a function of n alone: rho(HCl, n=1) = 2.41 against rho(H2, n=1) = 1.40, so no integer-crossing rule fixes the bond length. Fails by construction.

## Not done
No derivation of kappa_1. No claim about physics of N2. Held-out molecules (O2, F2, NO, Cl2) are not available; if the user uploads them the n = 2 and n = 1 cases would be scored without any change to the rule.
