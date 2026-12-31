---
# qou-b090
$schema: bean/1.0.0
title: 'ACCURACY §5.1 row 4: free-neutron Q_beta factor 1.023, stale classical/flow split'
status: todo
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:27Z
updated_at: 2026-12-31T23:05:00Z
parent: qou-10v9
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/13706 (#13706). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

## 2026-12-31 23:05Z — read against main 56f260f028 (session_01EucfRoPjLK5N2ghvXT4GRo, scorecard-audit lane; not claimed)

- **The stale split is gone from the page.** `ACCURACY.md`, its template and its generator no longer contain `1.3358` or the `0.7655` classical/flow split. Section 5.1 row 4 now states the R2 baseline `0.765090 MeV` against `0.7823 MeV` (`-2.20 %`), the gap `1.023` on Q and `1.0135` on m_n - m_p, and cites `QOU.Nuclear.NPSecondOrderObstructions` (all five single-scale R2 second-order classes fail). The commit that removed the split was not identified (shallow history).
- **The derivation the issue tracks is still open**, so neither this item nor issue #13706 is closed.
- **Label question found while reading.** Row 4 now presents "Pathway A1" (`QOU.StandardModel.NPTwoSectorPathwayA`, `np-two-sector-pathway-a.witness.json`) as Conditional and zero-fit, closing the split to +35.37 eV. The audit of 2026-12-17 (PR #15419) relabelled the Cottingham A1 rows Selected because A1 was the closest of five computed pathways. The new witness records `selection_status: uniquely_selected_by_structural_laws_zero_fit` and lists an obstruction for each of the other four (A2: Sachs radius lock; A3: double counting; B: lower bound and sign). Whether those obstructions were stated before the pathways were scored is not on record that I found; if not, this is elimination after the fact and the 12-17 label applies. Sent to the swarm manager as a question for the owner; nothing changed on the page.
