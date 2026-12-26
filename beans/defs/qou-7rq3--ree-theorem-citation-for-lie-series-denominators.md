---
# qou-7rq3
$schema: bean/1.0.0
title: 'Cite and formalise Ree''s theorem for rem:integral-shuffle-lie-denominators'
status: todo
type: task
tags:
    - citation
    - lean-formalisation
    - filed-2026-12-26
created_at: 2026-12-26T12:00:00Z
updated_at: 2026-12-26T12:00:00Z
---

The closing sentence of prop:integral-shuffle-character-trivial ("the exponential of a nonzero Lie series always has denominators") had no proof, Lean or citation (re-review 2026-12-26, owner standing rule 2026-12-11 case 3). Fix branch claude/fix22-f1-2026-12-26 moves it to rem:integral-shuffle-lie-denominators (lifting-and-descent). The remark derives it from part 3 of the proposition plus Ree's theorem (the coefficients of the exponential of a Lie series form a shuffle character): R. Ree, "Lie elements and an algebra associated with shuffles", Ann. of Math. 68 (1958). The fixer had no access to the paper or to Reutenauer, Free Lie Algebras (1993), so neither is in folio/references yet.

To do: (1) check Ree 1958 (or Reutenauer 1993, Ch. 3) and add a folio/references entry with a verified locator, then add it to the remark's cites; (2) formalise in Lean that exp of a Lie series over a Q-algebra is IsShuffleGroupLike (QOU/LiftingDescent/ChenMultiplicativeIntegralBridge.lean), after which the remark's corollary (no nonzero Lie series over Q has an integral exponential) follows from IsShuffleGroupLike.eq_zero_of_int.
