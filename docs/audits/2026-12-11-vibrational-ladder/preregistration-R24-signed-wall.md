# Preregistration R24: repulsive wall from the p1p2 (and e1e2) crossings, signed h-weights
Carl tap 21:01Z "Keep going: wall from p1p2 term". Written before any R24 number is computed.
Setting as R18 (orderings s = 0, 1, 2 in H4; six pair crossings in the corpus table order; L = leading-branch count of
quadratic S-polynomial reductions, order-independent). New: a sign per pair from the corpus table type:
  attraction (d = -(q - 1/q)): p1e1, e1p2, p2e2, p1e2 -> sign +1;  repulsion (d = 0): p1p2, e1e2 -> sign -1.
Share of pair P in the reductions (marginal, fixed now): m_P(s) = L(w(s)) - L(w(s) without P).
Signed weight W(s) = sum_P sign(P) m_P(s); energy E(s) = -c W(s). Atoms: W of the two intra-atomic crossings only.
Variant (reported): all-branch count in place of L.
Tests as R18: (T0) well at s = 1 (W(1) > W(0) and W(1) > W(2)); if T0 passes, Delta = -(W0 - 2W1 + W2)/(2(W1 - Watoms))
vs omega_e x_e/B_e 1.994 (pass < 10 %).
Disclosure: I know the unsigned L = 5, 4, 4 from R18; I have not computed any marginal share.
