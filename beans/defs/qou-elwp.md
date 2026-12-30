---
# qou-elwp
$schema: bean/1.0.0
title: "Prove the parts that pages leave open: Stern-Brocot words, crossing changes, variance factor, Young lattice pressure"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T17:15:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21345

Pages: appendix-surreals/stern-brocot-lawvere-cuts, brings-surface/crossing-changes-on-two-strand-ladder, mass-endomorphism/sequential-capture-variance-factor, mechanics-of-the-aether/tower-quantum-pressure, nuclear-interactions/inductive-gb-reduction, quantum-universes/universal-temperley-lieb-vacuum-ring (the meander determinant for every n, cited before).

## Done when
- [ ] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at aad44e933a4b); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at b5f208b010cb: the six pages (statement and proof) against the theorem that each page names. All six theorems compile
here, and each uses only `propext`, `Classical.choice`, `Quot.sound`.

Four pages are signed as they stand: `stern-brocot-lawvere-cuts`, `sequential-capture-variance-factor`,
`tower-quantum-pressure`, `inductive-gb-reduction` (with its two adapted neighbours). Two need a change:

1. `crossing-changes-on-two-strand-ladder`, item 6 and its proof. "Every nonempty link in R^3" is false for wild links. Lean
   states it for `PolygonalLink`. Write "polygonal (tame) link".
2. `universal-temperley-lieb-vacuum-ring`, four strands, independence.
   a. Lean asks that the scalars act faithfully on the unit object (`a • 1 = 0` implies `a = 0`). The page does not say this,
      nor where `d`, `nu`, `x`, `y` live. Add the hypothesis, or take the coefficients in `End(1)`, where it holds.
   b. The page says that a combination which pairs to zero with both costates is zero in both coefficients. Lean assumes that
      the combination itself is zero, so it proves less. The page's version is true; the Lean proof
      (`states_independent_of_pairings`, standard axioms) is in the project file
      `second-readings/states-independent-of-pairings.lean`. Use it in the page's theorem.

Small, no signature waits on these:
- `sequential-capture-variance-factor.lean`, header: "The polynomial divisibility itself is that probe's statement, not a Lean
  statement here" is out of date, item 4 is proved in the same file. The remark that `z = q, -q^(-1)` are "exactly the
  parameters" holds in an integral domain only.
- `stern-brocot-lawvere-cuts`: "Items 1-6 ... use no division" does not fit item 5 (inverse of a power series with constant
  term 1). "(at each step one of them is unchanged)" is not in the Lean theorem.
- `tower-quantum-pressure`: `V` is called a finite set, but (e) and (f) are about the infinite Young lattice.

Settled at aad44e933a4b, no open clause. I read the difference from b5f208b010cb in the texts and the Lean files. Item 6 of
the crossing-change page and its proof speak of polygonal (tame) links. The vacuum-ring page introduces `R`, `d`, `nu`, `x`, `y`
and states that scalars act faithfully on the unit object, and its Lean theorem now has the pairing form of the independence.
That theorem compiles here, on the standard axioms only. The small points are done too, except that the Stern-Brocot remark
"(at each step one of them is unchanged)" is still not in the Lean theorem; no signature waits on it.
