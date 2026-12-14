# Preregistration: isotope and multi-molecule checks (issue #13793, gap 2)

Written and committed before the probe `computations/probes/diatomic_isotope_multimolecule_probe.py` is run.
Data: `computations/data/nist-webbook-*` (NIST WebBook, Huber and Herzberg, owner-permitted, 2026-12-12). Hand-transcribed from a garbled text layout; digits to be rechecked against the PDFs.

Status of every claim below: scope-(a) tests of the units frame, Conditional at most, never Derived.

## Test I: Born-Oppenheimer isotope scaling from H2 (kinematic, no corpus input)
Take H2 NIST omega_e, omega_e x_e, B_e, alpha_e, D_e. Predict HD and D2 using atomic masses (H 1.00782503, D 2.01410178), with rho = sqrt(mu_H2/mu_X):
omega_e -> rho, omega_e x_e -> rho^2, B_e -> rho^2, alpha_e -> rho^3, D_e -> rho^4, r_e unchanged.
Predictions:
- I1: omega_e and B_e predicted within 0.5 percent for HD and D2 (known BO accuracy at the percent level; adiabatic corrections for H2 are about 0.1 percent).
- I2: r_e agrees to 0.02 percent (NIST gives 0.74144, 0.74142, 0.74152).
- I3: D_e (rho^4) and alpha_e (rho^3) agree within 3 percent.
These are tests of the frame (r_e, k from electrons only), not of any q-structure. A pass says nothing about the corpus.

## Test II: universality of the q-rotor and q-number ladders across molecules
The corpus rotor ladder E_J = [J]_q[J+1]_q (hbar_q) predicts E_3/E_1 = 6.2204 for every molecule, and the q-number vibrational spacings increase with v. Measured E_J from B_e, D_e (E_J = B J(J+1) - D J^2(J+1)^2) and vibrational spacing sign from omega_e x_e.
- II1: for N2, CO, HCl, HD, D2 the measured E_3/E_1 is within 0.01 percent of 6 (centrifugal term only), so the q-rotor misses by about +3.7 percent in each. Prediction: fails for all five, same size as H2 (4.48 percent against H2 NIST).
- II2: omega_e x_e > 0 in all five, so measured spacings decrease and the q-ladder (increasing) has the wrong sign everywhere.

## Test III: second-molecule force-constant frame
Frame: r_e = rho a0, k = kappa E_h/a0^2, units fixed by m_e, alpha, hbar, c, with nuclear masses as inertia. Compute (rho, kappa) for each molecule from NIST B_e, omega_e and atomic masses. Corpus predictions to be scored: kappa = 4 (ln q)^2 = 0.04355 (V(c) family, E_h unit) and the Bohr-ring baseline rho = 0.95325 for H2.
- III1: measured kappa for N2, CO, HCl is not within a factor 2 of 0.04355 in any molecule (H2 measured 0.369; expect N2 about 1.7, CO about 1.8, HCl about 0.5).
- III2: kappa and rho vary across molecules by more than a factor 3, so no single corpus constant fixes them; any corpus rule must carry a per-molecule input (count it as a free choice).
- III3: sanity of transcription: Kratzer omega_e^2 = 4 B_e^3 / D_e holds within 2 percent for each row; a larger miss flags a transcription error to fix before scoring.

## Not done
No derivation of r_e or k for any molecule. No ACCURACY row (no compiled Lean class, and results are disagreements). Any negative is reported as scope (a).

## Erratum (added after scoring, 2026-12-12)
Prediction II1 said the measured E_3/E_1 is within 0.01 percent of 6. That is wrong for the light molecules: N2 and CO are, but H2 (5.9535), HD (5.9657), D2 (5.9775) and HCl (5.9970) lie 0.05 to 0.8 percent below 6 from centrifugal stretching. The original text above is left as written; the scoring uses the measured values.
