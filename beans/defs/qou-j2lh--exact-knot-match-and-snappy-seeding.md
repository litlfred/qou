---
# qou-j2lh
$schema: bean/1.0.0
title: 'Exact knot matching in intermediate_knot_detection; exact or verified shapes in snappy_cusp_seeding'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T18:00:00Z
updated_at: 2026-12-22T18:11:12Z
parent: qou-n72n
---

- `computations/intermediate_knot_detection.py` lines 69-137: nearest reference knot by float cosine similarity (`np.linalg.norm` x1080, `argmin`). The output is a label, but a float near-tie could flip it. Exact route: compare squared cosines as Fractions (or in Q(q) at the pinned q) and record the margin.
- `computations/snappy_cusp_seeding.py`: not run in the triage (`snappy` not installed). Exact route: SnapPy verified shapes (interval Newton) or exact shape fields; to be confirmed by a runtime count once snappy is available.

## Done when

The knot match is decided exactly with a recorded margin, and snappy_cusp_seeding is counted and moved to verified or exact shapes.

Found by the qou-zxm2 runtime call count (2026-12-11, main 143504f39); see qou-zxm2 for the method.

## Progress (2026-12-11, PR 13585)

intermediate_knot_detection: the knot label is certified. NFs are built in mpmath iv at 400 dps around the pin's exact q, and the winner's margin interval must exclude 0. All labels are unchanged; the smallest margin is 2.8e-4. Exact rationals do not finish for Ca-40. snappy_cusp_seeding is still open (snappy not installed in the cloud container).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22: shapes proved exactly (PR #17401)
snappy_cusp_seeding: the shapes of m004, m003 and L6a4 are proved exact in Q(sqrt(-3)) and Q(i) from the edge and cusp equations, orientation and angle sums; pairing in mpmath; all old distances agree to 1e-15. Complete when #17401 merges.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)

2026-12-22T18:07Z: done, PR #17401 merged (60552c08fd).
