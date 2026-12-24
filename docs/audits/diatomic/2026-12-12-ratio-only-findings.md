# Ratio-only version of the step rule: findings (issue 13844)

Prereg 2026-12-12-ratio-only-preregistration.md (committed before scoring). Probe computations/probes/diatomic_ratio_only_probe.py, output 2026-12-12-ratio-only-output.json. Scope (a), Conditional.

| test | result (15% cut) | worst |
|---|---|---|
| R1 r_e / r_e(H2), 12 molecules | 10/12 | F2 -16.8, Cl2 -16.7 |
| R2 series ratios, 7 | 5/7 | I2/Cl2 +25.3, Br2/Cl2 +15.2 |
| R3 B_e / B_e(H2), 11 (NO has no B_e) | 8/11 | F2 +44.5, Cl2 +44.3, HCl +17.8 |
| R4 omega_e ratios | not testable: the rule has no kappa | |

Preregistration check: R1 held (10/12, F2 and Cl2 fail). R3 held (8, borderline). R2 was WRONG: I predicted 7/7 on the idea that errors cancel; the halogen-series ratios against Cl2 do not cancel (Cl2 is the most underpredicted, so ratios to it are inflated).

## Reading
- The unit (|Q|, alpha, the Hartree length, so Reading R-C) cancels exactly in every ratio. Ratio rows therefore need only ForwardHitResponse; R-C can be dropped for them. This is a claim about the formula, which is exact, not about the data.
- Ratios are no more discriminating than absolute lengths; H2 sets the same +6.6% bias. The ratio form does not rescue the halogens (F2, Cl2 stay at about -17%).
- B_e ratios double the length error and add masses (data inputs), and the halogen B_e ratios fail by 44%.
- Quantities that need an absolute length: B_e in cm^-1, any wavelength in nm or energy in eV for rotational/vibrational lines, r_e in angstrom. Expressed in E_h or a0 they still need alpha through |Q|/alpha (r_e/a0 = (|Q|/alpha) C(p)), so the unit class is not droppable for absolute rows; it is droppable for ratios, and for omega_e only after a kappa rule exists (none).


## Units erratum (2026-12-12, PR 13879)
The unit written "lambda_C" here, with r_e/lambda_C = rho alpha = 0.0102, is l_E = hbar c/E_h = lambda_C/alpha^2 (r_e/lambda_C = rho/alpha = 192). Numbers and rankings are unchanged; see `UNITS.md`.
