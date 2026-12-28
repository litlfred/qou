---
# qou-elwq
$schema: bean/1.0.0
title: "Prove the open parts of three pages: Wedderburn functional, universal braid characters, q-deformed kernel"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T17:58:00Z
updated_at: 2026-12-28T17:58:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21361

Pages: mass-theory/wedderburn-mass-formula, mass-endomorphism/universal-braid-branching, climax-volume-mass/nsi-q-deformed-kernel.

## Done when
- [ ] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (read 2026-12-28 at 1451c55af05b, two clauses open); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 1451c55af05b: the three pages (statement and proof) against the theorem that each page names. All three theorems
compile here, and each uses only `propext`, `Classical.choice`, `Quot.sound`.

`universal-braid-branching` is signed as it stands. Two need a change:

1. `wedderburn-mass-formula`.
   a. `Phi_1` has the terms `ln|z (M_i)_12 + (M_i)_22|`, so it also needs `tau_z(X_(i))` nonzero for each `i`. The page only
      asks that the symmetric and alternating eigenvalues are nonzero. Lean takes `log 0 = 0` there. Add the condition.
   b. Proof: "exactly two characters" and "the two roots are q and -q^(-1)" are true in an integral domain, not in every
      commutative ring. Write "two characters" and "q and -q^(-1) are roots".
2. `nsi-q-deformed-kernel`, proof. "For q < 1 the pole sits at r = |hbar_q|" should be "for 0 < q < 1". For `q < 0`,
   `hbar_q = 1 - 1/q` is positive and the first case applies.

Small, no signature waits on these: in `wedderburn-mass-formula`, "some difference" can be "for some m >= 0"; and (2,1) is
called extremal for n = 3, while the extremal blocks are (n) and (1^n).
