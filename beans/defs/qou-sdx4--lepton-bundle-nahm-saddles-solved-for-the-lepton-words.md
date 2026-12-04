---
# qou-sdx4
title: 'Lepton-bundle Nahm saddles solved exactly for the lepton words'
status: in-progress
type: task
priority: normal
tags:
    - saddle-exactness
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-04T19:20:00Z
parent: qou-sdx0
---

LeptonBundleNahm cites the saddle equations 1 − z = z^{−B⁻¹A} of the Φ_b state integral without solving them for the lepton words (e = Hopf, μ = T(2,4), τ = σ₀⁶σ₁⁻¹). Goal: each solution as a named root of an explicit polynomial with a selector, critical equation proved.

2026-12-04 (PR 11456): LeptonBundleNahm already solved RL, R²L, R⁴L exactly, but under pre-ruling labels (μ = σ₀²σ₁⁻¹, τ = σ₀⁴σ₁⁻¹). Under the 2026-11-29 ruling μ = σ₀⁴σ₁⁻¹ ↦ R⁴L (exact, cubic s³ − 6s² + 8s − 4) and τ = σ₀⁶σ₁⁻¹ ↦ R⁶L, which had no datum. New QOU/MassTheory/LeptonBundleNahmTauR6L.lean: symmetric integral 7×7 Nahm datum, shapes in Q(s), 3s⁴ − 13s³ + 25s² − 22s + 8 = 0 (disc 2²·2917), all seven Nahm equations exact with sign +1, class in B(F); lean-direct sorry-free. Remaining: the Im > 0 root selector (complete structure) as an exact statement, and relabelling the old μ/τ names in LeptonBundleNahm (exposition change; needs the owner's card per the restatement rule).
