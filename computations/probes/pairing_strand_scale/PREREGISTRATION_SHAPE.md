# Preregistration 5: the A-shape of the pairing factor c(A) (qou-r6r0; coordinator/owner request 2026-12-05 20:17Z)

Committed before the probe runs. Nothing wired. c(A) is the S1 measure of probe 3: Delta3_AME/[eps*Omega_F/(2A)].
Measured S1 (odd N): 18.4, 23.1, 28.2, 34.4, 31.8, 22.4 in bins 17-30, 31-56, 57-100, 101-150, 151-220, 221-400.

## Question
Does averaging the pair closure over the tetrahedra (and contacts) of the placed network supply the A-shape, with dim_q(27) = 29.43
as the bulk value? A surface site has fewer tetrahedra than the bulk (8 per site in the FCC cluster; 2 per site in the bulk).
## Trials (exactly 2)
 F1: f_tet(A) = (number of tetrahedra of the production radial placement at A)/(2A).
 F2: f_edge(A) = (number of edges of the same placement)/(6A).
Evaluated at the band-median A of each of the six bins; the model is c_model(A) = 29.43 * f(A).
Scores: (i) RMS relative deviation of c_model from the measured c over the six bins; (ii) the same with the constant 29.43 (baseline);
(iii) whether the model reproduces the sign of the change in the two regimes (rise A<=125, fall A>=150).
## Predictions
* P1: f increases monotonically with A toward 1, so it explains the rise from A~23 to ~125 in sign but overshoots the late fall (no fall).
* P2: neither F1 nor F2 beats the constant baseline in RMS by more than 20 % relative; the fall at A>150 is not explained.
* Not done here (stated so it is not read as tested): averaging over the output braidings of the 8x8 fusion; shell-closure modulation.
## Asymmetry overlap (reported before scoring, per coordinator note)
Unit check only: this thread's c is in units of eps = b_pair*w_like/4 = 0.449 MeV; the asymmetry thread's -26.6/-31.4 is in units of
b_pair = 2.278 MeV. Converted to a common unit the two numbers differ by 4/w_like = 5.08. A shared scale requires them in the same unit.
