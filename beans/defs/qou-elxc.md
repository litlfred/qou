---
# qou-elxc
$schema: bean/1.0.0
title: "Resolvent norm, normal-form completion, Kummer levels, divided-power recurrences, depth-omega grade: one theorem per page"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T20:59:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg2
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21411

Pages: braids-and-knots/hecke-normal-form-completion, mass-habiro-plancherel/bring-residue-resolvent-context, lifting-and-descent/kummer-tower, appendix-surreals/divided-power-commring-recurrence-evaluation, appendix-surreals/perpetual-obstruction-depth-omega.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-28 at b087f638d44d); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at c3c80005317c, the five pages against their theorems. All five theorems compile here and use only `propext`,
`Classical.choice`, `Quot.sound`.

The corrected sentences are right. `divided-power-commring-recurrence-evaluation`: I checked the telescoping identity, and numerically
the logarithm series with the factor `p^n` and the closed tail for `q > 1`. `kummer-tower`: the levels are ordered by divisibility.
`perpetual-obstruction-depth-omega`: the grade at omega is neither unique nor largest, and its coefficient is independent of the finite
ones. The removed half sentence in `classical-results-background` is right too. `bring-residue-resolvent-context` agrees with its
theorem; I checked the norm by hand.

Two clauses:

1. `appendix-surreals/surreals-complements-intro` still announces "the perpetual obstruction as one surreal grade", which the
   corrected page refutes. Change it.
2. `hecke-normal-form-completion`, last sentence: "the reduction may be evaluated by directed Kashiwara crystal traversal" is not in
   the theorem and has no reference. Give a source or a result of the paper, or remove it.

Small, no signature waits on them: in the depth-omega page say "every sequence of real numbers", since the classes `kappa_n` lie in
`Z/n`. In item 2 of the divided-power page the series needs `p^n` different from 1, and the recurrence is over `Z[p, z]`.
`motivic-perpetual-obstruction-euler` cites "summary item 6" of the Kummer tower, whose summary has four items. In the Kummer page the
two vanishing statements for a curve and for `H^2(S, O_S)` are standard and not in Lean; the author note should say so.

Settled at b087f638d44d, no open clause. I read the difference from c3c80005317c: the introduction says that no single surreal grade
records the perpetual obstruction, the unsupported sentence on crystal traversal is removed, and the four small points are done. No Lean
file of this bean changed. The removal is on the page of an unchanged statement, so it belongs on the owner's card.
