---
# qou-0xu7
$schema: bean/1.0.0
title: Prove conj:cosimplicial-crossed-groupoid (jet/descent maps form a cosimplicial crossed groupoid)
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - lifting-and-descent
created_at: 2026-12-11T19:35:46Z
updated_at: 2026-12-14T23:39:08Z
parent: b9cj
---

Owner standing rule 2026-12-11 (verbatim "Yes, standing rule (Recommended)"), rule 1: no real proof -> conjecture with a tracking bean. prop:cosimplicial-crossed-groupoid is now conj:cosimplicial-crossed-groupoid (folio/quantum-observable-universe/lifting-and-descent/cosimplicial-crossed-groupoid.ts, branch claude/rc-drain-oth3-2026-12-11). The Lean cosimplicial_crossed_groupoid_exists only inhabits a structure with PUnit crossed modules; the narrative argument shows the crossed module at each level and sigma^j delta^j = id (from r o l = id), but not the coface-coface and mixed identities (composites of two prolongation steps have no comparison), and descent is multiplicative only on the block-diagonal subalgebra, so the codegeneracies are not yet shown to be morphisms of crossed groupoids. Note: rem:ccg-cosimplicial-identities-remark asserts every identity reduces to disjoint-support commutation or r o l = id; reconcile it with the proof block.

## Task

Define jet prolongation and the brane tower in Lean (or on paper first), prove the cosimplicial identities for the composite cofaces/codegeneracies, and that they respect the crossed structure; build the object with Mathlib's CosimplicialObject.

## Done when

The conjecture is proved with a narrative proof and non-vacuous Lean, and returns to a proposition by owner card.
