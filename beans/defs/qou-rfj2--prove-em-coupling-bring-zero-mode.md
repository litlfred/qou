---
# qou-rfj2
$schema: bean/1.0.0
title: 'Prove the EM coupling from the Bring zero mode (conj:em-coupling-bring-zero-mode)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:42:54Z
updated_at: 2026-12-14T23:39:07Z
parent: qou-0uga
targets:
    - 'conj:em-coupling-bring-zero-mode'
    - 'conj:photon-ir-zero-mode-bring'
    - 'prop:em-coupling-fixed-point'
---

Restated from prop:em-coupling-bring-zero-mode under the result-completeness standing rule (1) (owner 2026-12-11): the statement had no proof that derives it and it rests on conj:photon-ir-zero-mode-bring. Argument kept as rem:em-coupling-bring-zero-mode-argument. Dependents (prop:em-coupling-fixed-point, alpha-em-specht-exclusion-and-two-loop-monotone) carry 2026-12-11 notes that they use it only for context.

## Done when

A proof of the statement (narrative plus Lean, no measured values) or a checked citation with a Lean-formalisation bean; otherwise a refutation and retirement with the owner's consent.

## Fill-lean 2026-12-11 (qou PR #13690, branch claude/fill-lean-C-2026-12-11)

RESEARCH: depends on qou-u977 plus an additive postulate; a numerical match is not a proof.
