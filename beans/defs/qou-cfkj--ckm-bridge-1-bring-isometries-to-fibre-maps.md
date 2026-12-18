---
# qou-cfkj
$schema: bean/1.0.0
title: 'conj:ckm-hodge-dual-coupling bridge 1: a map from Bring isometries to maps of the fibre tau(V)'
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

Bridge 1 of conj:ckm-hodge-dual-coupling as restated over the rank-two vacuum algebra Vac(V) (owner card 2026-12-18 20:56:57Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMPNPUr9rhiJxgipmn4ugEPF, verbatim option "Restate over the vacuum ring"). The premise is Lean class `QOU.StandardModel.CkmCyclicSelectionRuleTexture.VacuumMirrorCouplingPremise`: the down->up coupling X is holomorphic on tau(V) and X^T E_s X = mu E_s^T. The corpus derives that the weak-strand swap (34), paired with the orientation reversal c, is an orientation-reversing isometry of Bring's surface (`weak_swap_is_orientation_paired`), but no functor sends isometries of Bring to maps of tau(V). Audit docs/audits/2026-12-18-sm-conditional-ckm.md §6f-§6h.

## Done when

A map from Aut^±(Bring) (or the relevant subgroup) to maps of tau(V) is constructed under which the orientation reversal goes to a map carrying Vac(V) onto its opposite, and the down->up coupling is shown to be the image of ((34),c) (narrative + Lean, no proof holes); or a no-go is proved; or the owner retires the bridge.
