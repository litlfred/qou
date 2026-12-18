# H2 sub-Planck circuit reading: findings (2026-12-12, issue 13793)

Preregistration committed and pushed first (`2026-12-12-circuit-reading-preregistration.md`). Probe `fsh-guts/retired-probes/diatomic/computations/probes/h2_circuit_reading_probe.py (retired 2026-12-12, branch cat/cat-harness/fsh-guts)`. C1 and C2 both held. Targets: rho 1.40112, kappa 0.369194 (NIST WebBook, owner page).

| Variant | rho | error | kappa | error | free choices |
|---|---|---|---|---|---|
| V0 Bohr ring (Coulomb capacitor network) | 1.1007 | -21.4 % | 0.8747 | +136.9 % | 0 beyond alpha, hbar (the model form itself is a choice) |
| V1 energies / [2]_q^2, geometry fixed | 1.1007 | -21.4 % | 0.2163 | -41.4 % | 1 (F4: where E_mol enters) |
| V2 coupling e^2 / [2]_q^2, lengths scale | 4.451 | +217.7 % | 0.0132 | -96.4 % | 1 (F4) |

## Reading
- A genuine capacitor/inductor reading needs a gap length (F1) and plate area (F2); the facet audit already showed the fold fixes neither, and F3 (hbar versus hbar_q) and F4 are further open. Four free choices, so no derived rho or kappa. The dimensional mapping also shows a true LC circuit gives omega = c/l with no mass ratio, so the nuclear mass has to be the inertia (k <-> 1/C, mu <-> L).
- The only closed variants are rescalings of the classical ring. None beats the baseline on both targets: V1 improves kappa (from +137 % to -41 %) but leaves rho unchanged, and V2 is far worse. No variant is selected; the improvement of V1 on one number is not evidence, since F4 was chosen after seeing nothing but could equally have been placed elsewhere.
- Two unit facts stand: lengths scale from a0 = lambda_C/alpha, energies from E_h or E_mol, and any E_mol use shifts rho and kappa by powers of [2]_q^2 = 4.04, which a closed-form candidate would have to account for.

## Next
HD, D2, N2, CO and HCl pages are pending upload; the isotope test runs when they arrive (kinematics only for HD and D2).
