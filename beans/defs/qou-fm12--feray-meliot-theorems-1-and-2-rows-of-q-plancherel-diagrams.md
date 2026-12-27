---
# qou-fm12
$schema: bean/1.0.0
title: 'Feray-Meliot Theorems 1 and 2: law of large numbers and central limit theorem for the rows of q-Plancherel diagrams'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T03:10:00Z
updated_at: 2026-12-27T07:10:00Z
parent: qou-sfms
---

Claims arxiv-1001.2180v2#theorem:1 and #theorem:2, cited in observations/q-plancherel-row-law.md.
On main: `QOU.QPlancherelRowLaw.prob_row_le` gives the rate behind Theorem 1. Theorem 2 has no Lean yet.

## Done when

- Theorem 1 is stated in the form of the source and carries its claim id.
- Theorem 2: the finite-dimensional laws of the rescaled rows converge to the Gaussian laws of the source.
- The cited-result audit lists both as proved.

2026-12-27: Theorem 2 is already on main: `QOU.QPlancherelProcess.tendsto_jointLaw` (QOU/Transcendental/Probability/QPlancherelJointLimit.lean), merged by another thread, without the claim id. Left: Theorem 1 in the form of the source, the two claim ids and the library entries.

2026-12-27: Theorem 1 is proved in the form of the source over every archimedean ordered commutative ring with unit q-integers (`QOU.QPlancherelRowLaw.feray_meliot_theorem_1`); both claim ids and library entries are on the local branch `claude/cited-results-feray-meliot-wenzl`, patch in /mnt/project-files/cited-results/feray-meliot/. The same branch proves wenzl1988#remark:1 (`QOU.WenzlPath.remark_1`). Waiting for the checks and an owner card.

2026-12-27 02:55Z: owner card tap 02:48:54Z "Open it, merge when checks pass". PR #20375 opened at head 97b86e5cc3 (DR-3379). KG-UPDATE pass; strangler ratchets and paper preflight still running.

2026-12-27 03:05Z: PR #20375: 16 strangler ratchets clean, paper preflight pass, KG-UPDATE pass; labelled ready-to-merge.

2026-12-27: PR #20375 merged (418f456c96); audit on main 9e9172ede1 lists `arxiv-1001.2180v2#theorem:1` and `#theorem:2` as proved. Closed.
