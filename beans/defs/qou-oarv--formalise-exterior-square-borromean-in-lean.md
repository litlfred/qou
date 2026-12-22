---
# qou-oarv
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:exterior-square-borromean (provedIn fulton-harris1991)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-22T16:40:00Z
parent: qou-pcit
---

Block `prop:exterior-square-borromean` (folio/quantum-observable-universe/mass-theory/exterior-square-borromean.ts) is provedIn `fulton-harris1991` (Lecture 4, §4.1, Prop. 4.12 and Ex. 4.6 (exterior powers Λ^k V_{(n-1,1)} of the standard representation of S_n are the hook Specht modules V_{(n-k,1^k)}, giving Λ²(1 ⊕ V_{(9,1)}) ≅ V_{(9,1)} ⊕ V_{(8,1,1)} of dimension 9 + 36 = 45)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-oarv"]`.

The block's lean.ref today is `qou:QOU.MassTheory.exterior_square_borromean`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.


2026-12-14: claimed by thread 'Add more sibling to proof drain' on branch claude/formalize-cited-1214 (owner: "Do the formalizations").


2026-12-14: decomposition and irreducibility proved (QOU/MassTheory/ExteriorSquarePermIrreducible.lean). Remaining: identify the irreducibles with the Specht modules (9,1), (8,1,1), which needs Specht modules.

2026-12-22 15:30Z RE-CLAIM (round-5 lane R5-portcap-hecke-cited; the 12-14 claim was quiet 8 days). Thread "Restate the three-strand port cap", session_01Qmmkt85ToaaBtxQ34JPSN2. Plan: equivariant isomorphisms V_std ≅ S^(n-1,1) and Λ²V_std ≅ S^(n-2,1,1) onto the corpus SpechtSubmodule (HeckeTemperleyLieb/Specht.lean), via the hook tabloids, so the partition labels stop being cited. Branch claude/oarv-hook-specht-7rv0kw. ETA 2026-12-23 15:00Z; failure deadline 2026-12-23 20:00Z.

2026-12-22 16:40Z DONE on branch claude/oarv-hook-specht-7rv0kw (not yet a PR; owner card first): QOU/MassTheory/ExteriorSquareSpechtHooks.lean proves V_std ≅ S^(n-1,1) and Λ²V_std ≅ S^(n-2,1,1) for every hook with leg 1 or 2 over a char-0 field (equivariant maps from the corpus polytabloid Specht modules, injective on S, onto), and exterior_square_borromean_S10 bundles the block. lean-verify exit 0, -DautoImplicit=false, axioms propext/Classical.choice/Quot.sound. Block lean.ref repointed; provedIn and tracking removed.

2026-12-22 18:20Z: PR #17490 (issue #17488) opened on owner card; handed to the merge steward. Closed on PR open per lane practice; reopen if the PR is rejected.
