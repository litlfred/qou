---
# qou-0xu7
$schema: bean/1.0.0
title: 'Prove conj:cosimplicial-crossed-groupoid (jet/descent maps form a cosimplicial crossed groupoid)'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - lifting-and-descent
created_at: 2026-12-11T19:35:46Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
---

Owner standing rule 2026-12-11 (verbatim "Yes, standing rule (Recommended)"), rule 1: no real proof -> conjecture with a tracking bean. prop:cosimplicial-crossed-groupoid is now conj:cosimplicial-crossed-groupoid (folio/quantum-observable-universe/lifting-and-descent/cosimplicial-crossed-groupoid.ts, branch claude/rc-drain-oth3-2026-12-11). The Lean cosimplicial_crossed_groupoid_exists only inhabits a structure with PUnit crossed modules; the narrative argument shows the crossed module at each level and sigma^j delta^j = id (from r o l = id), but not the coface-coface and mixed identities (composites of two prolongation steps have no comparison), and descent is multiplicative only on the block-diagonal subalgebra, so the codegeneracies are not yet shown to be morphisms of crossed groupoids. Note: rem:ccg-cosimplicial-identities-remark asserts every identity reduces to disjoint-support commutation or r o l = id; reconcile it with the proof block.

## Task

Define jet prolongation and the brane tower in Lean (or on paper first), prove the cosimplicial identities for the composite cofaces/codegeneracies, and that they respect the crossed structure; build the object with Mathlib's CosimplicialObject.

## Done when

The conjecture is proved with a narrative proof and non-vacuous Lean, and returns to a proposition by owner card.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: PR #14476 (merged) moved the block's definition ccg-cosimplicial-identities next to the conjecture; the conjecture itself is unchanged.
Theme: structural carriers and constructions (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

2026-12-22 (thread "Prove cited descent and Bring results in Lean"): claimed. The tangent tower is now constructed in Lean (qou-nfn4), so the identities can be tested on its actual maps.
