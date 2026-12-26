---
# qou-r2xc
$schema: bean/1.0.0
title: 'The loop value forces the crossing, over every commutative ring'
status: in-progress
type: task
priority: medium
parent: qou-xp08
created_at: 2026-12-26T17:30:00Z
updated_at: 2026-12-26T17:30:00Z
---

Issue #20049, branch claude/bridge-a-any-ring. Follow-on of qou-kfcx. If delta^2 - 4 is not a zero divisor and the volume form is an eigenvector of the crossing, the crossing is a + b (cup-cap) with ab = 1 (no domain). Paper: thm:crossing-from-loop-value; for a chiral QOU also twist = a^3 and the endomorphisms of one and two strands. Lean compiles without sorry. Independent reading passed at 0855cec5bb; ratchets, preflight and KG check clean at 4335108cc2. Also repairs QOU/Core/TwistCharacterSign.lean (did not compile on main). Open: the owner's card for the PR.
