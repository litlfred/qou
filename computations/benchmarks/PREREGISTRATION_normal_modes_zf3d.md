# Preregistration: harmonic normal-mode ratios from the mass-weighted network Laplacian (bean qou-zf3d)

Committed 2026-12-11 before the script was written or run. Milestone qou-zfm0. Owner's prompt: Carl, 2026-12-11 19:05Z,
"check electrical network spectral properties".

## Disclosure (not blind)

At 19:15Z I posted rough harmonic estimates in the thread for two of these observables: H2O nu3/nu1 (about 1.015 vs 1.027) and
CO2 nu3/nu1 (about 1.91 vs 1.69). Those two are therefore **not blind** and are labelled so. The isotopologue observables below
(B1-B3) had not been computed or looked up when this file was committed; they are the blind tests.

## Route (one route, fixed now)

Normal modes are the spectrum of the mass-weighted spring Laplacian M^(-1/2) K M^(-1/2), the same object as a weighted
electrical network (MathlibExt/Electrical: weighted Laplacian spectra, Kron/Schur reduction). Model: central (valence) bond-stretch
springs only, one force constant k per bond type, equal on symmetry-equivalent bonds, no bend or interaction constants. Force
constants then cancel in every ratio below. Closed forms (standard valence-force-field results):

- bent XY2, angle theta: lambda_sym = (k/m_Y)(1 + (m_Y/m_X)(1 + cos theta)), lambda_asym = (k/m_Y)(1 + (m_Y/m_X)(1 - cos theta)).
- linear YXY: lambda_sym = k/m_Y, lambda_asym = (k/m_Y)(1 + 2 m_Y/m_X).
- isotopologue: the same k (Born-Oppenheimer input, stated as a hypothesis, not derived).

Inputs, all from QOU, none measured: theta(H2O) = production witness `theta_h2o_deg` (Table 3.3b, q-weighted AX2E2);
masses = `M_constituent_MeV` of the nuclide summary in `computations/master-atlas-80dps.witness.json` (Z m_p + N m_n + Z m_e,
no binding). Missing binding changes mass ratios by under 1 percent, which moves these ratios by under 3e-4. Masses for nuclides
not in that summary (13C) are built the same way from the witness's m_p, m_n, m_e.

## Observables

- A1 (not blind): nu3/nu1 of H2O. A2 (not blind): nu3/nu1 of CO2.
- B1 (blind): nu3(D2O)/nu3(H2O). B2 (blind): nu1(D2O)/nu1(H2O). B3 (blind): nu3(13C16O2)/nu3(12C16O2).

## Comparison targets

Gas-phase fundamentals from NIST sources (Chemistry WebBook / CCCBDB, SRD; cited, comparison only), read after the run is coded.
For CO2 nu1 the target is the centroid of the Fermi dyad (about 1285 and 1388 cm-1), fixed now; the upper component is also reported.

## Expectations and pass tests (fixed now)

This is a harmonic, central-force model, so it is not expected to reach experimental precision. Reported for every observable:
the signed relative residual. Pass test for the blind isotopologue ratios B1-B3: |relative residual| <= 3 percent, the typical
size of anharmonic corrections to isotope ratios. No pass bar for A1-A2. No alternative model is added after seeing the results.
