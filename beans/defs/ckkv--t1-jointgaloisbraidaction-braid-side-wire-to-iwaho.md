---
# ckkv
$schema: bean/1.0.0
title: 'T1: JointGaloisBraidAction braid side → wire to IwahoriHecke / BraidLinkTypes'
status: completed
type: task
priority: normal
tags:
    - keystone-infra
    - tier1
created_at: 2026-06-25T17:06:53Z
updated_at: 2026-06-25T20:53:04Z
parent: 08a2
---

Replace abstract Braid : Type + braidAct with the existing braid/Hecke action infra (IwahoriHecke/Defn, BraidKnot/BraidLinkTypes). Galois side stays abstract (Tier 3).

Done 2026-06-25: JointGalois.Braid → Equiv.Perm (Fin n), workplan-aligned (S_n, not B_n). lean-direct exit 0.
