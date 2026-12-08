---
# qou-1tls
$schema: bean/1.0.0
title: 'qou-5r17 remainder: 129 of 134 derivation-claim candidates still unjudged'
status: completed
type: task
priority: normal
created_at: 2026-08-15T00:45:19Z
updated_at: 2026-08-15T23:08:03Z
parent: qou-pq8k
---

Claimed 2026-08-15 by claude/agent-discussions-queue-gibk4e (session qou-pq8k). Dispatched to a background agent; work lands in a worktree and is integrated onto the session branch by the parent.

COMPLETED 2026-08-15 (PR #5164). 134 candidates judged (denominator reconciled via derivation_claim_audit.py, not the grep); 5 findings, all fixed; ~129 legitimate. Three findings share one root cause: the chi(A)=-6 / g=4 branch-point count. Sidecars for the 5 touched blocks refreshed (d0342f5b); agent-level qa criteria remain queued [needs-agent]. NOTE the parent producer records only tier-1+tier-2, so 55 of 134 candidates have no durable record — judged in-memory here. Opened qou-wcff for the Lean-side definitional-tautology recall gap.
