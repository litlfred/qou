---
# qou-8vil
$schema: bean/1.0.0
title: 'Lean backing gap: prop:confinement-universality is true by construction'
status: completed
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T21:00:00Z
updated_at: 2026-12-19T04:30:00Z
parent: qou-j79y
---

Block `knots-particles-confinement/confinement-universality` (lean.ref repointed to `QOU.Interactions.confinementUniversality`). That theorem assumes `ConfinementUniversalityConjecture`, whose field `h_N_F` is the conclusion; `ofFlavourInput` shows the class holds when the nucleon NF is constant by definition. So the Lean is a self-assuming projection (qou-lean-rules §3b-cond item 5) and the narrative says the statement is true by construction.

Owner decision needed: re-kind to a remark (definitional observation) or a conjecture with the substantive reading (which photon coefficients produce a given flavour assignment, work item qou-qs2u). Dependents: four-term-pair-nucleon (already conjecture), four-term-pair-nucleon-table1-data, confinement-layer-operator-selection.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: Lean backing gap. Verdict: open; math, goes on theme card L. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 drain (thread "Close Lean backing gaps and formalise gists")

Done on main. Owner card 2026-12-07 ("Make it a remark") re-kinded the block to rem:confinement-universality; the authorNotes record that it holds by construction and that the Lean ref is a reading, not backing. The substantive reading (which photon coefficients produce a flavour assignment) is tracked separately in qou-qs2u. Checked against origin/main 0301dad66.
