# Preregistration: colour (N34, rank-3) versus convention D (2026-12-12)

Scope (a) diagnostic; scope (b) only where a proved invariant is cited. Conditional only. Nothing wired, nothing Derived.
No measured value enters any statement. Exact `Fraction` arithmetic at the proton-pin q0 decimal string.

Question (owner, 2026-12-12): convention D gives Markov weight 0 to every block with >= 3 rows; N34 puts the colour
singlet (Lambda^3 W = 1) in the (A,A,A) block. Which premises clash, and what are the minimal consistent resolutions?

Literature first (read before the run): Jones 1987 / Wenzl 1988 (Markov traces on H_n(q) and the HOMFLY specialisations
q^N), Ocneanu (tr_M = sum y_lambda chi_lambda), Kirillov-Reshetikhin / Jimbo (quantum Schur-Weyl duality: V^{(x)n} for
U_q(gl_N) sees exactly shapes with <= N rows; weights are the quantum hook-content dimensions). Corpus:
`2026-12-05-tetra-stokes-pairing-dropped-eigenweights.md` (PR 12113), `QOU/SchurWeyl/OcneanuWeight.lean`.

Hypothesis H: convention D (z_D = q^3/(q^2+1)) is the N = 2 member of a one-parameter family
z_N = q^(2N-1)(q^2-1)/(q^(2N)-1), the Markov parameter whose Ocneanu weight vanishes exactly on shapes with > N rows.
The colour channel (rank 3) then uses z_3 = q^5/(q^4+q^2+1), under which the singlet (A,A,A) has positive weight.

Predictions (each can fail):
- P1: y_lambda(z_N) = 0 for every shape with > N rows, N = 2,3,4, A = 1..4 shapes, and nonzero for <= N rows.
- P2: z_2 equals z_D exactly.
- P3: sum f*y = 1 at z_2, z_3 (normalisation).
- P4: y_lambda(z_3) > 0 for every shape with <= 3 rows (positive trace at q > 1).
- P5: the singlet weight f*y of (A,A,A) at z_3 is nonzero and positive, A = 1..4.
- P6: z_2 != z_3, so no single Markov parameter gives both a nonzero singlet and the TL (<=2 row) truncation.
Not tested: any numerical binding or mass; whether the port cap min(1,3/deg) equals a z_3 weight (reported as a ratio only,
no comparison with measurement).
Failure of P1 or P4 would refute H.
