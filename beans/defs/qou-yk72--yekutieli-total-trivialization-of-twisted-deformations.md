---
# qou-yk72
$schema: bean/1.0.0
title: 'Yekutieli, Theorem 7.2 and Corollary 7.5: twisted deformations are trivial when H^1 and H^2 of the structure sheaf vanish'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T01:00:00Z
updated_at: 2026-12-27T01:00:00Z
parent: qou-nalu
---

Cited results `arxiv-0905.0488v5#theorem:7.2` and `#corollary:7.5`, cited by `prop:global-gluing`. Main has the smooth case, on covers with a partition of unity (qou-dm62, qou-glgn, both completed). It does not have the statement of the source: a space with enough acyclic open sets, and only H^2(U, O) = 0 or H^1(U, O) = 0 assumed. The plan is to use the gerbes of `MathlibExt/FibredGerbe` and an acyclic cover.

Held by "Prove cited quantum-group results in Lean" (lane R5-N1), session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ.

## Done when
- [ ] Lean theorems state both results in the form of the source, with no `sorry` and no new axioms.
- [ ] The cited-result audit reports both as proved.
