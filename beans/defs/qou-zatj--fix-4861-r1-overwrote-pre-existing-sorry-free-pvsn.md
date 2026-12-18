---
# qou-zatj
$schema: bean/1.0.0
title: 'FIX #4861: R1 overwrote pre-existing sorry-free PvsNPBoundary siblings (2e7abbd47, Jul18) — refs were NOT dangling. Rebuild #4861 on current main: drop R1, keep R2+Tier2, correct ledger'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-09T11:51:16Z
updated_at: 2026-12-15T12:16:07Z
parent: qou-6qbv
---

## Round 89 Formalization (`litlfred/qou#8474`)
- Formalized in `QOU.Foundations.AxiomDischargedScopeUnencodedCarrierFilterDownstreamInstanceBindingDeLaunderedEnrichmentSiblingPreservationRebuild` (`folio/quantum-observable-universe/lean/QOU/Foundations/AxiomDischargedScopeUnencodedCarrierFilterDownstreamInstanceBindingDeLaunderedEnrichmentSiblingPreservationRebuild.lean`).
- 80-dps `mpmath` probe & 2-commit witness (`849ef0b15f72606c848eb897a5fda003d289f504` -> `2fff5cb2db76633d952c403baec2a6519c2cf61d`, `scriptHash = scriptSha256 = 2a824ebc8929957fb1b4acfb6fc295d57631c4e806a1217ab45cd79c79b1902b`).
- PR: https://github.com/litlfred/qou/pull/8474



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

2026-12-15 re-check on main 088284e8f4 (milestone drain round 2): PR #4861 was rebuilt as asked and merged 2026-08-09 under the title 'consolidate: P≠NP rigor prose (R2) + Skein-trichotomy cross-refs (Tier2)', so R1 was dropped. The PvsNPBoundary siblings computational-boundary.lean and polynomial-observable-subcategory.lean are on main, and the corpus has 0 sorry. Session https://claude.ai/code/session_01Qmmkt88rCRVW6cTqNPcmjv
