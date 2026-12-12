# Preregistration: stabilisation weight for colour k >= 3 (B2 tower), written before any k=3 compute
Date 2026-12-12. Extends PREREGISTRATION.md (k=2, proved in Lean).
Prediction (derived, not fitted): with theta_k = u^k q^{k(k-1)} (u = q^N), dim_q(Sym^k) = [N][N+1]...[N+k-1]/[k]!, the normalised Markov-II scalars for the k-cabled trace are
  z_k^+ = theta_k / dim_q(Sym^k) = z^k q^{k(k-1)} / tau_k,   z_k^- = theta_k^{-1} / dim_q(Sym^k),   tau_k = dim_q(Sym^k)/[N]^k (N=2: [k+1]/[2]^k),
both independent of beta.
Test: k=3, P = Sym_3/c (c = (1+q^2)(1+q^2+q^4), absorbs g_i as q), cable(sigma_i) = k^2 = 9 crossings (strand of block A moved across block B), beta in B_n, n = 1, 2 (so up to 9 strands), exact Fractions at q = 2 and 3/2, u = q^2 (N=2) and a generic rational u. Falsified if the ratio depends on beta or differs from the prediction (report both).
Then, if it holds: Lean for general k as an unconditional theorem in the same tower setting (route: induction on the cable width using the k=2 argument; if the induction needs a hypothesis, report it and prove k=3 only).
Backups: report the true scalar and test z^k q^{k(k-1)}/tau_k with a different power of q.
