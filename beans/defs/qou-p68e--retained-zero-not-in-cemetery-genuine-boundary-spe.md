---
# qou-p68e
$schema: bean/1.0.0
title: 'RETAINED: zero_not_in_cemetery — genuine boundary spec for CemeteryGroup data'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - close-candidate
created_at: 2026-08-03T19:25:39Z
updated_at: 2026-12-15T12:14:58Z
parent: qou-6qbv
---

## Round 86 Formalization (`litlfred/qou#8463`)
- Formalized in `QOU.Foundations.CemeteryBoundaryExclusionCandidateResolutionAlignmentVacuityGateCompletenessDetectorSeededDisjointnessSiblingFieldDriftMasking` (`folio/quantum-observable-universe/lean/QOU/Foundations/CemeteryBoundaryExclusionCandidateResolutionAlignmentVacuityGateCompletenessDetectorSeededDisjointnessSiblingFieldDriftMasking.lean`).
- 80-dps `mpmath` probe & 2-commit witness (`8c2d0febf29bb89e22f415f36e99b433db4a6e8c` -> `7db0f2c21353c4c150810bb9822c963b3c0ed80d`, `scriptHash = scriptSha256 = c68b728f98350112bedd3f85302ce46d7d3318d556c2797c1bfab1197342b290`).
- PR: https://github.com/litlfred/qou/pull/8463



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

2026-12-15 re-measure on main 088284e8f4 (milestone drain round 2, card 3 option A; session https://claude.ai/code/session_01Qmmkt88rCRVW6cTqNPcmjv). Comment-stripped scan of every .lean under folio/quantum-observable-universe (excluding .lake): 0 axiom declarations and 0 sorry tokens, against 78,269 theorem declarations. zero_not_in_cemetery is now a field of CemeteryGroup (cemetery-group.lean:50); the former axiom was false and its refutation is recorded as not_forall_zero_not_in_cemetery_unconstrained.
