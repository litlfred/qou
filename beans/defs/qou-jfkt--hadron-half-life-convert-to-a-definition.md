---
# qou-jfkt
$schema: bean/1.0.0
title: 'hadron-half-life: convert to a definition'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:52Z
updated_at: 2026-12-22T09:45:32Z
parent: qou-uisz
---

prop:hadron-half-life is a model formula for Γ_β with f(Q) (Sargent, empirical), c_em, strand charges and the projection E as inputs; the statement now says so. Convert to definition() with label def:hadron-half-life (renamedFrom the prop label), turn prf:hadron-half-life into a remark, and update the ~10 blocks and 5 Lean comment refs naming prop:hadron-half-life.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Re-measured on main 2ac0bf9141. nuclear-interactions/hadron-half-life.ts is `export default definition({ label: "def:hadron-half-life"` with `renamedFrom: ["prop:hadron-half-life"]`, and the computed content sits in rem:hadron-half-life-derivation. Two old-label mentions remain (a docstring in WeakVertexT35TraceClosedForm.lean:9 and hadron-half-life-comparison.md:14); renamedFrom resolves them, and they are swept with this lane's next prose PR.
