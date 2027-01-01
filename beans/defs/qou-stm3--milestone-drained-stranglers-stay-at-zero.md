---
# qou-stm3
$schema: bean/1.0.0
title: 'Milestone: drained stranglers stay at zero (boundary, MathlibExt namespace, divided powers, AME2020)'
status: completed
type: epic
priority: medium
tags:
    - strangler
created_at: 2026-12-11T14:50:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-stm0
---

Front of qou-stm0 for the gates that already reached zero. Measured on main 08df7223c55 (2026-12-11):
- transcendental-boundary-audit: 0 outside the boundary (baseline 0), strict. Closed by #11291 (epic qou-dk7p).
- mathlibext-namespace-audit: 0 MathlibExt files with a QOU namespace (321 → 0, Dec 5), strict.
- divided-power-survey: 0 files in baseline scope, strict. Fix pattern #11519.
- ame2020-single-source: 0 typed AME values (218 names computed from the AME2020 file); lean-qa row is WARN only.

Exit criteria:
1. Each gate stays at 0 on main; a crossing blocks in the merge queue (strangler-ratchet-diff.py).
2. The authoring rule for each is in a skill (qou-lean-rules, strangler-guard, formalizer) so new work does not cross.
3. Proposal: promote the ame2020-single-source row from warn to strict once compute agrees; needs the owner's tap.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Milestone demoted to an epic under qou-stm0; children unchanged.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `completed` (preserved/merged into `qou-stm0`). All four drained stranglers (`transcendental-boundary-audit`, `mathlibext-namespace-audit`, `divided-power-survey`, `ame2020-single-source`) reached 0 and are enforced by `strangler-ratchet-diff.py`; note preserved in `qou-stm0`.
