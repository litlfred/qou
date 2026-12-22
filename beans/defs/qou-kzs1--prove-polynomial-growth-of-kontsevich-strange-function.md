---
# qou-kzs1
$schema: bean/1.0.0
title: 'Prove the polynomial growth of Kontsevich''s strange function at roots of unity (named hypothesis KontsevichZagierPolyGrowth)'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - citation-lean
created_at: 2026-12-22T20:05:00Z
updated_at: 2026-12-22T20:34:20Z
parent: qou-pcit
---

`QOU.Knot.FiveTwoHorn.KontsevichZagierPolyGrowth` (lean/QOU/Transcendental/MassTheory/FiveTwoBoundaryStrange.lean) is Zagier's 2001 theorem kept as a named hypothesis: the sum over n < N of (ζ;ζ)_n at ζ = e^{2πi/N} grows at most polynomially in N. `innerF_boundary_poly` depends on it.

## Done when

The named hypothesis is a theorem (no sorry, no new axioms) and `innerF_boundary_poly` assumes only the open square-sum conjecture.

Claimed 2026-12-22 by thread "Prove cited information and knot results in Lean" (lane R5-N7). Route: the finite form of the strange identity at a root of unity, 2 K_N = -Σ_{k<N} e_k (3k - (3k+2) ζ^{2k+1}) with |e_k| = 1.

2026-12-22 20:35Z: proved, `kontsevichZagier_polyGrowth`: the value at exp(2 pi i/N) is at most 4 N^2 in absolute value. `innerF_boundary_poly` now assumes only the growth of the square-strange sum. Waits for the owner card named in qou-hlr1.

Merged to main in PR 17695.

2026-12-22: merged to main in PR 17695.
