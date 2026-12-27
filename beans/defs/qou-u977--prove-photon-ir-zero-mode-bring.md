---
# qou-u977
$schema: bean/1.0.0
title: 'Prove the photon IR zero-mode / Bring mechanism (conj:photon-ir-zero-mode-bring)'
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
    - 'conj:photon-ir-zero-mode-bring'
---

Restated from prop:photon-ir-zero-mode-bring under the result-completeness standing rule (1) (owner 2026-12-11): the statement had no proof that derives it (no Lean bundle checking the claimed zero-mode identification; the narrative argument is heuristic). Argument kept as rem:photon-ir-zero-mode-bring-argument. Dependents were renamed to the conj: label and the em-coupling blocks note they use it only conditionally.

## Done when

A proof of the statement (narrative plus Lean, no measured values) or a checked citation with a Lean-formalisation bean; otherwise a refutation and retirement with the owner's consent.

## Fill-lean 2026-12-11 (qou PR #13690, branch claude/fill-lean-C-2026-12-11)

RESEARCH: no mathematical definition of the IR zero-mode contribution to 1/alpha; the 2g/(4pi(g-1)) arithmetic is a classical calculation. Photon is 1 + phi0 sigma0 + phi1 sigma1 + phi01 sigma0 sigma1^-1.
