---
# qou-n7c8
$schema: bean/1.0.0
title: 'Formalise leitner2006 Thm 3.7 in Lean (prop:skew-poisson-integration, provedIn)'
status: todo
type: task
priority: normal
parent: qou-pcit
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T05:06:06Z
updated_at: 2026-12-11T05:06:06Z
---

prop:skew-poisson-integration (folio/quantum-observable-universe/models-of-qous/skew-poisson-integration.ts) is provedIn leitner2006 Thm 3.7 (#13419). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". The Lean today covers the PBW basis and formal group law for one-dimensional H_i (FormalGroups.PBW.formalGroup_of_splay); missing: U = Dist(G) for general H_i and that {H_i, G} is geometric.

## Done when

Lean proves Thm 3.7 as stated, and lean.ref points at it.
