---
# qou-ln7q
$schema: bean/1.0.0
title: 'Length from epsilon, pressure, vertex operators and q-roots: unit plus pure number, depth-ratio route'
status: todo
type: task
priority: normal
created_at: 2026-12-12T17:55:00Z
updated_at: 2026-12-22T17:22:39Z
parent: qou-mib7
targets:
    - 'prop:calibration-lengths'
---

Owner question 2026-12-12, issue litlfred/qou#13878, PR #13879. Scope (a); nothing wired.

Result (negative plus structure). Every length is a unit (lambda_C alpha^-k, lambda-bar_pi) times a pure number: hbar, c, m_e fix the length uniquely, epsilon (U-1 Reading, E0 = m_e/(q(q-1))) is m_e c^2 times a pure number, the Reeb pressure P = q hbar_q^2 and vertex operators are dimensionless. Lean `QOU/FluidDynamics/LengthDimensionalAnalysis.lean` (lean-direct exit 0, no sorry). Preregistered search, 18,828 formulas from 28 atoms including q-norms, q-Casimirs, q-dimensions of sl2 modules and fractional q-roots: at chance for H2 and the nuclear d; control (alpha) at chance; every H2 hit fails N2. Depth-ratio route (unit-free): no candidate profile passes X2, M2 and HX; Z^(1/3) passes X2 and HX, fails alkali dimers by 40 %; q-spiral profiles are worst.

Correction: the causal-distance probe's "lambda_C" unit is lambda_C/alpha^2 = hbar c/E_h.

Open (the real gap): the Gibbs volume factor W(V) is unconstructed, so V W' = -N W cannot say what N is (see qou-m6pc, qou-f6am). Docs: docs/audits/length-dimensional/.

## 2026-12-12 (later)
Z^(1/3) retired: fails held-out chalcogen (13.6 %) and pnictogen (18.8 %) series. Lean HeckeGibbsVolumeFactor: a single positive Hecke channel cannot give a zero-pressure bound state; W needs the antisymmetric channel (class TwoChannelGibbsFactor, no instance). Open: crossing number to volume map, weights a, b for a real network. Diatomic thread asked to review (PR #13879).

## 2026-12-12 update
- Lean classes renamed to carry the unit (BackscatterLengthIsUnitLength/unitLength, QFrameUnitReading/unit0); old names are deprecated aliases; ReebSpectralTransform.lean lean-direct exit 0; PR 13879.
- q-root per CAL (588 formulas r*q^(j/n)): chance level in all three units; CAL-2 has no corpus length target.
- 3A-strand bound-state search (A=2,3,4, full-twist-power proxy): no root, all channel contents positive (scope a). Another crossing-to-volume map is not excluded.
- Open: Lean for "3 CAL = 3 length units" is definitional (L_i E_i = hbar c), judged notation, not written.

## 2026-12-22 — two open notes answered on main (PR 14249)
- "Lean for 3 CAL = 3 length units ... not written": now written, QOU/FluidDynamics/CalibrationLengths.lean (prop:calibration-lengths), and it shows the calibration masses give two length units, not three; the Cal_q length is L_beta = f_beta(q) lambda_C.
- "CAL-2 has no corpus length target": L_beta is that target. The q-root search could be re-run against L_beta (preregister first).
Source: thread "Find open derivations the length scale closes", https://claude.ai/code/project/chan_01H9cBvdoT3vcjHkS7QAyTqg?thread=cmsg_01H9cBvdoT3vcjHkS7QAyTqgCvJrPWRLBAuNwt7puBLHLm.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 what is missing (thread "Clear stalled milestone items, part 2")
Stays open. Missing: a construction of the Gibbs volume factor W(V). Every length found so far is a known unit times a pure number.
