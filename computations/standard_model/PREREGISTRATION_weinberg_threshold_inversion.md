# Preregistration: inverting the two-stage threshold (M_R, M_U) from derived couplings (bean qou-mr0u)

Registered 2026-12-12, before the probe `weinberg_threshold_inversion_probe.py` first ran.

## Question
`weinberg_two_stage_chiral_threshold_probe.py` tabulates 96 (LR model x N_H x M_R x M_U) pairs
from a menu of 4 + 4 pre-existing derived scales and selects none; near hits match chance.
Is there a construction that FIXES (M_R, M_U) with no menu and no selection?

## Construction (one-loop, exact, no root finder)
Above M_U the three couplings share alpha_U. One-loop inverse couplings are linear in
L_IR = ln(M_R/M_Z)/2pi and L_UV = ln(M_U/M_R)/2pi. Unknowns: L_IR, L_UV.
Equations (all derived, zero empirical input):
 (E1) alpha_em^-1(M_Z) = (5/3) a1 + a2 = QOU internal 128.505... (probe value)
 (E2) alpha_3^-1(M_Z) = 1/alpha_s(M_Z), QOU upward value (strong-coupling-upward-rg-audit witness)
 (E3) alpha_U^-1 = Kashaev (4 pi/3)/hbar_q (primary) or T_ew/2pi (backup)
Then sin^2 theta_W(M_Z) = a2/alpha_em^-1 is a PREDICTION. Six models: 3 LR x N_H in {1,2}.

## Primary and backups (all reported)
Primary: alpha_s = dressed-arm 2L/4L midpoint 0.1179475087; alpha_U^-1 Kashaev.
Backups, run after the primary regardless of outcome: the other seven alpha_s arms of that witness
(bare/dressed x 2L-BBDM, 2L-PDG, 4L, midpoint) and alpha_U^-1 from T_ew.

## What counts as a result (fixed now)
 R1 existence: M_Z < M_R < M_U for the model. Else "no physical solution".
 R2 exponent test: k = ln(M/M_Z)/(-ln(q0^2-1)); "integer hit" = |k - round(k)| < 0.05.
    Chance level 10% per scale; report hits against binomial null over all (model, arm) rows.
 R3 menu test: M within 5% of any menu scale of the existing probe.
 R4 sensitivity: spread of M_R, M_U across the eight alpha_s arms and +-0.0009.
 R5 comparison boundary only: predicted sin^2 theta_W(M_Z) vs PDG 0.23122 +- 0.00004 (not an input).
Positive claim only if R1 holds, R2/R3 beat the null and R4 spread is smaller than the hit window.
Otherwise the result is a scope-(a) negative: the inversion is determined but its output is not
stable enough to identify with any menu scale. Either way the inverted (M_R, M_U) are
Conditional (premises: one-loop LR matching, Kashaev alpha_U), never Derived.
