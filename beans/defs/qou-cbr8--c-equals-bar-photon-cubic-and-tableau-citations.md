---
# qou-cbr8
$schema: bean/1.0.0
title: C = bar for every n, the photon-pair cubic in the Hecke algebra, and tableau facts proved in the text
status: completed
type: task
priority: normal
parent: qou-59vq
created_at: 2026-12-23T05:50:00Z
updated_at: 2026-12-23T08:55:00Z
---

Branch `claude/bar-and-tableau-citations`, on top of `claude/ocneanu-and-garnir` (qou-ocg7).

- `prop:c-equals-bar-iff-all-1dim`: every n and every partition, Lean `c_equals_bar`; Tits deformation no longer used.
- `prop:photon-pair-cubic`: the cubic in H_n(q) itself, Lean `braid_pair_cubic` inside `photon_pair_cubic`.
- `prop:binding-period-involution-statistic`: maj hook formula, descents and symmetry of row insertion written out.
- `prop:tower-geometric-lower-bound`, `prop:rj-canonical-inner-product`, `cor:descartes-knot-eigenbasis`, `prop:cocenter-trace-and-outer-derivation-wall`: cited steps replaced.

## Done when

The pull request is merged (needs the owner's card).

Merged in PR #18064 (8c1b1f821e), 2026-12-23.
