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
