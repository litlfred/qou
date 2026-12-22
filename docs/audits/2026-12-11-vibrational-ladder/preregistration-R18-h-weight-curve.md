# Preregistration R18: H2 bond curve from the h-weights of S-polynomial reductions
Carl tap 20:36Z "Preregister R18: h-weight bond curve". Written before any R18 number is computed.

Separation (corpus rem:h2-bond-length-interpretation): r = number of strands between p1 and p2.
Orderings in H4(q): s=0 [p1 p2 e1 e2], s=1 [p1 e1 p2 e2] (the corpus H2 braid), s=2 [p1 e1 e2 p2].
Word for each ordering: product of the six pair crossings in the corpus table order
(p1e1, e1p2, p2e2, p1p2, e1e2, p1e2); the crossing of strands at positions i<j is s_i s_{i+1} ... s_{j-1}
(the table's convention). Separated atoms: only the two intra-atomic crossings (p1e1, p2e2).
Binding weight: each quadratic S-polynomial reduction s_i^2 -> h s_i + 1 carries one factor h; energy
E(s) = -c * W(s), c > 0 a common scale. Three weightings, all reported:
  (W1) L = quadratic reductions on the leading (Demazure) branch = len(w) - len(Dem(w)) (order-independent);
  (W2) top h-degree of the full Hecke normal-form expansion (h symbolic);
  (W3) total quadratic reductions over all branches.
Primary (fixed now): W1, the order-independent count used in R17.
Scale-free shape number (c and h cancel; strand step = unit length, r_e = 1 step):
  k = E(0) - 2E(1) + E(2), D = E_atoms - E(1), Delta = k r_e^2/(2D) = -(W0 - 2W1 + W2)/(2 (W1 - W_atoms)).
Tests: (T0) well: E(1) < E(0) and E(1) < E(2) (else no bound minimum at the corpus ordering: FAIL, Delta not read);
(T1) omega_e x_e/B_e = Delta (Morse, R15) vs H2 1.994, pass < 10 %. Info: vs Sutherland Delta 2.078 (R14).
Disclosure: I know L(s=1) = 4 from R17 and L(atoms) = 0 is evident; I do not know L(0), L(2), W2, W3. Integer
counts make Delta a small rational, so a pass may be coincidence; with three points only the second difference
is available (no cubic term).
