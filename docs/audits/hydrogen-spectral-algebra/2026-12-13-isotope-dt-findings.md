# Findings: hydrogen isotopes H, D, T, read off the spectral side

Date 2026-12-13. The preregistration (`2026-12-13-isotope-dt-preregistration.md`) was committed as 8da103e36 before this run. Probe: `computations/probes/hydrogen_spectral_algebra/hydrogen_isotope_dt_probe.py`, with its output in `.out.json`. Data: `computations/data/nist-asd-d-i-levels.json` (66 levels) and `computations/data/nist-asd-t-i-levels.json` (9 levels), both from the NIST ASD Levels output the owner uploaded. Scope (a), empirical comparison only.

| test | prediction | measured | verdict |
|---|---|---|---|
| I1: D I, full F2 model with the deuteron mass (64 levels) | max dev < 3e-9 | 1.78e-9 (interpolated values); experimental 6.1e-10; theory 5.7e-10 | held |
| I2: R_D/R_H on the 64 common levels | < 1e-7 | max 3.3e-9 | held |
| I3: E_D/E_H at 2P1/2 vs the reduced-mass ratio | < 1e-8 | -8.1e-9 | held, barely |
| I4: T vs H on the Balmer-alpha y-class interval (3p1/2 - 2s1/2; 3p3/2 - 2s1/2) vs the reduced-mass ratio | < 2e-8 | -6.7e-9; -4.8e-9 | held |
| I5: three-isotope R_iso on 3p1/2 - 2s1/2 | within 5e-4 of 3.006652, more than 2e-3 from 3 | 3.0067874: 0.9 sigma from the mass value, 44 sigma from 3 | held |
| I5: the same on 3p3/2 - 2s1/2 | same | 3.0067125: 0.4 sigma from the mass value, 44 sigma from 3 | held |
| I6: T fine-structure ratio (3d5/2 - 2p3/2)/(3p1/2 - 2s1/2) vs the model with the triton mass | within 3 sigma | -4.2e-10, which is 0.06 sigma | held |

## Reading
- The isotope algebra holds on the lines. Rydberg-free ratios are mass-independent to 3e-9 from H to D. The absolute intervals scale with the reduced mass to better than 1e-8, for D and for T.
- The three-isotope relation is the cleanest result. R_iso = (1/E_H - 1/E_D)/(1/E_D - 1/E_T) is formed from the line positions alone, with no constants. It comes out as 3.0067 ± 0.00015. That is 44 sigma away from the integer 1:2:3 value of 3, and it matches the nuclear-mass value 3.006652. The atomic lines resolve the fact that d and t are not 2p and 3p. The difference is nuclear binding together with the neutron-proton mass difference.
- What QOU supplies here is the integer-square ladder. The isotope dependence is the textbook reduced mass, and the residual radiative layer is textbook QED (see `2026-12-13-fine-structure-lamb-findings.md`). This probe does not derive the masses. The 3.006652 is CODATA, used for comparison only. A model-side derivation of R_iso would need m_d/m_p and m_t/m_p from the binding programme, which is open.

## Errata and implementation notes
- I6 was implemented as a ratio of the z-class interval to the y-class interval. That keeps both the Rydberg constant and the unknown T offsets out. The preregistration did not say how it would be implemented.
- The first run printed a wrong sigma_R, from an error-propagation slip. It was fixed before this file was written: sigma_R = R (1/E_T) u_T / |1/E_D - 1/E_T|, dominated by the T interval uncertainty of 7.1e-5 cm^-1. The pass/fail thresholds do not use sigma_R.
- The mass ratios are CODATA values quoted from memory (m_d/m_e and m_t/m_e from 2018). Their uncertainties are below 1e-10 and do not affect any verdict.
