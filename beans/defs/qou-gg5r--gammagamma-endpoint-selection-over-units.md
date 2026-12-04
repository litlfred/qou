---
# qou-gg5r
title: 'Base ring: restate GammaGammaEndpointSelection over a commutative ring with q : Kˣ'
status: todo
type: task
priority: low
tags:
    - lean
    - 7c
    - base-ring
created_at: 2026-12-04T22:40:00Z
updated_at: 2026-12-04T22:40:00Z
parent: qou-s028
---

Last large BR-5 hand-work file: `QOU/BraidsAndKnots/GammaGammaEndpointSelection.lean` (1104 lines, 43 field-class, 13 field-tactic markers; only `QOU.lean` imports it).

`q : K` with field `q⁻¹` runs through every section (HopfMesonField, H2Confinement, H3Definitions, VertexChain, TwistLeptonHopf): block characters `(-q⁻¹)^n`, Markov weights `(q⁴+q²+1)/(q²+1)²`, and ordered sign tables of rational functions of `q`.

Plan: `q : Kˣ` with integer powers in `Kˣ`; Markov weights via `Ring.inverse ((q²+1)²)` with `IsUnit (q²+1)`; ordered sections over a strictly ordered comm ring using positive-unit lemmas (`val_inv_pos`, `inverse_pos_of_isUnit`, as in PR #11582); `field_simp` replaced by `linear_combination` certificates in `q·q⁻¹ = 1`. Never weaken: each new statement must imply the old one over a field.

Pure algebra; no measured value enters.
