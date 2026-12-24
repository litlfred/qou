# Preregistration: Markov-property (conditional-expectation) reading of the edge-share exponent (written before any number was computed)

Thread 2026-12-06 (coordinator relay). Scope (a), probe only, nothing wired, nothing Derived. No empirical input in any argument.

## Premise (precise)
P: the bond share of a contact complex with n_e edges and n_t triangles is z_D^(n_t/n_e) (production row binding_pauli_ladder_edge_share).
P decomposes as: each triangle carries one factor z_D (the Markov step per triangle), spread over the edges.

## Angle (not a braid word, graph sum or cell count)
Markov/conditional-expectation property of the trace on the Hecke tower: for x,y in H_n, tau(x s_n y) = z tau(xy), i.e. E_{H_n}(s_n)=z (the
conditional expectation onto H_n is tau-preserving and sends the new generator to the scalar z). Junction-tree reading: build the complex by
adding one vertex (strand) glued along an existing edge; the edge algebra is the separator and contributes 1, the new strand contributes exactly z_D.
Consequence (derivation, not restatement): the Markov property yields ONE z_D PER ADDED STRAND, hence for a connected complex the derivable total
exponent is V-2 (a 2-tree on V vertices has exactly V-2 triangles: the first triangle is the seed, each later vertex adds one). Triangles beyond V-2 close cycles and add no strand;
for them the Markov property is silent, the factor is an additional assumption.

## What counts as a derivation vs a restatement
- Derivation of P: P follows from the Markov property for EVERY complex in the table, i.e. n_t = V-2 (2-tree) always. Falsified if the fraction of 2-trees is small.
- Partial derivation: the strand-derived part (V-2)/n_e is derived; the closing part c = n_t-(V-2) is not. Report derived fraction (V-2)/n_t per A and bulk.
- Restatement: any argument that assigns z_D to a triangle that adds no strand.

## Predictions (before running)
1. Bulk FCC: n_t/n_e -> 4/3, (V-2)/n_e -> 1/6, derived fraction -> 1/8.
2. Fraction of nuclides with n_t = A-2 (2-tree-like) is below 10 percent of the 2542, and zero for A>=9.
3. Arm D (share z_D^((A-2)/n_e), derived part only) is much worse than N3 for A>=20: mean |error| larger by at least 10 points, because the share goes to 1 (over-binds).
4. Verdict: premise P not derived; the Markov property derives it only for 2-trees (A<=~6 here). Closing-triangle factor needs a skein/handle argument (open).

## Criteria
C1 derived fraction (V-2)/n_t reported per A band and bulk. C2 prediction 2 checked. C3 arm D vs N3 scored with the same assembly as PR 12316
(ladder arm LE, rows_cache.json, 30 dps mpmath, all shares mpf). C4 N3 reproduced: mean 3.4319 %, weighted 1.9745 %.
The derived claim is a conclusion about the structure of the trace, not a fit; no constant is tuned.
