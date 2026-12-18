---
# qou-89sw
$schema: bean/1.0.0
title: 'conj:ckm-hodge-dual-coupling bridge 2: identify the rank-two fibre tau(V) with the S5-multiplicity plane of H^1(Bring)'
status: todo
type: task
priority: normal
tags:
    - conjecture
    - result-completeness
    - sm-26
    - ckm
    - vacuum-algebra
created_at: 2026-12-18T21:15:00Z
updated_at: 2026-12-18T21:15:00Z
parent: qou-8lxd
---

Bridge 2 of conj:ckm-hodge-dual-coupling as restated over the rank-two vacuum algebra Vac(V) (owner card 2026-12-18 20:56:57Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMPNPUr9rhiJxgipmn4ugEPF, verbatim option "Restate over the vacuum ring"). The block states this as an interpretation step: tau(V) is the S5-multiplicity plane of H^1(B;R), with J the Hodge star and c acting as a reflection sigma = (a,b;b,-a), a^2+b^2=1, anticommuting with J. In Lean it is the explicit field `real_structure` of `VacuumMirrorCouplingPremise`; `vacuumMirrorCoupling_gives_orientationOddFlip` uses it to reach `OrientationOddFlipPremise`. Audit docs/audits/2026-12-18-sm-conditional-ckm.md §6h.

## Done when

The identification is derived (an S5-equivariant isomorphism tau(V) -> multiplicity plane carrying the rotation J to the Hodge star and the mirror E_s -> E_s^T to conjugation by sigma), with narrative + Lean, no proof holes; or a no-go is proved; or the owner keeps it as a named interpretation step.
