# q-deformed Casimir comparison column (frozen before any run)

Context: PR 12080 (4C = 8 content + 16n - n^2), PR 12085 (E = kappa*4C + mu*(ss - tt), doubled units), PR 12087 (scale g is the U-1 premise, no corpus object), PR 12207 (ribbon exponent = 2 content + N|lam|, conditional, class-only). This is a COMPARISON column, not a Conditional row; the Lean class is not an instance. No absolute MeV: kappa is not derived, so only scale-free quantities are reported.

Definitions. e(lam) = 2 content(lam) + 4 n (N = 4). Classical 4C = 4 e - n^2. Deformed: 4C_q = 4 [e]_q - n^2 with [e]_q = (q^e - q^-e)/(q - q^-1), q = q0 = 1.1099785827513808. (Classical limit q -> 1 recovers 4C.) Ground shapes of n = A nucleons with isospin T in the balanced rows (a + T/2, a + T/2, a - T/2, a - T/2) as in the earlier T1 probe; spin S = 0, so ss = 0 and tt = t(t+2), t = 2T. mu/kappa = -0.786 (PR 12085, the scale-free ratio as recorded there; not re-derived here).

Quantity: splitting Delta(A) = [E(A, T=1) - E(A, T=0)]/kappa, for A = 8, 12, 16, 20, 24 (even, A divisible by 4 so both shapes exist), classical and deformed; and r(A) = Delta_q/Delta_cl.

Decision rule (before running): the column is INFORMATIVE if r(A) is monotone in A and differs from 1 by more than 5 percent at some A in the range; it is NULL if |r - 1| < 0.05 for all A. The sign of Delta must be reported; a sign flip of Delta_q against Delta_cl is a FLAG. Direction only; no claim about agreement with any measured splitting.
Coulomb column: not applicable (Casimir and spin-isospin term only).
