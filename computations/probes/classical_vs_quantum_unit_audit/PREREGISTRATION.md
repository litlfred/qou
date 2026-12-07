# Preregistration: vestigial classical scale factors (thread "Audit classical vs quantum formulas and scale factors", 2026-12-06)

Written and committed before any scored run. Scope (a) diagnostic; nothing is wired; no parameter is fitted.
Builds on PR 12147 (`q_deformation_audit`, which already scored Z(Z-1), [T][T+1] and the edge share) and does not repeat it.
q0 = 1.1099785827513808 (proton pin), mpmath 50 digits. AME2020 enters only as the comparison.

## Reading of the request
"Pew" is not a defined term in the repo (grep: no hit for a classical formula named so). Read as: "Are the q-versions (q-triangles/q-tetrahedra,
quantum dimension, q-integers) used everywhere they should be, or do classical formulas survive?" plus "check scale factors (Dirac operator)
for a constant silently set to 1 that is really a quantum 1". Stated here so the reading can be corrected.

## Screening rule (stated before the table, to be checked by it)
Write lambda = ln q0 = 0.1043. A factor that is **bar-symmetric** (invariant under q -> 1/q), such as [n]_q/n, deviates from its classical value
only at O(lambda^2) (about (n^2-1) lambda^2 / 6: 0.54 % at n = 2, 1.45 % at n = 3). A factor that is **bar-asymmetric** (an odd power of q, z_D = q^2/[2]_q,
q-1 versus h, a Jackson q-integral) deviates at O(lambda). Prediction P0: every swap of a classical integer for its bar-symmetric q-analogue moves a scored
number by under 2 %; the swaps that move scored numbers by more than 5 % are exactly the bar-asymmetric ones, and for those the effect is the framing factor
q^k, not the quantum dimension. P0 fails if some bar-symmetric swap moves a scored number by 5 % or more.

## Part A: inventory (computed, not scored)
For each located classical constant: classical value, candidate q-replacements (named below, none added later), ratio at q0, bar-parity, in a scored number yes/no.
Rows: edge share 1/2 (1/[2], q^2/[2] = z_D, 1/(1+q)); spin-orbit premise (q-1)/2 ((q-1)/[2], tanh(lambda/2)(q+1)/2); Coulomb radius sqrt(q0/2) (2 -> [2]);
uniform-ball 3/5 ([3]/[5]; Jackson ratio (1-p^3)/(1-p^5), p = 1/q); pair weight 1/4; nucleon degeneracy g = 4 ([2]^2); n-p unit x2 ([2]);
1/h = 4.783 versus 1/(2 lambda); dim 27 versus dim_q(27) (pairing level, qou-r6r0); C(3,1)/2^3 = 3/8 versus 3/[2]^3 (Q_beta classical value).

## Part B: scored trials (fixed now; no others scored)
* **TB (uniform-ball self-energy 3/5, production Coulomb for A > 16).** E_C = x Z(Z-1) alpha hbar c / R with x = 3/5 (production). TB1: x = [3]_q/[5]_q (bar-symmetric).
  TB2: x = (1-p^3)/(1-p^5), p = 1/q0 (Jackson q-integral moment ratio, bar-asymmetric). Radius law unchanged. Scored on the 36 odd-A mirror displacements of the earlier audit,
  bands A 17-40 and 41-80: median predicted/AME. Prediction P-B1: TB1 lowers E_C by about 2.8 % (worse, production is already 22-24 % short); TB2 raises it about 10 %
  (better in sign, but that is a selection hazard under section NO FITTING and is reported as such, not as evidence).
* **TR (Coulomb radius constant sqrt(q0/2)).** Used only in the evaluator's alternative columns `coul_cas_MeV`, `coul_beta_MeV`, not in production Coulomb; report 2 -> [2] effect on those columns and that it is unscored.
* **TG (Pauli-ladder degeneracy).** a_kin = eps_F/3 with eps_F proportional to g^(-2/3), g = 4. TG1: g = [2]_q^2. Scored on the fixed-Z curvature bands of the earlier audit (committed a_kin = 11.673 MeV scaled). Prediction P-G: change under 1 % of the curvature.
* **TK (spin-orbit premise).** Report kappa for each candidate and Nilsson-window (0.05-0.08) membership; not scored (shell term excluded from scored numbers).

## What would count
A replacement is **supported** only if it is derived (a named corpus identity) and does not worsen the scored metric; a replacement that merely improves the metric is reported as a selection hazard.
A replacement that worsens it is a scope-(a) negative for that reading only. No Conditional row without a compiled Lean class (none is proposed here).
