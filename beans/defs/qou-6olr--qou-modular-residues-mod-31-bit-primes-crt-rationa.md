---
# qou-6olr
$schema: bean/1.0.0
title: 'qou-modular: residues mod 31-bit primes, CRT, rational reconstruction, multi-modular driver, f64 interval'
status: completed
type: feature
priority: normal
tags:
    - compute
created_at: 2026-12-03T21:56:05Z
updated_at: 2026-12-22T17:30:27Z
parent: qou-2swo
---

Issue #11112. Skeleton landing with CRT + rational reconstruction + tests. Remaining: prime table generation, batched residue buffers in the GPU layout (u32), the stability-under-one-more-prime driver over Laurent polynomials in q (sample several q, interpolate), the interval made rigorous (outward rounding via next_up/next_down), a wasm test run.

2026-12-03: skeleton in PR #11114 (branch claude/project-thread-nw8u73). Stays open for the remaining items listed above.

2026-12-03 22:09Z: skeleton merged to main (PR #11114). Remaining items above still open.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed (thread "Clear stalled milestone items, part 2", https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek)
Remaining items: prime table generation, batched u32 residue layout, Laurent-polynomial driver, rigorous interval, wasm test run.

2026-12-22: Laurent lifting, prime generation, residue batches, rigorous intervals and the wasm test run are in PR #17398 (issue #17397).

## 2026-12-22 completed
PR #17398 merged (03006d86ce): prime generation, u32 residue batches, Laurent lifting, rigorous intervals, wasm test run. All remaining items above are on main.
