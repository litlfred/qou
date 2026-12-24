# Preregistration: Hecke normal-form deduplication of braid-word searches (2026-12-05)

Question: do the corpus braid-word enumerations visit many words that are equal in H_n(q)?
Searches measured: forward_only_{ilp,h4h5}_probe (alphabet sigma_i^{+-1}, i<n-1, length L<=4, n=3,4,5),
qbeta_knot_operator_ilp_ohara_cost_probe (itertools.product(ALPHABET, repeat=n)).

Prediction (written before measuring):
- P1: at L=4, distinct/total <= 0.85 for n=3 and >= 0.9 for n=5 (more strands = fewer relations bite at fixed length).
- P2: whole-search saving from dedup is <= 1.3x, because per-word cost is a product of cached matrices and
  the enumerations are <= 8^4 = 4096 words. The O'Hara cost is NOT a function of the Hecke element
  (it depends on letter positions), so dedup can only be applied to the feasibility test, not the cost.
- Stop rule: if the feasibility-test saving is < 2x, report and stop before Lean.
Method: exact identification by faithful regular rep (all irreps of H_n(q), mpmath 40 dps, round to 1e-20).
