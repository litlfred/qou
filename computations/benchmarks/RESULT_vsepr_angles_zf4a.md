# Result: AXnEm bond angles vs CCCBDB (bean qou-zf4a)

Run 2026-12-19 after the preregistration commit 5789165b6. Script `computations/benchmarks/vsepr_angles_zf4a.py`,
witness `computations/benchmarks/vsepr-angles-zf4a.witness.json`. Status Conditional/Selected as Table 3.3b.

| Molecule | Row | Hyb (deg) | PureP (deg) | CCCBDB | Hyb residual | PureP residual |
|---|---|---|---|---|---|---|
| CH4 | 2 | 109.4712 | | 109.471 | +0.0002 pass | |
| SiH4 | 3 | 109.4712 | 92.177 | 109.47122 | +0.0000 pass | -17.29 fail |
| GeH4 | 4 | 109.4712 | 90.968 | none | unscored | unscored |
| NH3 | 2 | 106.8802 | | 106.67 | +0.21 pass | |
| PH3 | 3 | 106.8802 | 92.177 | 93.3 | +13.58 fail | -1.12 pass |
| AsH3 | 4 | 106.8802 | 90.968 | 92.083 | +14.80 fail | -1.12 pass |
| NF3 | 2 | 106.8802 | | 102.37 | +4.51 fail | |
| PF3 | 3 | 106.8802 | 92.177 | 97.7 | +9.18 fail | -5.52 fail |
| NCl3 | 2 | 106.8802 | | 107.78 | -0.90 pass | |
| PCl3 | 3 | 106.8802 | 92.177 | 100.1 | +6.78 fail | -7.92 fail |
| H2O | 2 | 104.7195 | | 104.4776 | +0.24 pass | |
| H2S | 3 | 104.7195 | 92.177 | 92.11 | +12.61 fail | +0.07 pass |
| H2Se | 4 | 104.7195 | 90.968 | 90.9 | +13.82 fail | +0.07 pass |
| OF2 | 2 | 104.7195 | | 103.1 | +1.62 pass | |
| Cl2O | 2 | 104.7195 | | 110.88 | -6.16 fail | |
| SCl2 | 3 | 104.7195 | 92.177 | 102.71 | +2.01 fail | -10.53 fail |

Passes (bar 2 deg): AX4E0 Hyb 2/2, PureP 0/1; AX3E1 Hyb 2/7, PureP 2/4; AX2E2 Hyb 2/6, PureP 2/3.

Target: NIST CCCBDB (SRD 101, Release 22), experimental geometries, X-A-X angle, accessed 2026-12-19. Comparison only.

## Reading

- Hydrides split cleanly by row and class: row-2 hydrides fit the Hyb reading; row-3 and row-4 AX3E1 and AX2E2
  hydrides fit PureP to about 1 deg; SiH4 fits Hyb, not PureP. So the switch to pure p happens for lone-pair molecules
  only, and the model's rule (row >= 3 means pure p) is wrong for AX4. That switch stays Selected.
- Halides miss in both readings, as preregistered: the model does not see the ligand. The signs are mixed (NF3 below,
  Cl2O and NCl3 above the hydride), so no single correction fixes them.
- The production witness lists theta(H2S) = 90 deg (pure p without residual mixing); PureP here uses
  predict_angle's 90 + f_s (theta_sp3 - 90) = 92.18 deg, as the preregistration fixed.

## Deviations from the preregistration

None. GeH4 is unscored because CCCBDB lists no angle.
