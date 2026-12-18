# The three calibration lengths: preregistration (2026-12-14)

Scope (a). Owner ask (2026-12-14, thread "Derive the three CAL fundamental lengths"): identify three fundamental lengths
associated with CAL-1, CAL-2 and CAL-3, for the spectra ("chromography") programme, milestone `qou-zfm0`. Owner card
choice (13:40Z): *"Audit all four, you pick"*. Nothing is adopted or wired by this audit; the owner picks.

## Fixed before any number is computed

**Structural premise (from `LengthDimensionalAnalysis.lean` and `UNITS.md`).** CAL-1 (m_e) and CAL-3 (m_pi) are energies, so
each fixes one length: lambda_C = hbar/(m_e c) and lambda-bar_pi = hbar/(m_pi c). CAL-2 (the width D_beta) fixes q0, which
is dimensionless. So a CAL-2 length is necessarily lambda_C * f(q0) for some function f. The audit asks which f, and only
classifies; it does not choose by any comparison.

**Candidates (the full list, none added after the run).**

| id | CAL-2 length | f(q) = length / lambda_C | corpus source of f |
|---|---|---|---|
| L-beta | hbar c / Q_beta, Q_beta = abs(tr_M^z(Delta_S)) E0 at z = z_D = q^3/(q^2+1) | m_e / Q_beta(q) | ruling 2026-09-08 (option C); `2026-09-05-qbeta-functional-decision-options.md` |
| L-beta9 | hbar c / Q_beta with the nine-strand Q_beta on the ruled electron unit | m_e / Q_beta9 | ruling 2026-12-03 (corpus value only; no closed form here) |
| L-mu | muon reduced Compton length hbar/(m_mu c) | hbar_q^2 / Vol(4_1), hbar_q = 1 - 1/q | the CAL-2 relation itself (ruling 2026-11-28: kept, labelled a calibration) |
| L-a0 | Bohr length a0 = lambda_C / alpha | 1 / alpha(q) | Form C alpha (Conditional) |
| L-eps | hbar c / eps, eps = m_e c^2/(q(q-1)) | q(q-1) | U-1 Reading (E0 ruled a Reading) |

**Classification axes, each scored from the corpus before the numbers.** (i) Is f a function of q alone, with no measured
input besides the CAL being calibrated? (ii) Status of f: Proved / Conditional / Reading / Calibration / Selected.
(iii) Does f come from the CAL-2 observable itself (the decay width), or from another sector? (iv) Markov-admissible
under convention D?

**Predictions.**
- P1. L-mu is the CAL-2 relation solved for a length, so under the muon pin it equals the measured muon Compton length
  identically (a tautology, not a test); under the proton pin it misses by the known +211 ppb.
- P2. L-beta is the only candidate whose f comes from the CAL-2 observable (the width) and is Markov-admissible under D;
  its value misses the measured proxy hbar c/Q_beta by the known -43 % (ratio about 1.76).
- P3. L-a0 is not a CAL-2 length in the strict sense: alpha(q) is a q-function, so a0 = lambda_C f(q) has the right
  shape, but its sector is electromagnetic, not the weak width.
- P4. L-eps is a Reading (E0 ruled a Reading 2026-12-04), so it carries no Proved status.
- P5. No candidate is both Proved and sourced from the width. (If this fails, report it first.)

**Comparison targets (comparison boundary only, never in a proof).** CODATA 2022 lambda_C = 386.15926744 fm,
m_mu/m_e = 206.7682827, alpha^-1 = 137.035999177, Q_beta(n) = 0.78233 MeV (AME, the CAL-2 proxy), m_pi = 139.57039 MeV.
q0 = 1.1099785827513808 (proton pin, as in UNITS.md).

**Rule.** Every candidate is reported. Accuracy is a diagnostic, never a reason to rank (calibration-and-fitting skill).
