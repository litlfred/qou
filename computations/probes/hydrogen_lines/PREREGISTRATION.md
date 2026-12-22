# Preregistration: hydrogen Lyman and Balmer lines from the Rydberg Form C row

Written before the probe was first run (2026-12-12). Status: diagnostic, scope (a), nothing wired.

## Question
Do the hydrogen line wavelengths computed from the model Rydberg energy
(ACCURACY.md Table 3.3a, Form C, 13.605693124 eV) agree with the measured
lines to the accuracy the Rydberg row already carries?

## Method (fixed in advance)
- Line energy: E(n1,n2) = Ry * mu_ratio * (1/n1^2 - 1/n2^2), wavelength = hc/E.
- Ry is the model Form C value. mu_ratio = 1/(1 + m_e/m_p) uses the calibration ratio m_p/m_e only.
- Arm A: infinite nuclear mass (mu_ratio = 1). Arm B: reduced mass.
- Lines: Lyman n2 = 2..6, Balmer n2 = 3..7.
- Experimental values are used only as the comparison column, never as inputs.
- No fine structure, Lamb shift or hyperfine: out of scope, reported as the known residual.

## Predictions (stated before running)
1. Arm A relative error equals the Rydberg row error, about +4e-9, for every line.
2. Arm B relative error equals the same +4e-9 plus any error in the vacuum-versus-air convention; vacuum wavelengths are compared.
3. The Balmer H-alpha vacuum wavelength lies within 1e-6 relative of 656.4696 nm (fine-structure centroid scale).
Falsified if any line differs from the +4e-9 pattern by more than 1e-8 in arm B.

## Status
Conditional only, on the same conjecture as the Rydberg Form C row. No Lean class
is added, so nothing here may be wired to a scorecard row.

## Result (first run, same day; the predictions above were not edited)
- Prediction 1 as written (+4e-9) does not apply to the probe's input: the probe carries the Rydberg row to the 9 digits printed in the table, which gives +7.4e-11. The row's own +4.3e-9 needs the unrounded model value. Not a finding about the model.
- Prediction 3 held: H-alpha (reduced mass) is within 9e-9 of 656.4696 nm.
- The falsifier (any line off the Rydberg pattern by more than 1e-8 in arm B) FIRED: Lyman-alpha, -beta, -gamma are high by 1.1e-5 to 1.2e-5, H-beta by 3.5e-6, H-gamma by 8.8e-6.
- Reading (scope a, unverified): these are the size of fine-structure and Lamb centroid offsets, which this probe excludes by design. The comparison wavelengths were typed from memory to 7 digits and have NOT been checked against a source (NIST ASD). Until they are, the 1e-5 residuals are not evidence for or against the model.

## Next
1. Check the comparison column against NIST ASD or CODATA and replace it with sourced values with uncertainties.
2. Re-run with the unrounded Form C Rydberg value from the witness.
3. Add the Dirac fine-structure term as a separate arm, labelled out-of-model.

## Addendum 2026-12-12 (v2, written before the v2 script was run; thread owner change)
Scope: diagnostic, scope (a), Conditional on the Form C Rydberg row only, nothing wired (no compiled Lean class exists).
- Inputs: unrounded Form C alpha and R_inf from computations/master-atlas-80dps.witness.json (no 9-digit rounding), m_p/m_e calibration ratio, exact SI hc/e. m_e c^2 is taken as 2 Ry/alpha^2 so no extra constant enters.
- Arm B: Bohr levels with reduced mass (v1). Arm D (OUT-OF-MODEL, standard Dirac theory, not derived by QOU: angular momentum is not re-derived for the electron braid): Dirac levels with m_r in place of m_e, line = degeneracy-weighted centroid (weights 2j+1) of lower and upper levels. Arm L (OUT-OF-MODEL QED stand-in): residual S-level shift scaling as 1/n^3 with one scale fixed from the single sourced 1S-2S frequency; reported only as an order-of-magnitude closure, never as a prediction.
- Measured values: only values with a citation I can open are used. 1S-2S = 2 466 061 413 187.035(10) kHz (CODATA 2022 input-data table, library/revmodphys97025002pdf sec-033). Balmer: NIST ASD values are sourced in PR 13582 (not re-verified here; physics.nist.gov is blocked in this session). Lyman measured wavelengths: NOT sourced; the v1 typed values are withdrawn.
- Predictions: (1) arm D moves every Lyman/Balmer line by 1e-6 to 1e-5 relative in the shortening direction; (2) the 1S-2S arm D residual vs experiment is a few 1e-6 (Lamb-scale), 10^3 times the Rydberg row error, so it does not test Form C; (3) after arm L the Balmer residuals of PR 13582 (about 9e-6) fall below 1e-6.
- Falsified if arm D leaves the Balmer residual of 13582 unchanged within 20 %.

## Result v2 (run 2026-12-12, hydrogen_lines_v2.py, witness hydrogen-lines-v2.witness.json; predictions above not edited)
- 1S-2S: Dirac arm D (reduced mass, Form C alpha) gives 2 466 068 518 715 050 Hz against 2 466 061 413 187 035 Hz measured: arm D is high by 7.106e9 Hz (2.88e-6 relative). That is Lamb-shift scale and is 10^3-10^4 times the Rydberg row error (7e-11), so hydrogen lines do not test Form C; they test the 1/n^2 ladder, the reduced mass and the Dirac structure.
- Prediction 1 held: arm D shortens every line by 0.7e-5 to 1.4e-5 (Lyman-alpha -1.44e-5, Hα -1.36e-5, Paschen-alpha -8.1e-6).
- Prediction 2 held (2.9e-6, Lamb scale).
- Prediction 3 FAILED, and the falsifier did not fire: against the NIST Ritz Balmer values quoted in PR 13582, arm D changes the residual from +9.8e-6 (Hα) to -3.9e-6, and +8.8e-6 (Hδ) to -2.3e-6. It overshoots, so the Balmer residual is not closed. Arm L (a 1/n^3 S-shift scale fixed from 1S-2S) changes it by only 0.3e-6 more, to -3.4e-6 (Hα). Scope (a): the degeneracy-weighted multiplet centroid used here is not the intensity-weighted centroid of the unresolved NIST line, and the Lamb scaling is a stand-in, so neither arm is a derivation. The overshoot trend (Hα -3.9e-6 down to Hδ -2.3e-6) is not explained and is left open.
- Lyman measured values remain unsourced (physics.nist.gov blocked here); the model Lyman-alpha vacuum wavelength with arm L is 121.567080 nm, with arm D 121.566692 nm.
- Nothing is wired. A scorecard row would need a compiled Lean class for the Bohr/Dirac level ladder from the electron braid, which does not exist.

## Lean class (added 2026-12-12 after the v2 numbers, statement fixed independent of them)
`folio/quantum-observable-universe/lean/QOU/Observations/HydrogenBohrLadderConditional.lean`: `HydrogenBohrLadderClass` (hypothesis: binding energy of level n is -(Ry·rm)/n², no instance), with derived `line_eq`, `lyman_alpha`, `balmer_alpha` and `lyman_over_balmer` (27/5, independent of Ry and rm). `lean`-direct exit 0, no `sorry`, axioms propext/Classical.choice/Quot.sound only. It covers the Bohr ladder only; fine structure is not in the class, so only a Bohr-level Conditional row could follow, not a Dirac-level one.

## Addendum 3 (2026-12-12, before the v3 run): sourced measured values
Source: NIST ASD v5.12, H I, output PDF uploaded by the owner (Kramida, Ralchenko, Reader and NIST ASD Team 2024, doi:10.18434/T4W30F), retrieved 2026-12-12. Convention in that file: wavelengths are VACUUM below 200 nm, AIR between 200 and 2000 nm, vacuum above 2000 nm. So the Lyman lines are vacuum as given, and the Balmer and Paschen air values are NOT compared directly: the comparison uses the vacuum wavelength 1e7/(E_upper - E_lower) from the file's own unresolved-level centres (n=2 82259.158, n=3 97492.304, n=4 102823.904, n=5 105291.657, n=6 106632.1681 cm^-1, n=1 0), which reproduces the Ritz vacuum values quoted in PR 13582. Uncertainty: the file's Ritz wavelength uncertainty, taken as the same relative uncertainty on the vacuum wavelength. Lyman: the unresolved Ritz vacuum values 121.56701(15), 102.57220(3), 97.253650(11) nm.
Predictions: (1) arm B (Bohr + reduced mass) is high by 8e-6 to 1.2e-5 on all lines, outside the file's uncertainty; (2) arm D lands within 3e-6 of every sourced line, so the residual is at the level of the unresolved-centre convention and QED; (3) the measured Lyman-alpha to H-alpha energy ratio differs from 27/5 by order 1e-5 (fine structure), and arm D reproduces it within the quoted uncertainty. Falsified if arm D leaves any line more than 5e-6 off.
Handling: the PDF is kept outside the public repo (project files); only the numbers above, with citation, enter qou.

## Result v3 (run 2026-12-12, hydrogen_lines_v3.py, witness hydrogen-lines-v3.witness.json; addendum 3 not edited)
Relative residual (model/measured - 1) against the sourced vacuum wavelengths, with the file's relative uncertainty:
| line | unc | arm B | arm D | arm L |
|---|---|---|---|---|
| Lyα | 1.2e-6 | +1.18e-5 | -2.6e-6 | +5.7e-7 |
| Lyβ | 2.9e-7 | +1.15e-5 | -2.8e-6 | -5.7e-8 |
| Lyγ | 1.1e-7 | +1.14e-5 | -2.6e-6 | +2.7e-8 |
| Hα | 1.1e-6 | +9.7e-6 | -3.9e-6 | -3.4e-6 |
| Hβ | 6.2e-7 | +9.7e-6 | -2.5e-6 | -2.1e-6 |
| Hγ | 6.9e-7 | +9.0e-6 | -2.5e-6 | -2.1e-6 |
| Hδ | 5.9e-7 | +8.8e-6 | -2.3e-6 | -1.9e-6 |
- Prediction 1 held (arm B high by 0.9e-5 to 1.2e-5, well outside the uncertainties).
- Prediction 2 held at its falsifier (every arm D line within 5e-6; largest 3.9e-6 at Hα) but not at the stated 3e-6 for Hα. Arm D is still 2 to 25 times outside the quoted uncertainties, so it does not reproduce the sourced centres.
- Prediction 3: the measured Lyα/Hα energy ratio is 5.40001113, which is 2.06e-6 above 27/5 (smaller than the 1e-5 predicted); arm D gives 5.40000426 (+7.9e-7), 1.3e-6 below measured, within the combined uncertainty (about 1.6e-6).
- Arm L (one S-shift scale fixed from 1S-2S, out-of-model) closes the three Lyman lines to 6e-7 or better but leaves the Balmer lines at -1.9e-6 to -3.4e-6. The centre-of-gravity convention of the unresolved Balmer lines (Boltzmann-weighted in NIST, degeneracy-weighted here) is a candidate cause and was not tested.
- 1S-2S: arm D is 7.1e9 Hz (2.88e-6) above CODATA, Lamb scale, 10^4 times the Rydberg row error.

## Centre-convention test (2026-12-12; requested by the owner after Result v3)
Prediction written before running hydrogen_centre_convention.py: the Boltzmann (optically thin, g_k A_ki weighted) centre differs from the degeneracy-weighted centre by less than 1e-6 of the wavenumber, so the weighting convention does NOT explain the Balmer overshoot; falsified if the two differ by more than 2e-6.
Result (assignments from level energies and Aki; the PDF text carries no J column; Hβ omits 2p3/2->4s whose Aki is not printed and has no 4f in its n=4 centroid):
- Hα: degeneracy centre 15233.197753 cm^-1, line-weighted 15233.201796 (photon and energy weights agree to 1e-9). They differ by 2.7e-7. Prediction held: the weighting convention is not the cause.
- But BOTH resolved-level centres lie above the NIST unresolved n=2 to n=3 level difference (15233.146) by 3.4e-6 to 3.7e-6 in wavenumber (Hβ: +1.6e-6 and +1.7e-6). The unresolved level centres are derived from solar-corona observations and are not the true centres of the resolved fine-structure manifold.
- Re-scored against the resolved centres (vacuum): Hα arm D -5.0e-7 (degeneracy) or -2.4e-7 (line-weighted), arm L -1.8e-8 or +2.5e-7; Hβ arm D -9.3e-7 or -7.8e-7, arm L -5.3e-7 or -3.8e-7. Against the unresolved centres the same arm D numbers were -3.9e-6 and -2.5e-6.
- So the Balmer overshoot is mostly the reference, not the model. Scope (a): within a few 1e-7 the arm D agreement with the resolved levels includes the Lamb shift of the S levels that the measured levels carry and arm D lacks, so the agreement is not independent evidence of the Dirac arm alone. Lyman (resolved 1s levels are not in the unresolved-n convention problem as clearly) was not re-tested.

## Addendum 4 (2026-12-12, before the deuterium run): H-D isotope shift as a reduced-mass test
Source: NIST ASD v5.12 D (all spectra), owner upload, same DOI. Inputs: the reduced-mass factor needs m_d/m_e = 3670.482 967 655(63) (CODATA 2022, library sec-067), a second nuclear-mass calibration like m_p/m_e, NOT derived by qou; so this is "no new physics input" but one more mass ratio. Method: compare the ratio of resolved fine-structure centroid wavenumbers (degeneracy weighted, n=1 at 0) sigma_D/sigma_H for Lyα (n=2), Lyβ (n=3) and Hα (n=2 to 3) with the model ratio rm_D/rm_H = (1+m_e/m_p)/(1+m_e/m_d) = Bohr arm, and with the Dirac arm (centroids with D reduced mass). Resolved levels are used for both isotopes because the H file's unresolved n-centres are corona-derived while the D file's are degeneracy-weighted (not the same convention).
Predictions: (1) Bohr arm matches the measured ratio to within 5e-7 (isotope shift is a leading-order reduced-mass effect; fine structure and Lamb enter at relative alpha^2 times the 2.7e-4 mass-ratio change, below 1e-8); (2) the measured Hα ratio and the Lyα ratio agree with each other to 5e-7. Falsified if Bohr misses by more than 2e-6.

## Result v4: H-D isotope shift (2026-12-12, hydrogen_deuterium_shift.py; addendum 4 not edited)
Resolved-centroid wavenumber ratio sigma_D/sigma_H against the reduced-mass factor rm_D/rm_H = 1.00027209918 (m_p/m_e and CODATA 2022 m_d/m_e):
| line | measured | model - measured (rel) |
|---|---|---|
| Lyα | 1.00027209111 | +8.1e-9 |
| Lyβ | 1.00027209192 | +7.3e-9 |
| Hα | 1.00027209632 | +2.9e-9 |
Prediction 1 held (Bohr arm within 5e-7: the actual miss is below 1e-8) and prediction 2 held (the three lines agree to 5e-9). The residuals are comparable to the NIST level uncertainties (3 to 23 in the last decimal place, i.e. 1e-8 to 3e-8 in relative terms for Lyα) and carry no fine-structure or Lamb contribution at this order, so the test shows the reduced-mass factor is right to better than 1e-8 for a deuteron/proton mass-ratio change of 2.7e-4. Scope: this tests the standard reduced-mass factor given m_p/m_e and m_d/m_e; QOU supplies neither ratio, and the ladder it conditions on is the Conditional Bohr class. It is not a test of the Rydberg Form C row.

## Addendum 5 (2026-12-12, before the run): hydrogen-like Cl XVII fine structure, a Z^4 test of the Dirac arm
Source: the owner's H + Cl ASD output (925 lines; H I plus Cl I to Cl XVII), NIST ASD v5.12. The file labelled "CO" is cobalt (Co), not carbon and oxygen, so no C or O test is possible from it; the files labelled N and N2 are N I to N VII and N III. Only atomic hydrogen-like ions are testable by the hydrogenic model: the one such line here is Cl XVII 335.2139(9) nm (air), Aki 1.666e6, level 23 863 168.7 cm^-1, which is the n=2 2s1/2-2p3/2 interval (upper level truncated in the PDF text; wavenumber from the line: sigma = 1/lambda_vac). Model: arm D Dirac levels at Z=17 with the Form C alpha, reduced mass for the 35Cl nucleus (A u - Z m_e, u/m_e = 1822.888486). Z-scaling uses the same formula as Z=1 with Zalpha; no new parameter.
Prediction: arm D reproduces sigma(2s1/2 - 2p3/2) within 5e-3 relative (the S-level Lamb shift at Z=17 is expected at that order); falsified if it misses by more than 2e-2. The isotope (35 or 37) is not stated in the file; the recoil difference between them is about 1e-6 and is not tested.

## Result v5: Cl XVII (2026-12-12; addendum 5 not edited; computed inline from the arm D formula at Z = 17, no new script)
Arm D at Z = 17 (35Cl recoil) gives 2p3/2 - 2s1/2 = 30 800.2 cm^-1 (324.673 nm vacuum). Measured line 335.2139 nm air = about 335.307 nm vacuum (air-to-vacuum with n-1 = 2.79e-4, accurate far better than 1e-6 here), 29 823 cm^-1. Model/measured - 1 = -3.17e-2 in wavelength (the model interval is 3.3 % too large).
Prediction (within 5e-3) FAILED and the falsifier (2e-2) FIRED. Reading, scope (a): the 977 cm^-1 shortfall has the sign and rough size of the 2s Lamb shift at Z = 17 (the hydrogen 2s Lamb shift 0.0353 cm^-1 times Z^4 = 83 521 is 2 950 cm^-1, reduced by the logarithm factor to the order of 1 000 cm^-1), but that estimate is a scaling argument I did not compute from QED, so it is not a verified attribution. What the test does show: the Z^4 fine-structure scale of the Dirac arm is right to about 3 %, with no parameter. My 5e-3 expectation under-estimated the high-Z Lamb shift by a factor of about six; that is a miss of the preregistration, not a finding about the model. Nothing is wired.

## Addendum 6 (C VI, written after seeing the line list, run after: low-stakes range test)
Bohr level ladder with Z=6 and 12C nuclear reduced mass (nuclear mass 12u-6m_e, u/m_e=1822.888486209 CODATA 2018, pinned) on Form C Ry. Result: n=4-5 vac 112.50725 nm (listed Ritz 112.4123-112.5257 nm); n=5-6 vac 207.1156 nm (air about 207.058; listed 206.885-207.090 air). Both inside the fine-structure spread; reduced-mass shift 4.6e-5 relative at Z=6 (11.8x smaller than H). Not a centroid test, not precision. Z^2 scaling holds at the fine-structure spread level (about 1e-3); theory levels only.

## Addendum 7 (C VI Lyman-alpha, written after seeing the 2p levels; run after; no prior prediction was stated, so this is a diagnostic, not a test)
Level list: 2p1/2 2 963 878.2865, 2p3/2 2 964 353.25787 cm^-1 (theory). Degeneracy centroid 2 964 194.934.
- Bohr, Z=6, 12C reduced mass: 2 962 772.043; model/theory-1 = -4.80e-4.
- Dirac 2p splitting Ry*rm*alpha^2*Z^4/16 = 473.315 vs 474.971 listed: -3.5e-3 (remainder is Lamb/QED and higher order, scaling estimate only).
- Dirac 1s-2p centroid: 2 964 390.80, higher than theory by 195.87 cm^-1 (6.6e-5). Sign and size are what the Z^4-scaled 1s Lamb shift predicts (hydrogen 1S-2S gave +0.24 cm^-1; 196/0.24 = 826 against Z^4 = 1296, reduced by the slowly falling log). Scaling estimate only, not a QED calculation.
Out-of-model arm (Dirac, Lamb) as before. No scorecard row.

## Addendum 8 (O VIII, range test, run after seeing the line list)
Bohr, Z=8, 16O reduced mass (16u minus 8 electrons, mass defect ignored): n=2-6 and n=2-5 vacuum wavelengths compared with the listed O VIII fine-structure spread (6.40005-6.40643 nm and 6.77219-6.77894 nm). Levels are NIST theory. No Lyman-alpha, so no 1s Lamb test at Z=8.
Result: Bohr gives 6.40757 nm (2-6) and 6.78049 nm (2-5). Both lie OUTSIDE the listed spread, by 1.8e-4 and 2.3e-4 relative above its upper edge (about 6e-4 and 8e-4 above the spread midpoint). The sign and size (about alpha^2 Z^2 scale at Z=8, 1e-3 order) are what unmodelled fine-structure and Lamb shifts give, but the Dirac arm was not run on this file, so that attribution is a scale guess only.

## Addendum 9 (C VI Lyman series n=2-6, written after seeing the levels, run after; diagnostic)
Degeneracy centroids of np1/2, np3/2 levels (theory) vs the model, Z=6, 12C reduced mass.
Bohr minus theory: -1422.9, -1582.1, -1642.3, -1667.7, -1680.0 cm^-1 (n=2..6; -4.8e-4 to -4.4e-4).
Dirac (reduced mass) minus theory: +195.87, +195.98, +196.02, +196.04, +196.04 cm^-1 (5-7e-5).
The Dirac residual is constant in n to 0.2 cm^-1. A Lamb shift that sits on the 1s level alone would act exactly this way (upper levels' shifts are far smaller), so the whole Dirac residual is consistent with the 1s QED shift. This is an attribution by n-independence, not a QED calculation, and the NIST levels are theory.

## Addendum 10 (O VIII Lyman series, Z=8, 16O reduced mass; diagnostic written after seeing levels, repeats Addendum 9)
Dirac minus theory (cm^-1): +545.68, +546.08, +546.21, +546.26, +546.28 for n=2..6 (1.0e-4 to 8.0e-5). Constant in n to 0.6 cm^-1, as at Z=6. Bohr minus theory: -4574 to -5388 cm^-1 (-8.7e-4 to -7.9e-4).
Scaling of the constant: O VIII/C VI = 2.786 against pure Z^4 = 3.160. A leading-order 1s Lamb form Z^4*(4/3 ln((Z alpha)^-2) - 4/3 ln k0 + 10/9) with ln k0(1s)=2.984 predicts 2.72; the observed ratio is 2.5% above that. Scaling estimate only; higher-order terms and the 16O/12C nuclear mass difference are not included.

## Addendum 11 (scoring the Lamb thread's QED predictions, PR 13809 doc section 10; literature constants, not QOU; written after both numbers were known)
1s shift, cm^-1, orders (Z alpha)^4 / ^5 / ^6 against the Dirac residual here:
- C VI: 183.24 / 198.06 / 195.62 vs 195.87-196.04; sixth order is 0.13-0.21 % low (-0.25 to -0.42 cm^-1).
- O VIII: 493.83 / 556.27 / 543.99 vs 545.68-546.28; sixth order is 0.31-0.42 % low (-1.7 to -2.3 cm^-1). O/C ratio 2.781 predicted vs 2.786.
- Cl XVII 2s (order 5 only): 1092.3 vs 977, +11.8 % (Z alpha = 0.124, series poor, sixth order omitted).
The residuals are therefore the standard 1s radiative shift to a few tenths of a percent at Z=6, 8. The remainder is the size of the NIST theory's own higher-order terms and the nuclear-size and recoil terms not included in either side. Out-of-model; no scorecard row.
