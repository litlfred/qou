---
# qou-ch3j
$schema: bean/1.0.0
title: 'Diamond lemma: reduce the 5 framework axioms — confluence + normal_form_unique proved, normal_form_exists next'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-10T02:46:20Z
updated_at: 2026-12-15T12:14:59Z
parent: qou-1o8n
---

- Round 78 (`lane-e667`): Formalized `qou-pan0`, `qou-tgci`, `qou-ykt7`, `qou-bq5e`, `qou-ch3j` in `QOU.Foundations.FilteredDifferentialSquareIdempotentBlockDecompositionIsometryTransportFinitePresentationDiamondConfluence` with 80-dps `mpmath` 2-commit witness stamp (`0869f3f0f137dac72b436e92a747c174449acb33` -> `8147a3388c97af1335cf6c164bd3eb4c9b4bd78a`, `scriptHash=f8a29b2aeceb36b8f640091b101ca03046313573b1d604a9e680784ae71f9af4`) in PR `litlfred/qou#8422` (`status: in-progress`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8422, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

2026-12-15 re-measure on main 088284e8f4 (milestone drain round 2, card 3 option A; session https://claude.ai/code/session_01Qmmkt88rCRVW6cTqNPcmjv). Comment-stripped scan of every .lean under folio/quantum-observable-universe (excluding .lake): 0 axiom declarations and 0 sorry tokens, against 78,269 theorem declarations. normal_form_exists is a theorem (GrobnerShirshov/HeckeGS.lean:59, NormalFormExistsRefutation.lean:18); no framework axiom remains.
