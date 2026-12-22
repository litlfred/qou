# Preregistration: hydrogen isotopes H, D, T, read off the spectral side

Date 2026-12-13. The owner uploaded the NIST ASD Levels output for D I (n = 1..12) and T I (10 levels, n <= 3), 14:27Z. This file is written and committed BEFORE any D or T number is computed. Scope (a). Masses (CODATA m_p, m_d, m_t over m_e) enter the probe only.

## Data caveats (from the NIST pages)
- D I (Kramida 2010): most values are experimental. Values in [ ] are interpolated, and values in ( ) are theory plus hyperfine shifts. Centroids (n-only rows) are excluded.
- T I (Kramida 2010): the n = 3 to n = 2 intervals come from Balmer-alpha wavelengths. Each level carries an unknown additive offset: x (theory 1s-2p1/2, |x| about 0.00013 cm^-1), y (|y| <= 0.00020), or z (|z| <= 0.004). So only intervals inside one offset class are used: the y class {2s1/2, 3p1/2, 3p3/2} and the z class {2p3/2, 3s1/2, 3d5/2}. The x class has only two levels. Absolute T I values are not tested.

## The algebra being tested
To leading order every level scales with the reduced mass m_r = m_e M/(m_e + M), so 1/E for a fixed interval is linear in 1/M. For three isotopes this gives a relation in which the spectra fix the nuclear-mass combination:

  R_iso = (1/E_H - 1/E_D) / (1/E_D - 1/E_T) = (1/m_p - 1/m_d) / (1/m_d - 1/m_t).

If the nuclear masses were exactly 1:2:3, this would be 3. With the real nuclear masses it is 3.006652. The 0.22% gap is nuclear binding, read off from atomic lines.

## Predictions
- I1 (D, full F2 model with the deuteron mass, no nuclear-size term): Rydberg-free ratios R(nlj) for every labelled D I level n = 2..12, excluding centroids, have max |dev| < 3e-9.
- I2 (H vs D, no model): for every level labelled in both, |R_D/R_H - 1| < 1e-7. The leading reduced-mass dependence cancels in R.
- I3 (H vs D absolute): E_D(2P1/2)/E_H(2P1/2) equals the reduced-mass ratio m_r(D)/m_r(H) to within 1e-8.
- I4 (T, the y-class Balmer interval 3p1/2 - 2s1/2): E_T/E_H equals m_r(T)/m_r(H) to within 2e-8, about 4 times the NIST interval uncertainty.
- I5 (three isotopes, interval 3p1/2 - 2s1/2): |R_iso - 3.006652| < 5e-4 and |R_iso - 3| > 2e-3. That means the spectra resolve the non-integer nuclear masses. The same is reported for 3p3/2 - 2s1/2, which also lies in the y class.
- I6 (T, z-class fine-structure check): (3d5/2 - 2p3/2)_T matches the F2 model with the triton mass within 3 times the quoted uncertainty.

## Fail rule
Each item is reported as held or failed, as written. Errata are appended, never edited above.
