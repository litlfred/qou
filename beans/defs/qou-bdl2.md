---
# qou-bdl2
$schema: bean/1.0.0
title: "Bergman's Diamond Lemma (Theorem 1.2) in the source's generality: partial orders, all four conditions"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T20:10:00Z
updated_at: 2026-12-27T20:10:00Z
---

Cited as Bergman 1978, Theorem 1.2 at about 50 sites. Claimed by the thread "Prove cited quantum-group results in Lean" (R5-N1).

What main has: `UGB.GrobnerShirshov.Diamond.diamond_lemma`, for a total admissible order, with (a), (a') and "implies (b)". The source allows any semigroup partial order with the descending chain condition, and states the equivalence of (a) ambiguities resolve, (a') they resolve relative to the order, (b) every element is reduction-unique, (c) irreducible elements represent the quotient ring.

## Done when
- [ ] Lean theorem in the source's form over any commutative ring, axioms clean.
- [ ] Library entry and tag; audit says proved.
- [ ] Owner card, PR.

2026-12-27T20:20Z: proved on local branch `claude/cited-results-diamond-lemma` (commit 7301534773), `BergmanDiamond.diamond_lemma` and `irreducibleBasis`; axioms propext, Classical.choice, Quot.sound; audit: `bergman1978#theorem:1.2` proved. Same branch links 24 references to their library entries. Patch in project files `cited-results/diamond-lemma/`. Next: owner card.

2026-12-27T20:25Z: all checks pass on commit 7301534773; owner card posted, no answer yet.

2026-12-27: owner card tap 21:02:55Z, "Open it, merge when checks pass" (DR-3402). PR 21013 opened, head 722bd0a48a, handed to the merge steward. Close on merge.

2026-12-27: done. PR 21013 (head 722bd0a48a) merged at 21:46:54Z, merge commit 71efc9f4ca. The Diamond Lemma and the reference links are on main.
