# Units for the length work: one canonical table (2026-12-12, PR 13879)

Owner 2026-12-12 12:54 ET: "Fixup units. Make consistent. all downstream." The three calibrations give three length units; every other length used in the diatomic and nuclear audits is one of them times a pure number (Lean: `QOU/FluidDynamics/LengthDimensionalAnalysis.lean`). Numbers are comparison-boundary conversions (CODATA 2022, alpha = 7.2973525693e-3), never in a proof. q = 1.10997858275138 (proton pin).

| symbol | definition | value | calibration / role |
|---|---|---|---|
| lambda_C | hbar/(m_e c) | 386.159 fm | CAL-1 (m_e) |
| a0 | lambda_C/alpha | 52917.7 fm = 0.529177 A | lambda_C with one alpha conversion |
| l_E | hbar c/E_h = lambda_C/alpha^2 = a0/alpha | 7.2516e6 fm = 72.516 A | the length of the Hartree energy unit E_h = m_e c^2 alpha^2 |
| lambda-bar_pi | hbar/(m_pi c) | 1.41382 fm | CAL-3 (m_pi), nuclear sector |
| c D_beta = hbar c/Q_beta | proxy of CAL-2 | 252.23 fm (Q_beta CODATA proxy 0.78233 MeV) | CAL-2 proxy; Q_beta is a proxy, not the calibration |
| hbar c/eps (U-1 Reading) | lambda_C q (q-1) | 47.140 fm | rescaled lambda_C, no new length; Reading, not independent |

Dimensionless conversions for H2 (r_e = 0.74144 A): r_e/a0 = rho = 1.40112; r_e/lambda_C = rho/alpha = 192.0; r_e/l_E = rho alpha = 0.010224.

## What was inconsistent
1. The causal-distance probe, its findings and everything built on its maps (qspiral, order-shell, spectral-transform, ratio-only, rc-vs-kinetic) call the unit "lambda_C" and write r_e/lambda_C = rho alpha = 0.0102. That number is r_e/l_E, not r_e/lambda_C (which is 192). The maps L1 = hbar_q^2, L4 = |Q| scored in that work (H2 -4.0 %, +6.6 %) are in units of **l_E = lambda_C/alpha^2**. All reported percentages and rankings are unchanged: only the unit's name was wrong.
2. `order-shell-observables-preregistration` writes rho = (r_e/lambda_C)/alpha; the correct relation is rho = (r_e/lambda_C) alpha.
3. `BackscatterLengthIsCompton` (ReebSpectralTransform.lean) and `BondLengthIsPressure` (BondLengthFromPressure.lean) speak of "the reduced Compton length of CAL-1" as the unit step. The class carries the unit as data, so no theorem is affected, but the tested rule used l_E = lambda_C/alpha^2 = hbar c/E_h, a different length (by alpha^-2 = 18779). If the unit step really is lambda_C, the rule predicts r_e(H2) = 0.0042 A, about 175 times too small; the rule only lands H2 with l_E. So the conjecture, as the corpus reads it, is about the Hartree-energy length, which already contains alpha (a derived, conditional number): it does not derive the length from CAL-1 alone.
4. `spectral-transform` item 3: the q-frame Compton length hbar_q c_q^-1 = |Q| is exact as a pure number; its length in metres is whichever unit multiplies it, and the tested one is l_E.

## Corrections made in this PR
- This table, added as the single source.
- Docstring corrections (no statement changed) in BondLengthFromPressure.lean and ReebSpectralTransform.lean.
- A dated erratum appended to each affected audit doc (history kept, nothing rewritten).
- The probe `computations/probes/length_dimensional_probe.py` already uses the three conversions with these names.

## Decision for the owner (not made here)
Rename the Lean classes (`BackscatterLengthIsCompton` to a name carrying l_E, and the "Compton" fields) so the name stops asserting lambda_C. Cost: a rename across ReebSpectralTransform.lean and the audit docs that cite it; risk: low, no theorem changes; commits to calling the unit l_E, hence to alpha entering the length rule. Recommendation (judgement): do it. Default if unanswered: names stay, the erratum and this table carry the correction.
