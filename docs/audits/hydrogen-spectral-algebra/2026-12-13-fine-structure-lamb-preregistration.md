# Preregistration: fine structure and Lamb shift as the residue of the integer-square relation

Date 2026-12-13, owner ask "work derivation - fine structure and Lamb shift". Written and committed BEFORE the probe runs. Scope (a). Empirical values (alpha, m_p/m_e, NIST levels) enter the probe only.

## Literature and corpus first
- Corpus: no fine-structure or Lamb-shift derivation found (grep `fine.structure|lamb shift|sommerfeld|bethe log` over docs/audits and folio). Corpus pieces used: integer square n^2 from the full-twist content (`prop:rydberg-content-ladder`); the Dirac operator spectrum on S^2/S^3 in the Podles and DLSSV audits (`2026-12-07-spinor-module-categorical-dirac`, `2026-12-05-n12-dirac-sector-grading`: DLSSV on SU_q(2) is isospectral to the classical round-sphere Dirac, eigenvalues linear in j; the Podles-sphere Dirac of Dabrowski-Sitarz math/0209048 has q-number eigenvalues [j+1/2]_q); alpha_em^-1 Form B = 137.035999127 (Conditional, per-observable dashboard).
- Textbook, cited from memory, not checked against text in `library/`: Dirac-Coulomb levels E = m_r (f - 1) - m_r^2 (f-1)^2/(2(m_e+M)), f = [1 + (alpha/(n_r + gamma))^2]^(-1/2), gamma = sqrt(kappa^2 - alpha^2), kappa = -/+(j+1/2) (Barker-Glover recoil); leading Lamb shift DeltaE = (alpha/pi)(Z alpha)^4/n^3 (m_r/m_e)^3 m_e [A41 ln(Z alpha)^-2 + A40 + A50 Z alpha], A41 = 4/3 d_l0, A40 = -(4/3) ln k0(n,l) + 10/9 d_l0 - (1-d_l0)/(2 kappa (2l+1)) - 4/15 d_l0 (vacuum polarisation), A50 = 4 pi (139/128 - ln2/2) d_l0 + 5 pi/48 d_l0 (Eides-Grotch-Shelyuto review; Mohr-Taylor CODATA papers). Bethe logarithms ln k0 recalled from Drake-Swainson (1990); for n >= 9 approximate values are used and their effect is reported.
- The angular label kappa is exactly the eigenvalue of the angular (spin-orbit) Dirac operator on S^2. So the corpus question is which angular Dirac operator: undeformed (DLSSV-type, kappa) or Podles-type ([kappa]_q).

## Data and labels (fixed now)
NIST ASD H I Lyman upper levels (relation A data). Ratios R(n,l,j) = [E(nlj) - E(1S_1/2)] / [E(2P_1/2) - E(1S_1/2)], so no Rydberg constant is used. Tested levels: n = 2..12, excluding the n-only centroid values 82259.158 and 97492.304; n >= 13 single values are excluded (unlabelled). Labels: n = 2 ascending (2P1/2, 2S1/2, 2P3/2); n = 3 ascending (3P1/2, 3S1/2, 3P3/2, 3D3/2, 3D5/2); n >= 4 ascending, 3 values -> (P1/2, S1/2, P3/2), 4 values -> (P1/2, S1/2, P3/2, D5/2). Caveat stated in advance: Kramida (2010) notes some NIST H level values are derived from theory, so agreement at the 1e-9 level is partly theory against theory.

## Predictions
- F1 (Dirac + recoil, alpha = corpus Form B): max |residual| over tested levels < 1e-6 (down from 4.4e-6 for the bare integer ladder), and the 2S1/2 - 2P1/2 pair is predicted exactly degenerate, so its measured split (Lamb) is the leading residual.
- F2 (add leading Lamb shift): max |residual| < 3e-9, an improvement over F1 by a factor > 30.
- F3 (alpha choice): replacing corpus alpha by CODATA 2022 alpha changes no residual by more than 1e-12 (the data cannot separate them).
- F4 (Podles angular Dirac): replacing |kappa| by [|kappa|]_q at the proton q0 (with alpha -> its value) misses the 2P3/2 ratio by more than 1e-3. The undeformed kappa is selected.

## Fail rule
Each item reported held or failed as written; errata appended below, never edited above.

## Amendment 1 (2026-12-13, before any run of the F probe)
The owner uploaded the NIST ASD H I Levels output with term labels (`computations/data/nist-asd-h-i/levels-labelled.json`, 66 levels n = 1..12). The ordering rule above is wrong for n = 3 (the true ascending order is 3P1/2, 3S1/2, 3D3/2, 3P3/2, 3D5/2), so the labelling rule is REPLACED: every level takes its NIST label. Nothing has been computed with the old rule.
- Tested set is now every labelled level with n = 2..12, including the F, G and H terms (about 65 levels). The predictions F1-F4 keep their thresholds unchanged.
- Each residual is also reported in units of the NIST uncertainty, propagated into the ratio.
- Bethe logarithms for l >= 3 are taken as the l >= 3 asymptotic form; their effect is reported separately. They are not tuned.
- F5 (new; T2 is THEORY input: Cashion 1966 from the Kolos-Wolniewicz potential, per the NIST note): for Z in {B_e, omega_e^2, omega_e x_e}, the ratio R_Z = (Z_H2 - Z_D2)/(Z_D2 - Z_T2) lies within 2% of 3. That is the integer 1:2:3 mass value; the atomic-mass value is 3.00556 and the nuclear-mass value 3.00665. Whether the data prefer 3.0056 over 3 is reported without a prediction, since a 1e-3 non-BO correction on each B_e already moves R_Z by about 0.3%.
- HT and DT have no NIST data, so no mixed-isotopologue tritium test is possible.
