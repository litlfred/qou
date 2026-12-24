# Normalised Potts free energy per edge (scope a), normalisation derived from the Markov trace on trees
Written before any table run. Follows the user's requirement that the exponent come from the monograph's own trace rules, not hand-counted cells, and the previous negative (unnormalised bracket, PR 12294).

## Derivation of the normalisation (done on paper before running; the code only checks it)
Trace rule: tau(sigma) = z_D = q^3/(q^2+1) with sigma = q - e, e^2 = [2]e, delta = q + 1/q, tau(1) = 1 (verified in tl_core). Markov property: tau(x sigma_n) = z_D tau(x), so a path of n_e edges on n_e + 1 strands has tau = z_D^{n_e} EXACTLY, with no order dependence.
Potts sum on a graph G (V = A vertices, n_e edges): Z(G) = sum over S subset of E of Q^{k(S)} w^{|S|}, Q = delta^2, w = -q delta (literature thread, arXiv:0710.4152). Put Zhat(G) = sum_S Q^{k(S)-A} w^{|S|}, so Zhat(empty graph) = 1 and Zhat is multiplicative over disjoint unions. For a tree, k(S) - A = -|S|, so Zhat = (1 + w/Q)^{n_e}, and w/Q = -q/delta, 1 + w/Q = 1/(q^2+1). Therefore Zhat(tree) = (q^2+1)^{-n_e}.
Matching tau(path) = z_D^{n_e} = q^{3 n_e} (q^2+1)^{-n_e} fixes the normalisation uniquely among factors of the form c^{n_e}: tau_P(G) := q^{3 n_e} Zhat(G). The factor q^{3 n_e} is the framing (writhe) correction of n_e positive crossings. Nothing about the nucleus table enters. Reading: tau_P of a graph with cycles is the same Potts weight read off a graph that is NOT the Tait graph of its word; this identification is a Reading, not a derived equivalence.

## Candidate and test
D4: x4 = ln|tau_P(G)| / (n_e ln z_D) on the production graphs, A = 3..8 (all 2^{n_e} subsets, mpf). By construction x4 = 1 on every tree.
Check C1 (consistency, A = 3): the triangle graph is the only A = 3 graph; the TL edge word gives x = 0.251 (default order) to 0.427 (other orders). Prediction P1: x4(3) lies inside [0.251, 0.427].
P2: x4 is smooth in A and tends below the triangle exponent for dense graphs (cycles lower the weight); P3: the A <= 8 mean error beats 13.88 % (n_t/n_e). P4: sign of Zhat is stable (positive) because Q^{-r} w^{|S|} alternates but the dominant terms are fixed; if it flips, say so.
Not tested: A > 8, the 8Be bridge sign, edge signs other than all positive.
