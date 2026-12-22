---
# qou-kb80
$schema: bean/1.0.0
title: 'Lean: gauge-conformal-invariance should state the α^{±(n-m)} transformation'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:48Z
updated_at: 2026-12-22T10:12:41Z
parent: qou-uisz
---

thm:gauge-conformal-invariance now states λ_+ = q, λ_- = -q^{-1} and λ_±(q')^n/λ_±(q')^m = (q'/q)^{±(n-m)} λ_±(q)^n/λ_±(q)^m. The Lean sibling only cancels α at one q. Restate it as this identity (zpow over a field, q,q' ≠ 0) and prove by field_simp/zpow lemmas.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T10:12Z thread "Drain the exposition backlog lane"

Settled on main. `QOU.Archimedean.GaugeConformal.gauge_conformal_invariance_deformation` states both identities over a field with q, q' ≠ 0 and integer n, m: q'^n/q'^m = (q'/q)^(n-m)·(q^n/q^m), and the same for -q⁻¹ with exponent -(n-m). It is the block's lean.ref.

Read on main at 11ee557d6c; not recompiled here.
