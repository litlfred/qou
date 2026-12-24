---
# qou-si72
$schema: bean/1.0.0
title: 'Meta: why did vacuity/one-voice QA miss the ∃q,True stub + axiomatization status-leaks'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-07T21:28:09Z
updated_at: 2026-12-21T22:46:00Z
parent: qou-6qbv
---

## Round 86 Formalization (`litlfred/qou#8463`)
- Formalized in `QOU.Foundations.CemeteryBoundaryExclusionCandidateResolutionAlignmentVacuityGateCompletenessDetectorSeededDisjointnessSiblingFieldDriftMasking` (`folio/quantum-observable-universe/lean/QOU/Foundations/CemeteryBoundaryExclusionCandidateResolutionAlignmentVacuityGateCompletenessDetectorSeededDisjointnessSiblingFieldDriftMasking.lean`).
- 80-dps `mpmath` probe & 2-commit witness (`8c2d0febf29bb89e22f415f36e99b433db4a6e8c` -> `7db0f2c21353c4c150810bb9822c963b3c0ed80d`, `scriptHash = scriptSha256 = c68b728f98350112bedd3f85302ce46d7d3318d556c2797c1bfab1197342b290`).
- PR: https://github.com/litlfred/qou/pull/8463



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed: a meta process question. Static scans now report 0 vacuous existentials and 0 whole-slot tautologies, but no new detector for the ∃q,True shape exists beyond those.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

## 2026-12-21: detector gap found and fixed in PR #16975 (backlog lane 3, https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)
The `exists x, True` detector existed (`exists-true-tautology` in lean-vacuity-axiom-audit.ts) but missed multi-line conclusions, a leading forall, and conjunctions. PR #16975 closes that; three theorems on main now flagged, verdicts in the review ledger. Close when it merges. Left over: restating those three theorems (Lean change, owner's call).

## 2026-12-21: PR #16975 merged, closed
Not done here: restating the three flagged theorems (Lean change, owner's call).
