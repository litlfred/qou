---
# qou-6olr
$schema: bean/1.0.0
title: 'qou-modular: residues mod 31-bit primes, CRT, rational reconstruction, multi-modular driver, f64 interval'
status: in-progress
type: feature
priority: normal
tags:
    - compute
created_at: 2026-12-03T21:56:05Z
updated_at: 2026-12-03T22:09:54Z
parent: qou-2swo
---

Issue #11112. Skeleton landing with CRT + rational reconstruction + tests. Remaining: prime table generation, batched residue buffers in the GPU layout (u32), the stability-under-one-more-prime driver over Laurent polynomials in q (sample several q, interpolate), the interval made rigorous (outward rounding via next_up/next_down), a wasm test run.

2026-12-03: skeleton in PR #11114 (branch claude/project-thread-nw8u73). Stays open for the remaining items listed above.

2026-12-03 22:09Z: skeleton merged to main (PR #11114). Remaining items above still open.
