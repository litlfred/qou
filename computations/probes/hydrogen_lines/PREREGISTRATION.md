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
