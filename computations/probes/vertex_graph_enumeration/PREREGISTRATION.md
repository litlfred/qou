# Vertex-graph enumeration: preregistration (2026-12-13)

Written before the script ran. Scope (a): exact arithmetic only (Python ints, itertools); no float, no fit, no measured value.

Questions and pass criteria (counts are the outputs; nothing is "passed" by hitting a target):
- Q1 (gamma-gamma words, no quotient). For alphabet A1 = {1, s0, s1, s0*s1^-1} (photon monomials) and A2 = {V, V^-1, L+, L-} (owner ruling 2026-11-16), count distinct elements of B_3 among all length-k words, k=1..8. Complete invariant: (image in SL2(Z) via s0->[[1,1],[0,1]], s1->[[1,0],[-1,1]], exponent sum). Prediction: growth is exponential in k, so a strand bound alone gives no finiteness.
- Q2 (Hecke quotient, strand bound n). Graph G_n: nodes S_n (basis T_w of H_n(q)), edges (w,i) for generators s_i, right multiplication T_w T_i = T_{w s_i} (length up) or T_{w s_i} + h T_w (length down). Count nodes, edges, loop terms, for n=2..6. Prediction: n! nodes, n!(n-1) edges, half with a loop term.
- Q3 (vertex types). Vertex type = (cycle type of w, cycle type of w s_i) up to nothing else; count distinct types and the set of (lambda -> mu) block pairs, n=2..7. Also orbits of edges under the diagram flip i -> n-i and under conjugation by S_n on the pair (w, s_i).
Reported negatives are results. No claim "Derived".
