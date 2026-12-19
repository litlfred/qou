# Preregistration: H to He+ (adding a proton), read off the spectral side

Date 2026-12-13. Written and committed BEFORE any He II number is computed, and before the data are uploaded (NIST ASD is blocked here; owner to upload the He II levels output). Scope (a). The alpha-particle mass and radius (CODATA) enter the probe only, never a proof.

## The map being tested
H and He+ share the state set (n, l, j). Changing the nucleus is a map between two copies of the same state groupoid, so the Ritz theorem (`QOU.Observations.RitzCombinationGroupoid`) applies to each spectrum unchanged. The prediction is how each piece of a level moves with Z:
- Dirac + recoil depends only on Z alpha and the reduced mass. No new input.
- Leading Lamb prefactor scales as Z^4 mu^3 (from `QOU.Observations.LambPrefactorFromLadder`, density (mu Z alpha)^3/(pi n^3)).
- The Lamb bracket ln(1/(Z alpha)^2) - ln k0(n) + const shifts by exactly -ln 4. ln k0(n), in units of Z^2 Ry, does not depend on Z.
- The nuclear-size term scales as Z^4 <r^2>.

## Data caveat (to check on upload)
If NIST He II levels are mostly theory-derived (not measured), tests Z1-Z2 compare our model with another model, not with experiment. The findings will state, per level, which kind each value is, and count only measured ones as evidence.

## Predictions
- Z1 (Dirac + recoil, Z = 2, alpha mass): Rydberg-free ratios R(nlj) for every labelled He II level with n = 2..8 have max |dev| < 4e-6. This is the H F1 residual (8.2e-7) scaled by the Z^2 growth of the Lamb-to-gross ratio, with a margin of about 1.2x.
- Z2 (plus leading Lamb, plus nuclear size with the CODATA alpha radius): max |dev| < 1e-8.
- Z3 (Z-scaling of the Lamb bracket): the 2S1/2 - 2P1/2 splitting ratio L(He+)/L(H) agrees with 16 (mu_He/mu_H)^3 B_He/B_H within 3%, where B is the leading bracket and B_He = B_H - ln 4. The same ratio without the -ln 4 shift (pure 16 mu^3) must miss by more than 10%, so the log term is resolved.
- Z4 (n^-3 law in He+): n^3 L_n for nS with n = 2..6 agrees within 1%, slope in [-3.00, -2.98].

## Out of scope
Neutral He (two electrons): the electron-electron interaction is not hydrogenic, and nothing here predicts its levels.

## Fail rule
Each item is reported as held or failed, as written. Errata are appended, never edited above.
