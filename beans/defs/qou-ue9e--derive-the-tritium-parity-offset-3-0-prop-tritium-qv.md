---
# qou-ue9e
$schema: bean/1.0.0
title: 'Derive the tritium parity offset δ₃ = 0 (prop:tritium-qvalue-symbolic assumes it)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - nuclear-interactions
    - tracking
created_at: 2026-12-10T23:59:06Z
updated_at: 2026-12-10T23:59:06Z
---

Owner card 2026-12-10 on #13103 (verbatim): "Approve all; tritium gets a bean if δ₃=0 not derived (Recommended)".

prop:tritium-qvalue-symbolic now reads "assuming δ₃ = 0": its closed form uses the
parity-offset identification Q = (Σ_char + δ_A)·m_e of rem:positron-correction with δ₃ = 0.

Corpus grep 2026-12-10 (skills/local/corpus-grep-checklist.md; corpus-search "parity offset",
"positron correction", "tritium Q-value"; git grep δ_A / delta_A / parity offset over folio, docs,
beans, computations): δ₃ = 0 is NOT derived. rem:positron-correction records δ_A = 1 for A = 1 and
even A, δ_A = 0 for odd A ≥ 3 as a per-case choice ("Open Issue: no formal justification"), and its
2026-11-21 author note calls the branch-on-A offset a fit under the no-fitting rule.
thm:parity-regime-selection proves only the sign (−1)^{A−1} of the spectator factor, not the offset.

Done when: δ₃ = 0 (or the odd-A offset) follows from a derived statement with Lean, and the
assumption is removed from prop:tritium-qvalue-symbolic; or the owner rules the Q-value route
(γγ pair production, two-term Lagrangian trace, rulings 2026-11-20/21) replaces this formula.

Refs: PR #13103; folio/quantum-observable-universe/nuclear-interactions/{tritium-qvalue-symbolic,positron-correction,parity-regime-selection}.
