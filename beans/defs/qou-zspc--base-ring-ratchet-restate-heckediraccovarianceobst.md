---
# qou-zspc
title: 'Base-ring ratchet: restate HeckeDiracCovarianceObstructions over a ring where division is not needed'
status: todo
type: task
created_at: 2026-11-30T18:27:34Z
updated_at: 2026-11-30T18:27:34Z
parent: qou-s028
---

Post-merge QA after #10496 (merge 42452b18f2b): base-ring-audit --check flags QOU/Core/HeckeDiracCovarianceObstructions.lean NEW field-class 0->6, field-tactic 0->7. Division is needed by the c_q and photon-vertex lemmas; the F2/F5/F6 lemmas could go over CommRing. Follow-up PR; not a pre-merge gate. Related: qou-2k68.
