---
# qou-yd0p
$schema: bean/1.0.0
title: 'GAP: cohomological_embedding sets rank 5 by rfl against proved rank <= 4'
status: completed
type: task
priority: normal
created_at: 2026-12-04T07:53:55Z
updated_at: 2026-12-14T23:49:46Z
parent: qou-uwyf
---

brings-surface/cohomological-embedding.lean spanning_rank := 5; TorusEvaluationBlockRank.lean (257f1b446) proves rank <= 4 and != 5 under the support pattern. prop:cohomological-embedding (iii) false as stated; demotion needs owner consent. Report B.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main @ba19585. Corrected on 2026-12-04 by owner card: folio/quantum-observable-universe/brings-surface/cohomological-embedding.lean replaces spanning_rank := 5 with the field rank_le_four (any block-supported 6x5 evaluation matrix has rank <= 4 over every field), item (iii) of the .md states the rank-at-most-4 bound and non-spanning, and the narrative-Lean agreement re-review of 2026-12-14 (agent:agreement-rereview-14397) passes.
