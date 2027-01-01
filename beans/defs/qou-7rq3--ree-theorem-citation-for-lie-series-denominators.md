---
# qou-7rq3
$schema: bean/1.0.0
title: Cite and formalise Ree's theorem for rem:integral-shuffle-lie-denominators
status: completed
type: task
priority: normal
tags:
    - citation
    - lean-formalisation
    - filed-2026-12-26
created_at: 2026-12-26T12:00:00Z
updated_at: 2026-12-27T04:20:21Z
---

The closing sentence of prop:integral-shuffle-character-trivial ("the exponential of a nonzero Lie series always has denominators") had no proof, Lean or citation (re-review 2026-12-26, owner standing rule 2026-12-11 case 3). Fix branch claude/fix22-f1-2026-12-26 moves it to rem:integral-shuffle-lie-denominators (lifting-and-descent). The remark derives it from part 3 of the proposition plus Ree's theorem (the coefficients of the exponential of a Lie series form a shuffle character): R. Ree, "Lie elements and an algebra associated with shuffles", Ann. of Math. 68 (1958). The fixer had no access to the paper or to Reutenauer, Free Lie Algebras (1993), so neither is in folio/references yet.

To do: (1) check Ree 1958 (or Reutenauer 1993, Ch. 3) and add a folio/references entry with a verified locator, then add it to the remark's cites; (2) formalise in Lean that exp of a Lie series over a Q-algebra is IsShuffleGroupLike (QOU/LiftingDescent/ChenMultiplicativeIntegralBridge.lean), after which the remark's corollary (no nonzero Lie series over Q has an integral exponential) follows from IsShuffleGroupLike.eq_zero_of_int.

## Note 2026-12-26 (fix22 round 2, g2, branch claude/fix22-g2-2026-12-26)

Citation half (1) done: folio/references/ree1958.json added (Rimhak Ree, "Lie Elements and an Algebra Associated with Shuffles", Annals of Mathematics (2) 68 (1958), no. 2, 210–220, DOI 10.2307/1970243; metadata and DOI checked on the web 2026-12-26 via the OpenAlex record and doi.org → JSTOR stable 1970243). The key is in cites[] of rem:integral-shuffle-lie-denominators and in references.bib, and the remark cites it inline. The theorem number inside Ree's paper was not checked (no full-text access), so the remark cites the paper without a locator. Half (2), the Lean formalisation, stays open; the bean stays todo for it.



## 2026-12-27 02:37Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations', for the Lean half.



## 2026-12-27 03:04Z proved
Ree's theorem holds over a commutative ring exactly when the ring has no additive torsion, so no Q-algebra hypothesis and no base-ring exception are needed. Also proved: the counterexample for every ring with torsion, and the remark's claim that the exponential of a nonzero Lie series has a non-integer coefficient. The PR waits on the owner's card in 'Prove so(N) and sp(N) braid relations'. Keep this bean open until it merges.



## 2026-12-27 03:26Z
litlfred/qou#20403 is approved and with the merge manager. Close this bean when it merges.



## 2026-12-27 04:21Z closed
litlfred/qou#20403 is merged.
