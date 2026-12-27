---
# qou-tcat
$schema: bean/1.0.0
title: "Tait bond cap attained for every number of vertices"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T20:35:00Z
updated_at: 2026-12-27T20:35:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7).

- `prop:tait-cap-upper-bound`: attainment is proved for 1 <= A <= 12 by twelve finite checks only, and lean.ref names part 1. New: for every A, by adding a disjoint K_4 (nTait (A+4) = nTait A + 6 for A >= 4) to the sizes 4..7; one theorem with both parts, `ToricConicOpt.TaitCapBound.tait_cap`.

## Done when
- [x] Lean.
- [ ] Page and proof; second reading; owner card.

2026-12-27: widened to six pages (issue #21014): also prop:hecke-crossing-stochastic-tick, prop:stochastic-carrier-obstructions, prop:crossing-changes-on-two-strand-ladder, prop:discrete-self-similarity-factors, prop:bring-length-spectrum-traces. Lean and pages done, standard axioms; head 0356e9a0f98a614d2b101b72eadd490ffbde9757 on claude/project-thread-g0novz. Card and second reading asked.
