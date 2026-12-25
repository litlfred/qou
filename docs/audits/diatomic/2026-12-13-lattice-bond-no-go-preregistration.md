# Preregistration: lattice-site volume and the zero-pressure condition (issue 13793; bean qou-m6pc)

Literature first: corpus `quantum-volume.md` (V_q = |U| sites, fibre Vol(S^3_q) = pi^2 [2]_q per site), `quantum-pressure.md` (P_q from the site-count derivative of ln Z_q, Z_q = gamma_N(|U| z)), Ursell/Mayer audit `2026-09-12-ursell-partition-function-for-b3.md`; Mayer 1937, lattice-gas conventions (Lee-Yang 1952). So the corpus volume is a site count, not a crossing count; the earlier W tests used the wrong variable.

Claim to test (derived, then checked): for N = 2 knots on U with V sites, each site having z_c neighbours, and a nearest-neighbour bond weight mu on a bonded pair (mu = 1 free), Z = (V^2 + (mu-1) V z_c)/2 exactly, so W(V) = 1 + (mu-1) z_c/V. The condition V W' = -N W gives (1-mu) z_c (N-1) = N V.
- P1: the exact enumeration on cycles C_V (z_c = 2) and on K_V (z_c = V-1) matches W(V) to 1e-12 for mu in {0, 0.3, 1, 2, -1.5}.
- P2: for 0 <= mu and z_c <= V - 1 there is no solution of the condition for any N >= 2 (needs (1-mu) z_c = N V/(N-1) > V).
- P3: solutions exist only for mu < 0, namely mu = 1 - N V / ((N-1) z_c); for N = 2, cycle C_V, this is mu = 1 - V, and the probe confirms the condition holds exactly there.
No measured input; nothing wired. Conditional reading: the bond weight enters as a trace of a Hecke element and a negative value is the opposite-sign channel (the Delta_lambda sign), which is the corpus-compatible source of mu < 0.
