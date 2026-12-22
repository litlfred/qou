---
# qou-g7f9
$schema: bean/1.0.0
title: Formalise Borel's rank theorem in Lean (prop:borel-partial-resolution, provedIn borel1974)
status: in-progress
type: task
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T15:18:38Z
updated_at: 2026-12-22T17:59:51Z
parent: qou-pcit
---

prop:borel-partial-resolution (folio/quantum-observable-universe/appendix-surreals/borel-partial-resolution.ts) cites Borel's rank formula for K_{2n-1}(O_F) (borel1974 §12.2). Its lean.ref borel_partial_resolution_table takes the formula as the definition borelRankPredicted, so borel_partial is rfl on it: that part is vacuous. The signatures, the irreducibility and the degree of the quintic field are proved. Found 2026-12-22, round-5 lane cited-blocks-not-checked (log qou-sfms): no formalisation bean existed. Size: Mathlib has no algebraic K-theory of rings beyond K_0/K_1 and no Borel regulator; this needs a large new layer, or an owner ruling that the citation suffices.

## Done when

A Lean theorem states Borel's rank formula in the block's form with no sorryAx and no new axioms and lean.ref points at it, or the owner rules the citation sufficient and the block says so.

## 2026-12-22T17:33:31Z — owner ruling: formalise (long-running)
Owner card 2026-12-22 17:28Z, option "That, plus Borel and Weil". Queued after PR #17426 in thread Reconcile the compute and accuracy backlog.

## 2026-12-22T17:39:03Z — scoping (session_01Qmmkt5ZMWZazqDu6gwQaua)
Checked against the pinned Mathlib: no higher algebraic K-theory (no Quillen plus or Q-construction), no cohomology of arithmetic groups, no homological stability. Borel's proof needs all three plus the van Est / Lie algebra cohomology comparison, so the full theorem is a multi-month to multi-year formalisation on the scale of a Mathlib project.
Milestones in order of reach:
- M1 (now): restate borelRankPredicted from Mathlib's place counts (NumberField.InfinitePlace.nrRealPlaces / nrComplexPlaces) instead of an ad hoc definition, so the signature half of the table is a theorem about the fields, not rfl.
- M2 (now): the K_1 analogue the formula extends, rank O_F^× = r1 + r2 - 1, is in Mathlib (NumberField.Units.rank, Dirichlet). Wire it as the n = 1 sanity row, labelled as Dirichlet, not Borel.
- M3 (long): K-groups of rings in Lean (plus construction), the rational Hurewicz step, stable real cohomology of SL(O_F). Until then the block keeps the citation, as now.

## 2026-12-22T17:59:51Z — claimed
Session https://claude.ai/code/session_01Qmmkt9PdEQ9PEGgumienYD, project thread "Prove Borel's rank theorem in Lean". Doing M1 and M2 now; M3 is scoped here before any work on it. Owner is asked on a card before a PR opens and before it merges.
