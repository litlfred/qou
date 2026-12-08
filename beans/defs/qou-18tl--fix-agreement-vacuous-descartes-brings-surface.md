---
# qou-18tl
$schema: bean/1.0.0
title: 'Fix agreement (vacuous): descartes (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:43:57Z
updated_at: 2026-12-07T23:43:57Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/descartes.qa.json.

Finding: vacuous: Archimedean.lean:47-50 'theorem descartes ... := ctx.claim_descartes_terminal X' returns the class field unchanged (docstring: 'Not derived here'); doc states the unrestricted category, not S5-equivariant.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
