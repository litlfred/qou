# Preregistration: Morse range on the Bohr scale, by mean period (scope a)

Bean qou-zf3f (anharmonics). Follows 2026-12-12-morse-width-findings.md (PR 13851: no constant a r_e works, errors run from H2 +78% to I2 -78%) and 2026-12-12-morse-period-findings.md (a period factor on a = kappa/r_e does not fix it). Written and committed BEFORE the probe computes any score. Nothing wired; Conditional at most.

## What changes from the earlier tests
The earlier rules tied the width to the bond length, a = kappa/r_e. Here the range 1/a is an atomic length that does not use r_e at all. The three CAL fundamental lengths give one atomic-scale candidate only: a0 = lambda_C/alpha (reduced Compton wavelength over alpha), so the unit range is a0 and the width is a = g(pbar)/a0 = g(pbar) alpha/lambda_C. Inputs: reduced mass (isotopic atomic masses) and the mean period pbar = (pA+pB)/2 (H 1; C N O F 2; Cl 3; Br 4; I 5). r_e is not an input. Prediction: w_e x_e = hbar^2 a^2/(2 mu h c) (Morse 1929).

## Literature first
Morse 1929 (the ladder and w_e x_e = hbar^2 a^2/(2 mu h c)); Dunham 1932; Birge-Sponer 1929. Physical prior: the Morse exponent is often read as the decay of the valence-orbital tail, which for a hydrogenic orbital of shell n and unit screened charge is r/(n a0). Corpus: the length rule r_e = a0 (|Q|/alpha)(1 + (pbar-1)/r), r^2 = q+1+1/q (qspiral-step and held-out findings).

## Candidates g(pbar) (frozen, four only, no free constant)
- M0: g = 1 (a = 1/a0, period-free; the bare CAL candidate).
- M1: g = 1/(1 + (pbar-1)/r) (the range grows by the same shell step as the corpus length rule).
- M2: g = 1 + (pbar-1)/r (inverse reading: the width grows with the shell step).
- M3: g = 1/pbar (hydrogenic tail of shell n = pbar, unit charge).
Mean: arithmetic only (the earlier test showed the q-mean moves only HCl, by 2 points).
No fitted control this time; the earlier fit already showed a single constant on a r_e fails.

## Targets and pass line
The same 12 molecules with w_e x_e on the committed NIST sheets: H2, HD, D2, HCl, N2, O2, F2, Cl2, Br2, I2, CO, NO. Pass |error| <= 15%; also report 30%. Also report the implied g_obs = a_obs a0 per molecule (a_obs from the measured w_e x_e), so the shape of what any period rule would need is visible.

## Contamination (stated before running)
I recall textbook Morse exponents (a about 1.9 per Angstrom for H2, 2.0 for Cl2, 1.9 for I2, 2.3 to 2.7 for CO, N2, O2), so a a0 is about 1 for H2 and the heavy halogens and about 1.2 to 1.4 for the multiply bonded period-2 molecules. The candidates were written knowing this, so M0 is not a blind prediction.

## Predictions
P1: M0 passes 6 to 8 of 12 at 15% (H2, HD, D2, HCl, Cl2, Br2, I2), and fails N2, O2, CO, NO by 30 to 50% (too low). F2 uncertain.
P2: M1 fails every molecule with pbar >= 3 by more than 60% (too low).
P3: M2 fails every molecule with pbar >= 3 by more than 100% (too high).
P4: M3 passes only the pbar = 1 molecules.
P5: g_obs is not monotone in pbar (period 2 sits above periods 1, 3, 4, 5), so no rule in pbar alone passes all 12; the second variable is bond order (earlier finding).
Any pass is an in-sample reading, not a derivation.
