# Edge-share exponent from a state-sum Euler count (scope a)
Written before any run. The pasted Turaev-Viro / port-determinant proposal is NOT in the monograph (review thread, qou#12285: determinants exist for A=2,3,4 only, no general-complex state sum, no [2]_q^chi_local weight). So the candidates below are my own, stated as Readings, not a transcription of any corpus formula.

Setup. A 2-complex trace over the bond complex with V = A vertices, n_e edges, n_t triangles. A Markov-trace state sum multiplies z_D once per local face closure and carries one global normalisation term of the closed complex. Euler characteristic chi = V - n_e + n_t; b1 = n_e - V + 1 (loops). Share s = z_D^x with x:
- S1: x = chi/n_e (Euler weight only)
- S2: x = (n_t + 1)/n_e  (= (chi + b1)/n_e: faces plus the one global normalisation)
- S3: x = (n_t - 1)/n_e  (faces less the one global normalisation)
Baseline T: x = n_t/n_e (3.92 % mean, 14.31 % light, 3.35 % heavy; PR 12238).
Data: rows_cache.json, no ladder, corpus Coulomb default cell, production shell. Counts only: the graph itself is not in the table, so the 8Be bridge sign and any cyclic-vs-path determinant structure are NOT tested here (disclosed).
Predictions: P1 S1 fails badly (x small, share near 1, heavy over-binds, mean > 10 %). P2 S2 and S3 differ from T only through a 1/n_e term, so the all-nuclei mean moves by < 0.3 points and heavy by < 0.1; the effect is on A <= 8. P3 whichever of S2/S3 helps light nuclei hurts nothing above A = 20. No claim that either is derived: a +/-1 is a choice between two global-term conventions.
