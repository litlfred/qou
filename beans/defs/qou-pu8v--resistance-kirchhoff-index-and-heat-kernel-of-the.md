---
# qou-pu8v
$schema: bean/1.0.0
title: Resistance, Kirchhoff index and heat kernel of the Bring graph as a remark beside the discrete sunset
status: completed
type: task
priority: low
tags:
    - graph-theory
created_at: 2026-11-29T16:10:08Z
updated_at: 2026-12-14T23:45:45Z
parent: qou-tpzf
---

From the graph-theory analysis of 2026-11-29 (project file graph-theory-bring-2026-11-29/report.md). Rank 5. G of bring-discrete-sunset is the resistance kernel; Foster's theorem plus edge-transitivity gives R_edge = 29/60; Kirchhoff index 3761/14; heat trace 1+11e^-2t+5e^-4t+4e^-5t+5e^-6t+4e^-7t from the typed projectors.

## 2026-12-14 — reconciled: completed (milestone drain wave 2, batch B, qou-sfms)
Verified on main @ bef0c2941dd. Session https://claude.ai/code/session_01Qmmkt5rgZTGsBSSqJSYpHA.
Done on main: PR #11050 added `brings-surface/bring-heat-trace-remark.md` (rem:bring-heat-trace) beside prop:bring-discrete-sunset: heat trace from the typed spectrum, Green function as the resolvent, ζ_Δ(1), and the Kirchhoff index 3761/14 recovered from the spectrum; the resistance (Foster) part is in prop:bring-discrete-sunset itself. Lean `QOU/BringsSurface/BringHeatTrace.lean`.
