# Preregistration: isotopologue rotational-constant ratios (bean qou-zf3b)

Committed 2026-12-19 before any comparison value was read into a script. Milestone qou-zfm0.

## Hypothesis (named, Conditional)

**BO**: Born-Oppenheimer, one potential per molecule shared by its isotopologues; equilibrium geometry unchanged by
isotopic substitution. Rotational constant B = h / (8 pi^2 c I), so ratios are ratios of moments of inertia.

## Routes (both reported; neither chosen by its miss)

Masses from the production witness `computations/master-atlas-80dps.witness.json` (CAL-1/2 and the QOU nucleon masses):

- R1 (constituent, binding-free): M(1H) and M(2H) = `nuclide_summary` `M_constituent_MeV` (atom = nucleons + electron, no
  nuclear binding). M(16O) the same.
- R2 (production binding): as R1, but M(2H) lowered by the production deuteron binding `B_pred_MeV` of
  `computations/mass-table-comprehensive.witness.json` (row Z=1, A=2). M(16O) lowered by its `B_pred_MeV` row likewise.

H2O/D2O geometry: angle theta(H2O) = `observables/theta_h2o_deg` (Table 3.3b q-weighted VSEPR); the bond length r
cancels in every ratio. Exact rational arithmetic, cos by a rational cut (exact_cuts.py).

## Observables

- O1: B(H2)/B(D2) = M(D)/M(H) (atomic masses, electrons on the atoms). Prediction from each route.
- O2: A(H2O)/A(D2O), B(H2O)/B(D2O), C(H2O)/C(D2O) from the three principal moments of the C2v molecule.

Expected misses, stated now: R1 is high on O1 by about B_d / M(D) (about +1.2e-3), because the deuteron binding is
missing; R2 carries the production deuteron binding error instead. O2 is compared with ground-state (v = 0) constants,
which include vibrational averaging that BO-equilibrium ratios omit: the miss is expected at the per-cent level.

## Comparison targets

- O1: NIST Chemistry WebBook (SRD 69), constants of diatomic molecules, ground state X 1Sigma_g+, B_e:
  H2 https://webbook.nist.gov/cgi/cbook.cgi?ID=C1333740&Mask=1000 , D2 https://webbook.nist.gov/cgi/cbook.cgi?ID=C7782390&Mask=1000 .
- O2: NIST CCCBDB (SRD 101), experimental rotational constants: H2O https://cccbdb.nist.gov/exp2x.asp?casno=7732185 ,
  D2O https://cccbdb.nist.gov/exp2x.asp?casno=7789200 .

Comparison values only; cited; not mirrored.

## Pass tests (fixed now)

- O1: |relative residual| <= m_e/m_p (about 5.4e-4), the electron and BO-breakdown envelope. Scored per route.
- O2: |relative residual| <= 3 % for each of A, B, C (the vibrational-averaging envelope used in zf3d).
