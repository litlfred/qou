# Preregistration: 3P fine-structure ordering in C (2p2) and O (2p4) from the hole sign (bean qou-zf1c, check O3)

Written 2026-12-19 before the probe first runs. Adds a route to the qou-zf1c benchmark; no earlier bar moves.

## Literature first

Condon and Shortley (1935), ch. 7 and 11: within an LS term of a single open shell l^N, the spin-orbit operator
zeta * sum_i l_i . s_i acts as A(L,S) L . S, with A = +zeta/(2S) for N below half filling and A = -zeta/(2S) above it
(the hole sign). The Lande interval rule E(J) - E(J-1) = A J follows from L . S = [J(J+1) - L(L+1) - S(S+1)]/2.
Normal ordering (lowest J lowest) when A > 0, inverted when A < 0.

## QOU inputs

- zeta > 0: derived in computations/probes/zeta_sign_dirac/ (PR 15791, outcome (a)), conditional on the
  Dirac-pair input H1' of PR 15896. This route inherits that condition and says so.
- No measured value enters the computation. Exact rationals only (sympy).

## Method

Enumerate the p-shell Slater determinants for N = 2 and N = 4, select the stretched state M_L = L = 1, M_S = S = 1,
check that the (M_L, M_S) = (1, 1) subspace is one determinant (so the state is pure 3P), and compute
A = <sum_i l_iz s_iz> / (L S) in units of zeta. The l+ s- terms have zero diagonal element in a single determinant.

## Checks and outcomes

- S1 (scored): sign of A for C (N = 2) is positive and for O (N = 4) negative, given zeta > 0. Target: NIST ASD,
  C 3P_0 lowest (normal), O 3P_2 lowest (inverted). Pass iff both orderings match.
- S2 (structural): |A(N=2)| = |A(N=4)| = zeta/2 (particle-hole symmetry). Pass iff exact.
- S3 (reported, not blind): Lande interval ratio [E(3P2) - E(3P1)] / [E(3P1) - E(3P0)] = 2 for both. NIST ASD:
  C 2p2 3P levels 0, 16.40, 43.40 cm-1; O 2p4 3P levels 0 (J=2), 158.265 (J=1), 226.977 (J=0) cm-1. Bar, fixed now:
  within 25 percent. The measured values are known before the run, so S3 is not blind.

Outcome (a): S1 and S2 pass. Outcome (b): S1 fails, which would mean zeta > 0 does not give the observed ordering.
