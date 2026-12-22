---
# qou-sdx0
$schema: bean/1.0.0
title: 'Milestone: exact forms everywhere — strangle non-exact saddle locations and all non-exact compute'
status: todo
type: epic
priority: high
tags:
    - saddle-exactness
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-22T09:31:06Z
parent: qou-stm0
---

Owner, 2026-12-04 18:50Z (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMXikR6ik4sopc4Cf2PwYEk6), verbatim: "do we have exact forms for locaiton of saddle points? if not that's a bean.... need audit/strangulation milestone for non-exact forms"; 18:52Z: "and anything new comes in gets a QA for non-excat forms." "(treat like transcental/divded powers/analyic/etc...)".

Exact = closed form over Q, Q(zeta), rational multiples of pi, radicals, or a named root of an explicit Z-polynomial with a root selector, with the critical equation proved there.

Audit: docs/audits/2026-12-04-saddle-exactness-audit.md. Ratchet: scripts/saddle-exactness-audit.py --check (baseline scripts/saddle-exactness-baseline.json, exclusions scripts/saddle-exactness-exclusions.json; strict lean-qa row `saddle-exactness`, warn row `saddle-exactness-prose` for paper + compute). Count at introduction: lean 42 files / 89 hits, paper 8 / 8, compute 82 / 214. Drains only.

Children: qou-sdx1 (5_2 saddle-offset zero), qou-sdx2 (5_2 saddle-pair collision), qou-sdx3 (nine-strand beta saddle), qou-sdx4 (lepton-bundle Nahm saddles), qou-sdx5 (exposition + compute drain). Sits beside the stability epic qou-5vkl.

Widened 2026-12-04 18:59Z by the owner (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMHCkk8SU6y6hK5v4w3iqgBm), verbatim: "strangle on non0exact is not just saddles, all comptue". Second ratchet scripts/nonexact-compute-audit.py --check (strict lean-qa row `nonexact-compute`; baseline scripts/nonexact-compute-baseline.json): python 2505 files / 5810 hits, rust 88 / 1534, lean Float 2 / 12. Cluster children: qou-sdx6 (production qou-mass + hecke-engine), qou-sdx7 (typed-in literals), qou-sdx8 (root finders, fits, PSLQ), qou-sdx9 (quadrature, truncation), qou-sdx10 (mp.dps precision), qou-sdx11 (Lean Float).

2026-12-04: qou-sdx2 done on PR 11456 (cos φ₀ = (3 − (5+4√2)√(8√2−11))/4, FiveTwoCollisionExact.lean).

2026-12-11 count (main 08df7223c55): nonexact-compute python 2371 files / 4682 hits, rust 85 / 1314, lean 0 (green, 3 drained, rebaseline due); saddle-exactness lean 6 files, compute 82 and paper 8 (warn). Parent umbrella: qou-stm0.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Milestone demoted to an epic under qou-stm0; children unchanged.
