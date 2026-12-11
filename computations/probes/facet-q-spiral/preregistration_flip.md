# Preregistration: exact weights of the √3 flip mesh (bean qou-fvb0)

Written 2026-12-04 ~01:10Z, before `sqrt3_exact_weights.py` was run. Prior input: the 60-digit measurement and identified
closed form in `sqrt3_threshold_probe.out.txt` (PR #11171).

Setting: chiral q-tetrahedron, c12=c03=1, c13=c20=q, c10=c23=1/q; every facet refined at its q-barycentre (= orthocentre,
Lean kenPt_orthocentre); the six old edges flipped. Weights = half the sum of the cotangents of the two opposite angles.

Predictions:
F1. All 18 weights are r⁻¹·(rational function of q), r = √(q+1+q⁻¹), exactly (the nested roots √((q+1)(q²+1)) cancel).
F2. The 12 vertex–centre legs carry two values; the lower one for q ≥ 1 is (q+1)(1+q−q²)/(2q² r) exactly, the other its
    image under q ↦ q⁻¹. The 6 centre–centre edges are positive for every q > 0.
F3. Hence all weights are positive iff (1+q−q²)(1+q⁻¹−q⁻²) > 0 iff |q − q⁻¹| < 1.
F4 (literature link, reading): a weight is ≥ 0 iff its two opposite angles sum to ≤ π (local Delaunay), so the window is
    exactly the q-range where the flipped mesh is intrinsically Delaunay.
Fail: any residual against the 60-digit mesh values > 1e-50, or any centre–centre edge nonpositive for some q > 0.

## Outcome (appended after the run)

F1 holds. F2 and F3 fail: the 60-digit "measurement" they were written from came from a probe that swapped the two
leg weights of each √3 triangle. The exact weights are r⁻¹·{1, q^±1, q^±2}, so every weight is positive for every
q > 0. F4 holds with the window replaced by all q > 0. See `sqrt3_exact_weights.out.txt` and the corrected audit doc.
