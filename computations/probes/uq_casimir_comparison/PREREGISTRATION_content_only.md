# Content-only q-deformed Casimir column (frozen before any run; second part)

Replaces the earlier full-exponent deformation, which grew like q^e (PR 12214). Read again: PR 12080 (Casimir4x = 8 content + 16 n - n^2; symmetric rows (a+u, a+v, a-v, a-u) have S = u - v, T = u + v, with 4 C_2 = 4(S^2 + T^2 + 2S + 4T)) and PR 12085 audit (E = kappa*4C + mu*(ss - tt), ss = s(s+2), tt = t(t+2), s = 2S, t = 2T; mu/kappa = -(w1 - w0)/wbar = -0.786, scale free; read from the audit line, not the relay).

Shape-to-(S,T) rule fixed from PR 12080: only symmetric rows with u >= v >= 0 are used, so S <= T. At A divisible by 4, a = A/4: (S,T) = (0,0) is u = v = 0, rows (a,a,a,a); (0,2) is u = v = 1, rows (a+1,a+1,a-1,a-1); (1,1) is u = 1, v = 0, rows (a+1,a,a,a-1). (The earlier run set ss = 0 for the (1,1) rows; that was wrong, for them ss = tt = 8, so ss - tt = 0.)

Deformation (content only): 4C_q = 8 sum_b [c(b)]_q + 16 n - n^2, with [c]_q = (q^c - q^-c)/(q - q^-1) the odd q-number of each box content, q = q0 = 1.1099785827513808 (the Jucys-Murphy eigenvalue form of the class UqSU4CasimirOfYoungShape). q -> 1 recovers 4C exactly.

Quantities, for A = 8, 12, 16, 20, 24 (a >= 2): D02(A) = [E(0,2) - E(0,0)]/kappa and D11(A) = [E(1,1) - E(0,0)]/kappa, classical and deformed, and r = D_q/D_cl.
Rule: INFORMATIVE if |r - 1| > 0.05 at some A and r varies by under a factor 3 over the range (no exponential blow-up); NULL if |r - 1| < 0.05 everywhere; a sign flip of D_q against D_cl is a FLAG. Direction only, no comparison with any measured splitting, no MeV. Coulomb column: not applicable.
