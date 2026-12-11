# Per-dimension port budget (oriented-cycle cell weight), h1e0 — preregistered 2026-12-05 before scoring

Diagnostic only (scope a); nothing wired. Prior negatives read first: face-cap switch collapses to W6
(`PREREGISTRATION_FACE.md`); uniform P in {3,4,6} (strong_deficit_port_cap); port-count Q2 fail (PR 11863).

## Premise (corpus Lean, no data)
`BondPortNeutrality.lean`: a single strand per bond is neutral inside oriented cycles and fails when the node
set is K2 (edge) and K4 (tetrahedron), succeeds for K3 and K5. So the port budget P_k of a k-vertex cell
(k=2 edge/hinge, k=3 triangle, k=4 tetrahedron) is 3 where one strand per bond cannot be neutral
(edge as conjugate pair, tetrahedron) and 6 for the triangle (cyclic tournament).

## Primary rule (single, fixed now): (P_edge, P_tri, P_tet) = (3, 6, 3)
Everything else in the production evaluator unchanged (cap_q = min(1, P_k/deg) product over the cell's vertices).
Rows A >= 5, corpus Coulomb, as in strong_deficit_port_cap_probe.

## Judgement (fixed now)
PASS iff overall mean |error| < production (all 3) AND < W6-edge-only (7.94 %) AND the 5-16 band error
< W6's 46.5 %. Otherwise FAIL. The other seven combinations in {3,6}^3 are run as diagnostic and are NOT
eligible to pass; selecting one of them after seeing numbers is selection against the target.

## Result (`python3 -I cellcap_probe.py`, 36 s, output `cellcap.out.txt`; A >= 5, mean |error| %)
Control: (3,3,3) reproduces production, 29.99 %. Primary (3,6,3): **20.57 %** overall (5-16: 44.97; 17-56: 20.38).
Judgement: **FAIL** (not below W6 7.94 %, light band 44.97 vs W6 46.5 passes only that one clause).
Diagnostic (not eligible): (6,3,3) 10.55 (edge-only budget, hinges also 6; W6 7.94 differs because W6 leaves
hinges at 3); (3,3,6) 18.23; (6,6,6) 71.90; (3,6,6) 32.50; (6,3,6) 22.45; (6,6,3) 59.97.
Reading: all of the improvement over production sits in the EDGE budget (P_edge = 6 rows are the low ones);
the triangle budget 6 makes things worse (3,3,3)->(3,6,3) is not better in the 57-400 bands... overall
29.99 -> 20.57 but (3,3,3)->(6,3,3) reaches 10.55. The Lean-derived edge value P_edge = 3 is exactly the
setting that leaves the deficit, so the valence rule (edge = conjugate pair) and the data pull opposite ways
at the edge. The oriented-cycle weight, if it exists, is not a per-dimension port budget. Scope (a). Nothing wired.
