---
# qou-i53k
$schema: bean/1.0.0
title: 'Fix agreement (disagree): quaternion-conjugation-orientation (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:44:01Z
updated_at: 2026-12-07T23:44:01Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/quaternion-conjugation-orientation.qa.json.

Finding: disagree: lean.ref leftMul_star_flips (QuaternionConjugationOrientation.lean:101) proves item 4; items 2-3 in siblings; 'exchanges the two SU(2) factors of Spin(4)' (.md:3) formalised nowhere.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
