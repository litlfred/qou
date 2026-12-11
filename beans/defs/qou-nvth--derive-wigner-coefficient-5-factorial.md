---
# qou-nvth
$schema: bean/1.0.0
title: 'Derive the Wigner coefficient [5]_q! m_e (conj:wigner-coefficient-derivation)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:32:11Z
updated_at: 2026-12-11T22:31:31Z
---

Restated from prop:wigner-coefficient-derivation under the result-completeness standing rule (1) (owner 2026-12-11). The Lean only unfolds the definition wignerCoefficient 5 = [1][2][3][4][5] m_e; the narrative proof itself says the step from tr_M(T²) to [5]_q! m_e is missing, and the statement is conditional on conj:q-integer-mass-formula. Argument: rem:wigner-coefficient-derivation-argument.

## Done when

A derivation of the Wigner-term coefficient from the categorical mass formula with a Lean proof of the algebraic step (no measured values), or a refutation and retirement with the owner's consent.

## Fill-lean 2026-12-11 (qou PR #13690, branch claude/fill-lean-C-2026-12-11)

RESEARCH: conditional on conj:q-integer-mass-formula; the step Tr_M(T^2) -> [5]_q! is not defined; tension with convention D (no self-conjugate shape of 5 with at most 2 rows).
