---
# qou-glnk
$schema: bean/1.0.0
title: Move theorems that assume the false HyperbolicVolumeIndependence class onto VolumeTripleAlgebraicallyIndependent
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-26T22:14:50Z
updated_at: 2026-12-27T01:02:01Z
parent: qou-stm0
---

HyperbolicVolumeIndependence is false (not_hyperbolicVolumeIndependence on main), so every theorem that takes it as a hypothesis holds vacuously. Restate each one on conj:hyperbolic-volume-transcendence (VolumeTripleAlgebraicallyIndependent), or retire it to fsh-guts. Never delete. Paper text needs an owner card.

Claimed 2026-12-26 22:06Z by 'Prove volume additivity over blocks'. Split from qou-p494.

## Done when
No theorem on main takes HyperbolicVolumeIndependence as a hypothesis.



## 2026-12-27 01:02Z closed
litlfred/qou#20259 is merged.
