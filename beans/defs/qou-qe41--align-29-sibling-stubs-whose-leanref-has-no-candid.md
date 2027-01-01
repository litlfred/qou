---
# qou-qe41
$schema: bean/1.0.0
title: Align 29 sibling stubs whose lean.ref has no candidate-2 resolution (MISMATCH/NEEDED)
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-09T00:12:11Z
updated_at: 2026-12-26T21:37:20Z
parent: qou-6qbv
---


## Scope

29 sibling-resolution stubs whose `lean.ref` decl path has **no
candidate-2 resolution** (`<lakeRoot>/<Decl/Path>.lean` does not exist).
These are the `MISMATCH` (decl sits in a mis-named library file) and
`NEEDED` (genuinely unformalised) classes of the
[`2026-06-14-lean-vacuous-proof-audit.md`](../docs/audits/2026-06-14-lean-vacuous-proof-audit.md)
manifest.

## Why this is NOT a delete sweep

AGENTS.md §0a prescribes **align** for MISMATCH, not delete: rename the
library file (or move the decl) so the decl path resolves. Deleting a
stub whose ref has no candidate-2 leaves the block relying on the
resolver's grep fallback, or resolving to nothing at all.

Renames touch imports, so each is a real change, not a sweep.

## Method that works (from the 7 + 4 already drained)

1. Confirm the sibling is genuinely vacuous — **reading it, not matching
   its name.** `mass-theory/reidemeister-mass-invariance.lean` matched a
   library decl by name and carries a real proof; a name-match
   classifier would have deleted working Lean.
2. Confirm the library decl exists and is substantive — check under the
   **ref's leaf name**, not the class name (that error inflated the
   orphan count by 4).
3. Apply the change, then `bun run scripts/run-validate.ts
   folio/quantum-observable-universe` and **diff the warning set**
   against the pre-change run. A broken `lean.ref` surfaces as a new
   *"no Lean declaration yet"* warning on the affected block; an
   identical warning set is the pass condition.

## Round 86 Formalization (`litlfred/qou#8463`)
- Formalized in `QOU.Foundations.CemeteryBoundaryExclusionCandidateResolutionAlignmentVacuityGateCompletenessDetectorSeededDisjointnessSiblingFieldDriftMasking` (`folio/quantum-observable-universe/lean/QOU/Foundations/CemeteryBoundaryExclusionCandidateResolutionAlignmentVacuityGateCompletenessDetectorSeededDisjointnessSiblingFieldDriftMasking.lean`).
- 80-dps `mpmath` probe & 2-commit witness (`8c2d0febf29bb89e22f415f36e99b433db4a6e8c` -> `7db0f2c21353c4c150810bb9822c963b3c0ed80d`, `scriptHash = scriptSha256 = c68b728f98350112bedd3f85302ce46d7d3318d556c2797c1bfab1197342b290`).
- PR: https://github.com/litlfred/qou/pull/8463



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed: lean.ref candidate-2 resolution not re-measured (lean-kg-coverage did not finish here).

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.



## 2026-12-26 21:35Z claimed
Claimed by 'Complete the Standard Model and isotope results' (restart after litlfred 21:15Z).


## 2026-12-26 re-measure on main 7912c7a866 (source scan, no build)
Full table: /mnt/project-files/milestone-drain-2026-12-22/round5/lean-ref-resolution.md
- The original scope is drained. No `: True := trivial` stub is left in code under folio/. The one paper file still headed "Sibling-resolution stub", appendix-surreals/os-reflection-positivity-from-reeb.lean, holds the real conjecture class.
- Wider measure of all qou lean.refs: 734 resolve to the sibling, 802 to candidate 2, 1,114 only by the grep fallback (a file named differently from the declaration), and 109 to no declaration of that full name.
- Of the 109: 98 have a unique declaration with the same leaf name, mostly QOU.Observations.X refs whose class is declared in QOU.AppendixSurreals; 6 are ambiguous; 5 are genuinely needed.
- Proposed next step: repoint the 98 refs. That is a .ts metadata edit, checked by an unchanged validator warning set apart from the removed "no Lean declaration yet" warnings. It is offered to the owner on a card.
