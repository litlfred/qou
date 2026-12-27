---
# qou-r2xc
$schema: bean/1.0.0
title: 'The loop value forces the crossing, over every commutative ring'
status: completed
type: task
priority: medium
parent: qou-xp08
created_at: 2026-12-26T17:30:00Z
updated_at: 2026-12-26T17:30:00Z
---

Issue #20049, branch claude/bridge-a-any-ring. Follow-on of qou-kfcx. If delta^2 - 4 is not a zero divisor and the volume form is an eigenvector of the crossing, the crossing is a + b (cup-cap) with ab = 1 (no domain). Paper: thm:crossing-from-loop-value; for a chiral QOU also twist = a^3 and the endomorphisms of one and two strands. Lean compiles without sorry. Independent reading passed at 0855cec5bb; ratchets, preflight and KG check clean at 4335108cc2. Also repairs QOU/Core/TwistCharacterSign.lean (did not compile on main). Open: the owner's card for the PR.

2026-12-26: PR #20196 open, checks pass, head c78d78c813c5143829026bd2973f383ae5593958, labelled ready-to-merge. Owner card tap 22:14:05Z "Open all, merge when checks pass". Merge order #20196, #20209, #20249.

2026-12-27: PR #20196 merged.
