# Results: binding from the Jones/Markov trace of the nucleus link (route A)

Preregistration: PREREGISTRATION.md (07d046c795, committed before the run).
Engine: exact python-flint fmpq, proton pin, convention D, two-row seminormal representations.
Witness: nucleus-link-jones.witness.json.

## Controls (all pass)
C1 tr(1) = 1, tr(s) = z_D for n = 2..12; C2 Hecke and braid relations; C3 reproduces the corpus
witness mu_pn = 1.000611191406880779613518439037 and tr_free(pn) to 30 digits; C4 cyclic rotation
invariance; C5 Delta-conjugation (s_i -> s_{n-i}) invariance.

## Main finding: the trace factorises exactly over bonds
For every placement computed, tr W_atom / tr W_free equals the product over bonds of a factor that
depends only on the nucleon the bond's inner letter enters:
  mu_p = 1.001057752545159...  (bond enters a proton)
  mu_n = 1.000611191406880...  (bond enters a neutron)
and tr W_free is the same for every placement (product of block traces). Checked on all placements
of 2H, 3H, 3He, 4He (e.g. 3He npp = mu_p^2, 4He npnp = mu_p^2 mu_n, 4He pnnp = mu_n^2 mu_p).
So with G^3 bonds on a chain, B(nucleus) = -E0 * sum over bonds of ln mu(entered nucleon):
every bond unbinds by 0.0026 (n) to 0.0044 (p) MeV, independent of its partner and of the rest of the
nucleus. No arm or averaging can change the sign: every factor is above 1.

## Table (B in MeV; E0 = m_e/(q0(q0-1)) = 4.1859 MeV)
| nuclide | AME B | P0 B | P1a B | P1b B | P0 B/AME |
|---|---|---|---|---|---|
| 2H | 2.2246 | -0.00349 | -0.00359 | -0.00339 | -1.57e-03 |
| 3H | 8.4818 | -0.00636 | -0.00644 | -0.00627 | -7.50e-04 |
| 3He | 7.7180 | -0.00761 | -0.00770 | -0.00752 | -9.85e-04 |
| 4He | 28.2957 | -0.01047 | -0.01057 | -0.01038 | -3.70e-04 |

Log-average variant (secondary) agrees to within the two per-bond factors; see the witness.

## Reading (scope (a))
- The chain-of-blocks link with gamma-gamma G^3 bonds does not bind any light nucleus under any
  preregistered weighting. Placement averaging (P0) and the one-sided weak-vertex weights (P1a, P1b)
  only move the result between the two per-bond factors.
- The exact per-bond factorisation means this link carries no pair, three-body or saturation
  structure: binding is (number of bonds) x constant, the same failure F6b proved for single-crossing
  bonds (2026-11-30), now with a mild dependence on the entered nucleon.
- What is excluded is this construction of the nucleus link, not the trace: binding from a link
  invariant needs a link whose bonds do not split off (a non-split link class), which neither the
  single-crossing nor the G^3 bond provides.
- Backups named in the preregistration (symmetric bond word; N26 nucleon classes) are not run here.
