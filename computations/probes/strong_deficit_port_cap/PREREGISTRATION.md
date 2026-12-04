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
