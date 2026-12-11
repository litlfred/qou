---
# qou-136p
$schema: bean/1.0.0
title: 'Fix agreement (disagree): photon-filtration-depth-bounds (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:44:00Z
updated_at: 2026-12-07T23:44:00Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/photon-filtration-depth-bounds.qa.json.

Finding: disagree: depth_lower_bound (PhotonStoppingDepth.lean:62) proves an abstract lower bound with the Iwahori-Matsumoto facts as hypotheses; the upper bound n^2/4 is not formalised (.ts caveat admits it).

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
