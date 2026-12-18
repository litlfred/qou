# Preregistration 3: interaction matrix of particle words [2026-12-12, before the run]
Definition (conditional, owner's proposal): two particles A (m strands) and B (k strands) INTERACT iff their bundle monodromy P_AB = Delta^2_{m+k} (Delta^2_m)^-1 (Delta^2_k)^-1 is not the identity on H_{m+k}(q). On the channel (mu, nu -> lambda), with lambda in the Littlewood-Richardson product of mu (for A) and nu (for B), P acts by the scalar q^{2(c(lambda)-c(mu)-c(nu))}, c = content sum (Delta^2 = q^{2c} on the irrep; proved for n=3 in probe_hecke.py).
Predictions:
M1 The matrix depends ONLY on the strand counts (m,k) and the block labels; it is blind to charge, flavour, chirality weights. So EM, strong and weak CANNOT be told apart by the pure braid monodromy. (Expected negative: forces need the strand WEIGHTS, i.e. the K-line/Gibbs data.)
M2 Two single strands: channels sym q^2, antisym q^-2; never trivial.
M3 With weights (T3 = +-1/2, via sigma on V(x)V): like-weight pair (up,up) acts diagonally by q^2 on the basis vector; unlike pair (up,down): diagonal element 1 and an off-diagonal exchange amplitude h = q - 1/q (an exchange, not a phase).
M4 The only way a pair is trivial is the empty product (a strand count 0), i.e. every pair of non-empty words interacts in some channel: expect NO trivial pairs among the nine particle types. (Locality of far-commutativity is placement, not type.)
Decoy: a placement with a gap of two or more idle strands gives P = 1 (far commutativity), the only trivial case.
Scope (a). Conditional. No measured value.
