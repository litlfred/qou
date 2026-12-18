---
# qou-m6pc
$schema: bean/1.0.0
title: 'Diatomic lead: bound weight W as Gibbs factor of a bonded pair'
status: todo
type: task
priority: normal
created_at: 2026-12-12T17:13:56Z
updated_at: 2026-12-13T02:42:30Z
parent: qou-mib7
---

Channel-only weight W=X-mu gives one length per strand count (BoundKnotWeightLinear, PR 13868). W with atom/module data (quantum dimension, weight norm) not yet preregistered.

Channel-only W gives one length per strand count (Lean proved); atom-dependent W still open. Filtration/module tests negative (PR 13868).

## 2026-12-12 — depth-ratio route (PR #13879, bean qou-ln7q)
Measured unit-free ratios in X2, M2 and HX series: no shell-depth profile s(p) among 10 candidates passes all three; q-spiral q^(p-1) is among the worst; Z^(1/3) passes halogens only. A derived W(V) is still the missing piece. Scope (a).

## 2026-12-12 — Hecke-trace construction (PR #13879)
Lean `HeckeGibbsVolumeFactor.lean`: W k = a q^k + b (-q^-1)^k; single positive channel has no bound state; second channel needed. Diatomic thread asked to review. Scope (a).

Two-channel W, Markov weights at z_D: a=1.5136, b=0.4973, no zero-pressure state. docs/audits/diatomic/2026-12-12-bound-weight-two-channel-findings.md (PR 13868).


## 2026-12-13 — Two-channel W
Markov weights at z_D: a=1.5136, b=0.4973, no zero-pressure state. docs/audits/diatomic/2026-12-12-bound-weight-two-channel-findings.md (PR #13868, open).
