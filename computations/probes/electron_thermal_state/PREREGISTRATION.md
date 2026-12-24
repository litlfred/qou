# G2b (qou-2k68): thermal state outside the electron word

Written 2026-12-05 before the probe was run. Exploration only; nothing wired.

## Literature (read first)
Stiffness as f-sum / Drude weight: Kohn 1964, Scalapino-White-Zhang 1993 (see
`../electron_fsum_stiffness/PREREGISTRATION.md`). Thermal (KMS) states on Hecke tower
algebras: Ocneanu/Markov trace weights (Wenzl; arXiv math/9806163 and 0707.0400 only
confirm tau is a positive trace with weights y_lambda); Drude-weight bounds at finite T
(arXiv 1111.3830) are for XXZ, real Delta>1 gives zero Drude weight at T=0. No source
fixes a Hecke-side temperature.

## Object
State omega_beta(F) = tau(rho^(1/2) F rho^(1/2)) / tau(rho), rho = exp(-beta H),
H = -(e1+e2), e_i = q - sigma_i, orthogonal seminormal form on H_3(q),
tau = convention-D Markov trace (y_(3) = (q^4+1)/(q^2+1)^2, y_(2,1) = q^2/(q^2+1)^2).
X = content of strand 3. L_beta = 1/2 omega([X,[H,X]]).
This state does not use the electron word. beta is NOT free: only the three values
below are tested, chosen from corpus scales before running (KMS circle: beta = ln q).

## Test values
beta in {ln q, 2 ln q, 1}; q = q0 (proton pin 1.1099785827513808) and q = 2, 3 as shape checks.

## Targets (no data)
L_U1 = 1/(2 q^3 (q-1)); L_U2 = (q^2+1)^2/(2 q^5 (q^4+1)).

## Predictions
P1: L_beta finite at q=1, so != L_U1. P2: no tested beta gives L_U2 to better than 1e-6
relative. A hit at one beta only is selection against the target and is reported as such.
