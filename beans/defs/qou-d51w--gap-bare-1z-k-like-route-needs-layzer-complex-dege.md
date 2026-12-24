---
# qou-d51w
$schema: bean/1.0.0
title: 'GAP: bare 1/Z K-like route needs Layzer-complex degenerate PT (3d degenerate with 3s3p core)'
status: todo
type: task
priority: normal
created_at: 2026-12-19T15:17:54Z
updated_at: 2026-12-22T11:20:22Z
parent: qou-0uga
---

Bare-hydrogen 1/Z (Layzer) route for K-like ions: hydrogenic 3d is degenerate with the 3s/3p core shell at zeroth order, so non-degenerate RS PT has zero denominators. Needs degenerate (Layzer-complex) PT: diagonalise the n=3 complex at first order. Not attempted in PR 15783 screened_one_valence; the screened V^{N-1} HF start (same PR) lifts the degeneracy (K 3d min denominator ~0.97 Ha) and gives K 3d -1.39% at second order. Done when: bare K-like 4s/4p/3d third-order numbers exist with the complex treated degenerately, or a proof it cannot converge. Thread: Build a screened start for neutral atoms.
