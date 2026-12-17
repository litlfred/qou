---
# qou-vspd
title: 'Tranche 3 (QU vs QOU Axiom Separation): Unbundle QU differential/coaction/Frobenius lemmas from QOU rigidity/Haar-radical/volume axioms'
status: todo
type: task
priority: high
tags:
    - strangler
    - vacuum-ring
created_at: 2026-12-17T12:01:26Z
updated_at: 2026-12-17T12:01:26Z
parent: qou-dq3c
---

Audit and split Lean modules and Chapter 2-3 theorem hypotheses so results using only temporal braiding, frame coaction δ_X / act_X, symmetric Frobenius truncations A_{<= J}, unit simplicity, or universal first-order calculus Ω^1 = ker μ depend only on QU (Def. 2.3.2), and theorems downstream of Axiom 5 (Λ^2 V ≃ 1_R) take only the extracted (k, δ) or k_q Hecke/TL interface instead of carrying full QOU.
