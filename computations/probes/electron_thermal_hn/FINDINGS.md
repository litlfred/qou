# G2c findings (2026-12-05): content over all strands and H_4 thermal state, scope-(a) negative

Run: `python3 -I hn_probe.py` (output `probe.out.txt`), mpmath 40 dps, no empirical input.
P1 holds: n=3, L3 reproduces the sibling probe (0.0858064, 0.186852, 1.05315 at q0).
P2 holds: no (n, k, beta) tracks L_U1 or L_U2 across q. Examples: n=4 k=4 L4/L_U2 at q0 is
0.271, 0.541, 1.357 but 40.6, 31.5, 42.0 at q=2 and 374.9, 45.8, 407.1 at q=3.
Closest single points: n=4 sum/L_U1 = 1.0107 (beta=1, q0) and n=3 L3/L_U2 = 1.79; both are
single-point coincidences (the same n=4 cell is 60.3 at q=2, 418.4 at q=3) and are NOT hits.
Strands 2 and 3 carry the weight; the H_4 values of L2 (0.0856 vs 0.0858 at ln q) show the
tower stabilises, so enlarging n does not by itself produce q-dependence of the target shape.
Scope (a): the one-parameter thermal family, orthogonal form, content X_k. Other positive
states or position operators remain untested; qou-2k68 stays open. Nothing wired.
