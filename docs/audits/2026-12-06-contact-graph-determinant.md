# Per-nucleus contact graph, braid-trace and matrix-tree exponents (A = 3..8): negative

Scope (a). Preregistered first (`computations/probes/contact_graph_determinant/PREREGISTRATION.md`). Probe `contact_graph_probe.py`, witness `contact-graph.witness.json`. mpf only. Nothing wired. AME2020 is the comparison only.

## Literature first
`/mnt/project-files/yd-rmatrix-lit/findings.md` (review thread): the weighted spanning-tree determinant changes by exactly S = c1+c2+c3 under Y to Delta with Kennelly weights; the TL/Kauffman state sum equals a Potts/Tutte sum over edge subsets (arXiv:0710.4152); triangle-count exponents are not Y-Delta covariant. Corpus: PR 12291 (`2026-12-06-triangle-one-crossing.md`), `2026-12-05-yd-fresh-strand-face-letter.md`, `2026-12-06-edge-share-state-sum-euler.md`. The pasted Kirchhoff-Tellegen/Turaev-Viro formula is not in the monograph, so both candidates are my own Readings. Not read: Morrison thesis, Kauffman-Lins (not in the library).

## Graphs
Production complex `complex_for_a(A)`, A vertices as strands: n_e = 3, 6, 8, 11, 14, 18 and n_t = 1, 4, 5, 8, 10, 14 for A = 3..8; spanning-tree counts kappa = 3, 16, 40, 192, 935, 7140.

## Candidates and result
D1 braid trace: x1 = ln|tau(W_e)| / (n_e ln z_D) for the edge word (one conjugated crossing per edge, sigma = q - e). D2 matrix-tree: tree weight z_D^(A-1) kappa.

| A | n_t/n_e | x1 default order | x1 over 7 other orders | x2 |
|---|---|---|---|---|
| 3 | 0.333 | 0.251 | 0.251 to 0.427 | -0.081 |
| 4 | 0.667 | 0.243 | -0.123 to 0.321 | -0.443 |
| 5 | 0.625 | 0.346 | 0.157 to 0.410 | -0.441 |
| 6 | 0.727 | 0.296 | -0.024 to 0.353 | -0.521 |
| 7 | 0.714 | 0.189 | 0.034 to 0.323 | -0.569 |
| 8 | 0.778 | 0.208 | 0.165 to 0.280 | -0.617 |

Mean |error| % on the 15 table nuclei with A = 3..8 (A = 4 (4He) has no row in the cached 2542-nucleus table, so the key light nucleus is not scored here; A = 2 is out of range of the graphs): n_t/n_e **13.88**, D1 **23.85** (A = 6, 7, 8 over-bind by 21, 25, 35 %), D2 **57.32**.

Predictions: P1 (D1 order dependent, spread over 20 % of its value) held: spread 55 to 183 %, and x1 changes sign at A = 4 and 6 for some orders. **P2 failed**: D1 does not lower the mean error (23.85 against 13.88); it improves A = 3 and A = 5 only. P3 (x1 not monotone in A) held. P4 (D2 worse) held; x2 is negative because the tree weight exceeds 1, so the matrix-tree weight is not a share.

## Reading
The braid trace of the edge word is not a function of the graph: its exponent depends on the order of the letters by a factor of order 1, so it cannot be the edge share. The tree determinant is covariant under Y to Delta up to S, but a bare tree count is not a Markov weight. Scope (a): this excludes the unweighted edge word and the unit-weight tree count, not a determinant with weights from the production caps or a Potts free energy per edge (not built; needs the FK weight map of the bracket, section 4 of 0710.4152, not reached). The exponent stays assumed. Not tested: A > 8, the 8Be bridge sign.

## Addendum: Potts / Kauffman-bracket free energy per edge (D3)
Preregistered in `PREREGISTRATION_POTTS.md` before the run; probe `potts_probe.py`, witness `potts.witness.json`. Weight map from the literature thread (arXiv:0710.4152 sec 4.1 eq 5; my matching to sigma = q - e, which the paper does not state): Z = sum over edge subsets Q^{k(S)} prod w with Q = [2]_q^2, w = -q[2]_q; bracket = [2]_q^{A-1} q^{-n_e/2} Z (all edges positive). All 2^{n_e} subsets summed exactly (n_e <= 18), mpf.

| A | sign of Z | ln abs(bracket) | x3 = ln abs(bracket) / (n_e ln z_D) |
|---|---|---|---|
| 3 | - | 4.569 | -3.109 |
| 4 | - | 6.984 | -2.376 |
| 5 | - | 7.346 | -1.874 |
| 6 | + | 9.959 | -1.848 |
| 7 | + | 9.805 | -1.430 |
| 8 | + | 12.223 | -1.386 |

Mean |error| on the 15 nuclei A = 3..8: **141.6 %** (against 13.88 % for n_t/n_e). Predictions: P1 (x3 differs from n_t/n_e by more than 0.2) held, with a sign flip of Z between A = 5 and 6; P2 (smooth in A, unlike the braid trace) held, x3 rises monotonically; P3 (no improvement) held.
Reading: the bracket is an unnormalised Laurent value (Q is about 4 and w has modulus above 1), so ln abs(bracket) is positive and x3 is negative, giving a share above 1. To be a Markov weight it needs a derived normalisation (the loop-count denominator of the trace), which the paper's map does not supply and which I did not choose after seeing the result. Scope (a): excludes this unnormalised map on the all-positive graph, not a normalised Potts free energy. Exponent stays assumed.

## Addendum: normalised Potts exponent (D4)
Preregistered in `PREREGISTRATION_POTTS_NORMALISED.md` before the run (commit before the table was looked at); probe `potts_normalised_probe.py`, witness `potts-normalised.witness.json`. The normalisation is derived from the trace rules, not chosen: tau(sigma) = z_D and the Markov step give tau = z_D^{n_e} exactly on a path, so tau_P(G) = q^{3 n_e} sum_S Q^{k(S)-A} w^{|S|}. Check on paths A = 1..4: |tau_P - z_D^n| below 3e-31, so it reproduces the Markov rule on trees. All 2^{n_e} subsets summed, mpf, graph = contact graph (vertices strands, edges crossings; identifying it with the Tait graph of the closure is only a Reading).

| A | n_e | sign | tau_P | x4 = ln abs(tau_P) / (n_e ln z_D) |
|---|---|---|---|---|
| 3 | 3 | - | -1.079 | -0.052 |
| 4 | 6 | - | -4.442 | -0.507 |
| 5 | 8 | - | -1.628 | -0.124 |
| 6 | 11 | + | 8.166 | -0.390 |
| 7 | 14 | + | 2.575 | -0.138 |
| 8 | 18 | + | 15.31 | -0.309 |

Mean |error| on the 15 nuclei A = 3..8: **42.43 %** against 13.88 % for n_t/n_e (by A: 3 9.6, 5 6.7, 6 47.5, 7 39.2, 8 61.7). All four preregistered predictions failed: P1 (x4(3) in [0.251, 0.427]), P2 (smooth and below the triangle exponent), P3 (beats 13.88 %), P4 (sign stable). x4 is negative at every A, i.e. the implied share exceeds 1, and the sign of tau_P flips between A = 5 and 6.
Reading: the normalisation that is right on trees is not a weight on graphs with cycles; cycles bring |tau_P| above 1. Scope (a): excludes this normalised Potts map on the contact graph, not the Tait graph of the closure or a different state-sum. Exponent stays assumed; the row stays Conditional; nothing wired.

## Addendum: Tait graph of the closure of the edge word (D5, Reading)
Preregistered in `PREREGISTRATION_TAIT.md` before the run; probe `tait_probe.py`, witness `tait.witness.json`. Reading asked for by the coordinator: take the Tait graph T(w) of the closure of the edge word (letters C(i,k) = s_{k-1}..s_i..s_{k-1}^-1) and run the Potts sum on it. Built the signed checkerboard graph and summed all states exactly (mpf, loops = 2k(S) + |S| - |V|).

| A | crossings | V(T) | contact n_e | Potts on T(w) | tl_core run | difference |
|---|---|---|---|---|---|---|
| 3 | 5 | 3 | 3 | 0.691166478358445 | 0.691166478358445 | 5.9e-31 |
| 4 | 14 | 8 | 6 | 0.490060478415751 | 0.490060478415751 | 4.4e-28 |

P1 held: the Tait-graph Potts sum equals the TL braid trace of the word. So this candidate is D1 rewritten (23.85 % mean error, letter-order dependent), not a new test. T(w) has 2(k-i)-1 edges per letter (5 and 14 edges against 3 and 6 contact edges), so it is not the contact graph, and it changes with letter order. A >= 5 not run (2^crossings), the equivalence there is the standard Potts/bracket theorem, not a result here. Scope (a): the identification "contact graph = Tait graph of its closure" is unavailable as a derivation, and the Tait route returns the order-dependent braid trace. Exponent stays assumed.

## Addendum: chordal (2-tree) versus non-chordal complexes at fixed strand count (D6)
Preregistered in `PREREGISTRATION_CHORDAL.md`; probe `chordal_probe.py`, witness `chordal.witness.json`. Hypothesis from the literature thread (`yd-rmatrix-lit/graph-sum-alternatives.md`, an inference, not read from a source): on a 2-tree n_t/n_e is the exact fresh-strand count. The per-face z_D of PR 12264 is not reused as an input: here the number of strands is fixed at A by the complex, and the quantity is the exact TL edge-word trace (mpf), x = ln|tau| / (n_e ln z_D), over 120 seeded random (vertex labelling, letter order) draws per complex.

| complex | A | kind | n_e | n_t | n_t/n_e | mean x | 10-90 band | n_t/n_e inside |
|---|---|---|---|---|---|---|---|---|
| triangle | 3 | 2-tree | 3 | 1 | 0.333 | 0.326 | 0.251..0.427 | yes |
| K4 minus edge | 4 | 2-tree | 5 | 2 | 0.400 | 0.300 | 0.102..0.542 | yes |
| C4 | 4 | non-chordal | 4 | 0 | 0 | 0.555 | 0.438..0.681 | no |
| K4 | 4 | chordal, not 2-tree | 6 | 4 | 0.667 | 0.179 | -0.123..0.278 | no |
| fan | 5 | 2-tree | 7 | 3 | 0.429 | 0.321 | 0.113..0.423 | no (just above band) |
| strip | 5 | 2-tree | 7 | 3 | 0.429 | 0.322 | 0.113..0.423 | no |
| book | 5 | 2-tree | 7 | 3 | 0.429 | 0.309 | 0.106..0.423 | no |
| wheel W4 | 5 | non-chordal | 8 | 4 | 0.500 | 0.231 | 0.105..0.380 | no |
| C5 | 5 | non-chordal | 5 | 0 | 0 | 0.681 | 0.551..0.815 | no |

P1 (n_t/n_e inside the band for every 2-tree) **failed**: the three A = 5 2-trees miss the upper edge (0.4286 against 0.4231). P2 (outside for W4) held, but C4, C5 and K4 are outside too, so it does not separate chordal from non-chordal. P3 (band narrower for 2-trees than for the non-chordal complex at the same A) **failed** at both A: 0.44 against 0.24 at A = 4, 0.31 against 0.26 and 0.27 at A = 5.
Reading: chordality does not remove the letter-order and labelling dependence of the edge-word trace, and the 2-tree means (0.30 to 0.33) sit below n_t/n_e at A >= 4, so the 2-tree count is not the exponent in this word. Scope (a): excludes the edge-word trace as a realisation of the chordal count at A <= 5; it does not test a word that uses the triangles, A > 5, or FCC. The exponent stays assumed.
