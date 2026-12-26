---
# qou-f15m
$schema: bean/1.0.0
title: 'F15 bar-odd amplitude is not a mass term under the Premise-B adjoint rev∘bar'
status: completed
type: task
priority: high
tags:
    - sm-closure
    - forces-table
created_at: 2026-12-25T22:05:00Z
updated_at: 2026-12-26T07:49:00Z
parent: qou-4iop
---

## Gap
Owner tap 2026-12-25 21:45:50Z, *"Keep rev∘bar, flag F15"* (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMSyqCTJZwdTRoYBB4MAqU1T). Premise B fixes the adjoint as rev∘bar (F11PremiseBBarEvenYukawaBridge.lean, hecke-baer-star-generic). The F15 sandwich amplitude ℓ(s₁^{2k}) = b_{2k} is bar-odd, so mass² = g·ḡ = −g², negative on every ordered ring with q > 1. Also Y₀ = ℓ(1) = 0. And by the H₃ no-go (qou-zefj, YukawaH3FamilyNoGo.family_nogo_H3) the sandwich cannot give three massive families.

## What would discharge it
Restate the F15 row (intro-named-choices.md F15; YukawaGenerationSplittingBridge.lean docstring "across three generations") so it does not read the bar-odd amplitude as a mass, or derive a bar-even mass functional from existing structure. Ask the owner before any content change. Rescaling ℓ by (q − q⁻¹)⁻¹ was offered and not chosen.

## Source
docs/audits/2026-12-25-yukawa-sandwich-h3-family-nogo.md (qou PR #19550).

## Outcome
Restated in qou PR #19629 (merged 2026-12-26 07:48Z): F15 row, N5 clause, yukawa_generation_strict_hierarchy docstring.
