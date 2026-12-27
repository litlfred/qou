---
# qou-ue9e
title: Derive the tritium parity offset δ₃ = 0 (prop:tritium-qvalue-symbolic assumes it)
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - nuclear-interactions
    - tracking
created_at: 2026-12-10T23:59:06Z
updated_at: 2026-12-27T06:41:25Z
parent: qou-v2om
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

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T3-binding-decay-residuals (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).



## 2026-12-27 06:43Z claimed
Claimed by 'Derive shell closures and magic numbers': derive the odd-A offset with Lean, or show that no derivation gives it and bring the route question to the owner on a card.
