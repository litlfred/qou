---
# qou-nq50
$schema: bean/1.0.0
title: "N50: The Nilsson $l^2$ coefficient $D_N = \\tfrac{11}{500}$ (in units of $\\hbar\\omega_0$) of the production…"
status: completed
type: task
priority: normal
tags:
    - named-choices
    - decision-log
created_at: 2026-12-11T16:30:00Z
updated_at: 2026-12-22T11:00:00Z
parent: qou-nt14
blocked_by:
    - qou-nq47
---

Open question DR-1112 in the decision log (decisions/records/DR-1112.json): can named choice N50 be derived, merged or retired, or must it stay a choice?

Register row: folio/quantum-observable-universe/introduction/intro-named-choices.md (group "Production nuclear arm (selected constants)"). Rests on: N47. Changing or retiring the choice needs the owner's card.

## 2026-12-22 — claimed (drain round 4; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)

Completed (re-measured on main 2ac0bf91411): N50 is retired. Its decision record DR-1112 is `status: closed` with the statement "N50: Derived from N43 clauses (b) and (d) (eliminating the rounded literature fit 11/500)", the register lists N50 among the retired IDs, and the producer uses `d_nilsson_unit = (q0 - one) / (four * (q0 ** 2))` (commit b86e500629a; owner-approved drain DR-1153, commit 7100f93137a).
