---
# qou-g2xs
$schema: bean/1.0.0
title: "Muon g−2: photon on an extra strand — does it fix the one-cup sign? (V8)"
status: completed
type: task
priority: normal
tags: [muon-g2, no-go]
created_at: 2026-12-25T14:17:00Z
updated_at: 2026-12-25T14:45:00Z
---

## What

Put the photon on strand 4 (lepton in B₃ ⊂ B₄) with three preregistered vertices
(σ₂σ₃⁻¹, A₄, σ₃²) and test tree-level g = 2 and the one-cup sign (δ = q + q⁻¹).

## Done when

Preregistered tests run, Lean checked, verdict recorded.

## Outcome

No-go for the sign: every word on any number of strands gives a one-cup term ≤ 0 in every
positive state (Lean `QOU/StandardModel/CupLineAnyStrandSignNoGo.lean`, `firstOrder_state_nonpos`).
Tree: no candidate gives g = 2 for all leptons at generic q (σ₂σ₃⁻¹ fails for the electron). Probe
`computations/probes/muon_g2_2026_12_18/V8-extra-strand/`, branch `claude/muon-g2-graded-cup-nogo`.
Related: qou-g2gc.
