---
# qou-nq54
$schema: bean/1.0.0
title: "N54: The pair-preformation factor $\\tfrac{1}{20}$ used for α parents with $N = 126$ in the Lipkin–Nogami…"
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
    - qou-nq51
---

Open question DR-1116 in the decision log (decisions/records/DR-1116.json): can named choice N54 be derived, merged or retired, or must it stay a choice?

Register row: folio/quantum-observable-universe/introduction/intro-named-choices.md (group "Production nuclear arm (selected constants)"). Rests on: N51. Changing or retiring the choice needs the owner's card.

## 2026-12-22 — claimed (drain round 4; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)

- Derived in PR #17162 (owner taps 2026-12-15 "Adopt both", 2026-12-22 "Redo it on current main" and "Merge PR 17162"): the register row now reads "Derived, no longer a selected constant", and production reads it from the arm's own raw-Thomas spectrum (preregistered; results in computations/probes/nk51_nk54_arm_spectrum/RESULTS-2026-12-22-raw-thomas.md). This bean completes when #17162 merges. Not updated in that PR: the decision record (the register is not yet rendered from records; render --check already fails on main) and the five translations/*/introduction.po catalogues.

Completed 2026-12-22: PR #17162 merged (11:20Z), deriving it from the production arm's own spectrum.
