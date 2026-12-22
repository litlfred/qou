---
# qou-g7f9
$schema: bean/1.0.0
title: Formalise Borel's rank theorem in Lean (prop:borel-partial-resolution, provedIn borel1974)
status: todo
type: task
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T15:18:38Z
updated_at: 2026-12-22T15:18:38Z
parent: qou-pcit
---

prop:borel-partial-resolution (folio/quantum-observable-universe/appendix-surreals/borel-partial-resolution.ts) cites Borel's rank formula for K_{2n-1}(O_F) (borel1974 §12.2). Its lean.ref borel_partial_resolution_table takes the formula as the definition borelRankPredicted, so borel_partial is rfl on it: that part is vacuous. The signatures, the irreducibility and the degree of the quintic field are proved. Found 2026-12-22, round-5 lane cited-blocks-not-checked (log qou-sfms): no formalisation bean existed. Size: Mathlib has no algebraic K-theory of rings beyond K_0/K_1 and no Borel regulator; this needs a large new layer, or an owner ruling that the citation suffices.

## Done when

A Lean theorem states Borel's rank formula in the block's form with no sorryAx and no new axioms and lean.ref points at it, or the owner rules the citation sufficient and the block says so.

## 2026-12-22T17:33:31Z — owner ruling: formalise (long-running)
Owner card 2026-12-22 17:28Z, option "That, plus Borel and Weil". Queued after PR #17426 in thread Reconcile the compute and accuracy backlog.
