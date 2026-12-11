---
# qou-sdx4
$schema: bean/1.0.0
title: 'Lepton-bundle Nahm saddles solved exactly for the lepton words'
status: completed
type: task
priority: normal
tags:
    - saddle-exactness
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-07T13:50:00Z
parent: qou-sdx0
---

LeptonBundleNahm cites the saddle equations 1 − z = z^{−B⁻¹A} of the Φ_b state integral without solving them for the lepton words (e = Hopf, μ = T(2,4), τ = σ₀⁶σ₁⁻¹). Goal: each solution as a named root of an explicit polynomial with a selector, critical equation proved.

2026-12-04 (PR 11456): LeptonBundleNahm already solved RL, R²L, R⁴L exactly, but under pre-ruling labels (μ = σ₀²σ₁⁻¹, τ = σ₀⁴σ₁⁻¹). Under the 2026-11-29 ruling μ = σ₀⁴σ₁⁻¹ ↦ R⁴L (exact, cubic s³ − 6s² + 8s − 4) and τ = σ₀⁶σ₁⁻¹ ↦ R⁶L, which had no datum. New QOU/MassTheory/LeptonBundleNahmTauR6L.lean: symmetric integral 7×7 Nahm datum, shapes in Q(s), 3s⁴ − 13s³ + 25s² − 22s + 8 = 0 (disc 2²·2917), all seven Nahm equations exact with sign +1, class in B(F); lean-direct sorry-free. Remaining: the Im > 0 root selector (complete structure) as an exact statement, and relabelling the old μ/τ names in LeptonBundleNahm (exposition change; needs the owner's card per the restatement rule).

2026-12-07: root selector proved. The quartic (Galois group S4) splits over the sextic field of a = s + conj(s), 27a^6 - 351a^5 + 1971a^4 - 6097a^3 + 10895a^2 - 10595a + 4346 = 0, a in the cut [16245948/10^7, 16245949/10^7]. The complete structure is s = a/2 + i sqrt(b(a) - a^2/4), the only root with Im s, Im t_A, Im t_B, Im t_C > 0. Algebra in QOU/MassTheory/LeptonBundleNahmTauSelector.lean (signs over an ordered comm ring; tau_selector over C); one archimedean theorem tau_complete_structure in QOU/Transcendental/MassTheory/LeptonBundleNahmTauSelector.lean. The mu/tau relabel was already done (LeptonBundleNahm docstring, owner card 2026-12-04); the R4L (mu) root is covered by BlochWignerPositive. Nothing open once PR 12638 merges.

## 2026-12-07 — completed

PR 12638 merged (checked 2026-12-07 13:45Z, thread "Make all compute exact"). The root selector is proved and the mu/tau relabel was already done, so nothing is open.
