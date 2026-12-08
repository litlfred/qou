---
# qou-gvuu
$schema: bean/1.0.0
title: 'Constructive 8: fence fluid-dynamics (q-NS) as analytic chapter or q-difference lattice'
status: completed
type: task
priority: low
tags:
    - constructive
created_at: 2026-11-27T14:50:14Z
updated_at: 2026-12-05T10:10:00Z
parent: qou-dk7p
---

Doc item 8. 45 files. Options 8.1 Jackson q-difference lattice; 8.2 formal solutions; 8.3 mark analytic, outside core (recommended).


## 2026-12-03 — measured (PR #10918, docs/audits/2026-12-03-dk7p-volume-baseRing-triage.md)
75 Lean files under QOU/FluidDynamics, 18 under QOU/Transcendental/FluidDynamics; 0 of the 75 use an analytic API (boundary audit), 39 still mention ℝ (order/division only). So 8.3 is in place for Lean. Options: (1) record 8.3 as done, ℝ files join the w4la drain (recommended); (2) 8.2 formal-series solutions (large); (3) 8.1 Jackson lattice (largest, changes the model). Waits on the owner.

## 2026-12-05 — completed on owner card ("Record both as done", 10:06Z, thread "Strangle the analytic and transcendental epic")
Option 8.3 is the recorded final shape for Lean: 0 of 75 QOU/FluidDynamics files use an analytic API. The 39 files that still mention ℝ (order/division only) stay tracked in qou-w4la (base-ring drain). 8.1/8.2 not pursued. Ruling recorded in docs/coordination/owner-rulings.md (PR #11783).
