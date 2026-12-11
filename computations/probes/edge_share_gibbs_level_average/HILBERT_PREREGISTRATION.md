# Preregistration: Hilbert-series weights for the level average (written before any number is computed)

Follows the G2 result in `PREREGISTRATION.md`: G2 averages z_D^k over levels k=1,2 with UNIFORM weights, which was an undeduced premise. The Hilbert-series angle asks whether the level weights are the graded multiplicities of the algebra the D trace leaves.

Reading. Convention D kills the third row, so on three strands the surviving algebra is the Temperley-Lieb quotient TL_3 (5 basis diagrams = 1 + 2^2, Wedderburn dims 1 and 2). Graded by word length in the generators e_1, e_2 its Hilbert series is H(t) = 1 + 2t + 2t^2 (identity; e_1, e_2; e_1e_2, e_2e_1; counted by hand from the relations e_i^2 = delta e_i, e_1e_2e_1 = e_1, e_2e_1e_2 = e_2, and checked by a small exact enumeration in the probe). The levels k >= 1 have equal multiplicity 2, so the multiplicity-weighted level average is exactly G2. This is a derivation of "uniform" from the basis count, given: (i) level k = word length, (ii) levels met = cell count, (iii) the three-strand algebra. It is not independent evidence from the table.

Competing weight readings, fixed now, tested on the same table with the same cache as G2 (control G2 must reproduce mean 2.875 / weighted 1.998):
V1 Molien fake-degree weights on the two surviving rows, level = number of rows: weights 1 and 2q(1+q) on [3] and [2,1] (the Molien identity sum f_lambda fake_lambda = [3]_q!), renormalised.
V2 Plancherel f^2 on the surviving rows: 1 and 4 at level 1 and 2.
Predictions: Q1 the enumeration returns (1,2,2). Q2 V1 and V2 put most weight on level 2 (>= 0.8), bulk about 0.42 and 0.30 at q0 for V1 and V2 respectively, and are worse than G2 on mean and weighted error. Q3 If Q2 holds, the table prefers the TL basis-count weights over the representation-dimension weights, but this is a 0.5-parameter-free selection on one table and is stated as such.
Never Derived; the enumeration is a combinatorial identity, the weights' identification with Gibbs levels is the Reading.
