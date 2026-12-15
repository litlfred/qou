---
# qou-8vil
$schema: bean/1.0.0
title: 'Lean backing gap: prop:confinement-universality is true by construction'
status: todo
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T21:00:00Z
updated_at: 2026-12-14T23:38:55Z
parent: qou-j79y
---

Block `knots-particles-confinement/confinement-universality` (lean.ref repointed to `QOU.Interactions.confinementUniversality`). That theorem assumes `ConfinementUniversalityConjecture`, whose field `h_N_F` is the conclusion; `ofFlavourInput` shows the class holds when the nucleon NF is constant by definition. So the Lean is a self-assuming projection (qou-lean-rules §3b-cond item 5) and the narrative says the statement is true by construction.

Owner decision needed: re-kind to a remark (definitional observation) or a conjecture with the substantive reading (which photon coefficients produce a given flavour assignment, work item qou-qs2u). Dependents: four-term-pair-nucleon (already conjecture), four-term-pair-nucleon-table1-data, confinement-layer-operator-selection.
