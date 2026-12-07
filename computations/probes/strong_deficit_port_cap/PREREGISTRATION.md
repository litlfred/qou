# Preregistration: port count in the strong-part cap (2026-12-04)

Written before any run of `strong_deficit_port_cap_probe.py`. Bean `qou-h1e0`.

## Question

The production strong part caps each vertex at `cap_v = min(1, P/deg(v))` with `P = 3`
(nTait, proper 3-edge-colouring). In the bulk (deg 12) this keeps about 1.47 of 4.7 edges
per nucleon. Does the error isolate to this cap?

## Readings tested (a labelled family, none adopted)

| P | source | blind? |
|---|---|---|
| 3 | production (nTait 3-edge-colouring) | baseline |
| 4 | up-tetrahedra per FCC site (2026-12-02 review P2) | **NOT blind**: the needed bulk ratio ~1.30 was seen before naming 4 |
| 6 | "6 strand ports" (2026-12-02 review P2) | blind |

## Predictions (written before the run)

- P=6: the bulk strong part roughly doubles; the mean binding error overshoots badly (> 40 %).
- P=4: bulk strong part about x1.33, near the needed x1.30; the mean error drops well below 29.7 %.
  Because P=4 was named after seeing the ratio, a good P=4 result is NOT evidence for P=4.
- Whatever P: the residual that is left keeps the asymmetry shape (about half a_A missing).

## Rule

Report all three with the corpus Coulomb. Choosing a P is an owner call; nothing is wired.

## Addendum (2026-12-04, before running): the corpus edge-cap rule

`prop:ckm-web-port-cap-and-mode-sum` (sl_3 (3,3)-web, 6 ports, one conjugate strand pair per
bond) bounds the edge weight by the ARITHMETIC mean `(cap_i + cap_j)/2`; production uses the
geometric mean `sqrt(cap_i cap_j)` (≤ arithmetic). Reading tested: P = 3 with the arithmetic mean
on edges (faces, tets and hinges unchanged). Prediction: bulk unchanged (equal caps), surface
edges gain, so heavy nuclei improve by a few percent and light nuclei get MORE overbound.

## Addendum (2026-12-04 16:45Z, before running): the min rule (thread "Test the nuclear binding conjectures")

Owner asked for the impact of moving every simplex weight (edges, faces, tetrahedra, hinges) from the
geometric mean of the vertex caps to their minimum, the per-nucleon-budget rule proved maximal in
`QOU/Nuclear/NuclearBindingConjectures.lean` (`min_rule_budget`, `min_rule_maximal`). P = 3 unchanged.

Predictions (written before the run):
- Bulk simplices (all degree 12) unchanged; only simplices with a lower-degree vertex lose weight.
  A ≤ 4 unchanged (every cap is 1).
- Strong part falls by roughly the edge-sum ratio measured on the clusters (8–14 %), more at small A.
- Production already under-binds on the strong side, so the mean binding error rises; the reading is
  reported, not adopted, and the choice stays the owner's (card in the thread).
