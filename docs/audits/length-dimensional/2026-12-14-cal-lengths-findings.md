# The three calibration lengths: findings (2026-12-14)

Scope (a), classification only. Nothing adopted, wired or added to ACCURACY. Preregistration committed first
(`2026-12-14-cal-lengths-preregistration.md`, e36e031ce). Probe `computations/probes/cal_lengths/cal_lengths_probe.py`,
output `computations/probes/cal_lengths/cal_lengths_output.json` (sympy exact in Q(q); mpmath 50 digits at the comparison
boundary only). The probe reproduces the corpus cells first: Q_beta(z_D) = 0.444700408522 MeV and Q_beta(Form A) =
0.783645827375 MeV, as in `2026-08-28-cds1-two-nucleon-word-models.md`.

## Literature
Dimensional analysis with hbar, c and k masses leaves k independent lengths (Buckingham pi; Bridgman 1922). The
Compton, Bohr and classical-electron lengths form the geometric ladder lambda_C alpha^k (k = -1, 0, 1), and atomic
spectra are measured in the k = -1 member (Bohr). Nothing in the literature assigns a length to a decay width other than
c times its lifetime, which for the free neutron is macroscopic (c tau_n of order 10^8 km) and so not a length scale of
the bound system; the decay-energy length hbar c/Q_beta is the one the corpus uses (UNITS.md).

## The two lengths that are fixed outright
| CAL | length | value | status |
|---|---|---|---|
| CAL-1 | lambda_C = hbar/(m_e c) | 386.159 fm | calibration (unit) |
| CAL-3 | lambda-bar_pi = hbar/(m_pi c) | 1.41382 fm | calibration; lambda-bar_pi/lambda_C = m_e/m_pi = 0.003661 is the one free pure number between them |

CAL-2 fixes q0, a pure number, so every CAL-2 length is lambda_C f(q0). This is `length_with_energy` in
`LengthDimensionalAnalysis.lean`: an energy that is m_e c^2 times a function of q rescales the unit and adds none.

## The CAL-2 candidates (all preregistered ones, in preregistration order)
| id | f(q) = length / lambda_C | f(q0) | length | comparison | status | from the width? |
|---|---|---|---|---|---|---|
| L-beta | 2q^3(q^2+1) / ((q+1)(q^4+1)) | 1.149086 | 443.73 fm | hbar c/Q_beta(AME) = 252.23 fm, +75.9 % | ruled reading (2026-09-08, z_D); Markov-admissible under D | yes |
| L-beta9 | corpus value only (nine-strand, 2026-12-03) | 1.770061 | 683.53 fm | +171 % | Conditional (C9-F, C9-H, C9-Lambda-e) | yes |
| L-mu | hbar_q^2 / Vol(4_1), hbar_q = 1 - 1/q | 0.004836331 | 1.8675939 fm | muon Compton, -211 ppb | calibration (the CAL-2 relation itself, ruling 2026-11-28) | no (lepton mass) |
| L-a0 | 1/alpha(q), Form C | 137.035999174 | 52917.72 fm | CODATA a0, -2.3e-11 | Conditional (Form C) | no (electromagnetic) |
| L-eps | q(q-1) | 0.1220739 | 47.140 fm | no target | Reading (U-1; E0 ruled a Reading 2026-12-04) | no |

Predictions: P1 held (L-mu reproduces the muon length by construction; the -211 ppb is the known muon-proton pin
tension, not a test). P2 held (L-beta is the only width-sourced, D-admissible candidate; its length is 1.759 times the
proxy, the -43.157 % Q_beta miss inverted). P3 held. P4 held. P5 held: no candidate is both Proved and width-sourced.

## Two exact facts the table rests on
1. **L-beta and L-eps are one object.** The order-zero E0 of the Q_beta chain is E0 = m_e (q+1)/(q(q^2-1)) = m_e/(q(q-1))
   for q > 1, which is exactly the U-1 epsilon. So L-eps = hbar c/E0, and
   L-beta = L-eps / |tr_M^{z_D}(Delta_S)|, with tr_M^{z_D}(Delta_S) = -(q^2-1)(q^4+1) / (2q^2(q^2+1)) (sympy, exact).
   The two candidates differ by one Markov trace, not by an independent choice.
2. **Classical limit.** f_beta(q) = 1 + (3/2)(q-1) + O((q-1)^2), so f_beta(1) = 1: at q = 1 the CAL-2 length coincides
   with lambda_C. In the classical limit only two lengths survive (lambda_C and lambda-bar_pi); the third separates from
   lambda_C at first order in q - 1. L-eps and L-mu instead vanish at q = 1, and L-a0 has no closed q-form here.

## Reading for the spectra programme (qou-zfm0)
Atomic and molecular spectra are measured in a0 (Balmer, R28 H2, the Morse range zf3f), which is L-a0: lambda_C dressed
by alpha(q). It is the length spectra see, but it is an electromagnetic dressing of CAL-1, not a CAL-2 length. The width
gives L-beta, a q-rational multiple of lambda_C that tends to lambda_C classically.

## Options for the owner
1. **Name the triple (lambda_C, L-beta, lambda-bar_pi) as the three calibration lengths**, with L-beta defined by the ruled
   z_D cell; state fact 1 and fact 2 as a proposition with Lean (q-rational identities over a field, no measured input).
   Cost: one block and one Lean file. Risk: commits to the z_D reading of epsilon for a length, inheriting the -43 % miss
   as a +76 % length miss. Recommendation (judgement): this one, because it is the only candidate sourced from the width.
2. **Name (lambda_C, a0, lambda-bar_pi)** as the working lengths of the spectra programme, a0 labelled Conditional on Form
   C, and leave the CAL-2 length open. Cost: a remark. Risk: a0 is not a CAL-2 object, so the "three CAL lengths" stay two.
3. **Keep all five as labelled readings, adopt none.** Cost: nothing. Default if nothing is decided.
