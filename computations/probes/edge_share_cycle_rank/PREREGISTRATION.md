# Edge-share exponent as cycle rank (scope a)
Written before any run. Question: is the Markov step counted per independent closed loop of the bond graph, exponent b1/n_e with b1 = n_e - A + 1 (connected graph on A vertices), better than the triangle count n_t/n_e (N3, 3.92 % mean, PR 12238)?
Reasoning: closing a loop is one stabilisation-like step; n_t counts faces, which over-count loops when triangles share relations (a tetrahedron has 4 triangles, 3 independent loops).
Data: rows_cache.json (n_e, n_t, Z, N); A = Z+N is the vertex count; corpus Coulomb default cell; production shell; no ladder.
Predictions: P1 b1 < n_t for every nucleus with n_t > 0 where n_e > A. P2 the cycle-rank share is larger than the triangle share, so heavy nuclei over-bind and the all-nuclei mean is WORSE than 3.92 %. P3 light nuclei (A <= 20) improve against 14.31 %. Failure of P2 would make the cycle rank a candidate; success of P2 closes this route in scope (a) only.
