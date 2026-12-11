---
# qou-tnz9
$schema: bean/1.0.0
title: 'Faddeev Φ_b, Borel / Gevrey, q-CLT, θ families'
status: todo
type: task
priority: high
tags:
    - transcendental
    - strangler

created_at: 2026-12-04T20:40:00Z
updated_at: 2026-12-07T07:50:00Z
parent: qou-tnz0
---

Faddeev 53, Borel 28, q-CLT 28, θ 21 modules; formal q-Pochhammer, Gevrey coefficients, moments, Gauss sums to Core; one step each (T2 / T1 Laplace / T3 moment determinacy / Poisson).

Rules: qou-lean-rules §7e. Gate: transcendental-per-theorem. Don't edit other threads' open PRs.

## 2026-12-07 — applicability review after the q-Borel no-gos (thread "Close the resurgence and answered beans")

Verdict: **APPLIES, unaffected.** This is a strangler refactor of Lean families (Faddeev, Borel, q-CLT, θ) into Core, not a resurgence route. The q-Borel no-gos (#12706, #12727, #12768) are probes and audits with no Lean, so nothing here changes.
