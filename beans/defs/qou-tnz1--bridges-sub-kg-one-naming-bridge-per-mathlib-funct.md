---
# qou-tnz1
$schema: bean/1.0.0
title: 'Bridges sub-KG: one naming bridge per Mathlib function (exp, log, π, Γ, ζ, Li_s, θ, Φ_b)'
status: todo
type: task
priority: high
tags:
    - transcendental
    - strangler

created_at: 2026-12-04T20:40:00Z
updated_at: 2026-12-04T20:40:00Z
parent: qou-tnz0
---

Bridges/<Function>.lean: Mathlib function = value of an AdelicStep over ℚ (T2 rate proved over ℚ), via CutRealisation.tendsto_realise and Mathlib's series. One file per function. Imported only by bridges or the root (bridge-leak gate). Start with exp (Taylor tail over ℚ), then log, π (Machin or Leibniz with rate), Γ at rationals (Gauss product, T2 over real algebraics), ζ(n), Li_s, θ, Φ_b.

Rules: qou-lean-rules §7e. Gate: transcendental-per-theorem. Don't edit other threads' open PRs.
