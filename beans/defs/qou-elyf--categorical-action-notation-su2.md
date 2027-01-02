---
# qou-elyf
$schema: bean/1.0.0
title: "Categorical-action notation for SU(2): curvature of the Haar form and adjoint section"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2027-01-02T17:15:27Z
updated_at: 2027-01-02T17:15:27Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/22990

Page: quantum-observable-universes/categorical-action-notation-su2.

## Done when
- [ ] One Lean theorem states the corrected items.
- [ ] Second reading (signed 2027-01-02, draft b908b88e6c51); owner card (wording changes); merged.

## Second reading, 2027-01-02 (thread "Prove cited formal-group results in Lean")

Read from the files `page-draft-notation.md` (sha256 123b09ed52c5) and `an-435.lean` (sha256 44a22bf64916), which are not in the repository yet: the draft of
`ex:categorical-action-notation-su2` against `action_notation_every_item`, `sec:categorical-action-notation` and `prop:frobenius-form-variation`.

Agree. Item 1 holds in every basis. Item 2: for an invariant normalised form `nabla(f) = (P f - f) (x) 1`, so the curvature is `(f - P f) (x) 1 (x) 1`, and integrating
both new factors gives `f - P f`. If only the last factor is integrated, as a literal reading of `(id (x) int) o F` would have it, the result is `(f - P f) (x) 1`, which
is the same element and also not zero. Item 3: the definition has the antipode. On `SU(2)` one has `c = -conj(b)`, so `int S(b) c = -int b c = int |b|^2 = 1/2`, and
`int conj(b) c = -int c^2 = 0`. Item 4 is the definition of `D_nabla` rewritten. The old items 2 and 3 were wrong.

One clause is open, the sentence "So R != 0 already at q = 1". It depends on the choice of two-forms. `prop:frobenius-form-variation` has
`R = kappa (id - P)`, where `kappa` contains that choice, and in a calculus with `1 ^ 1 = 0` one gets `kappa = 0`. Say "with this choice", and that another choice
multiplies the result by the `kappa` of that proposition. The theorem has the matching statement: `kappa (id - P) = 0` only for `kappa = 0`. The choice should be named on
the owner's card, since the paper leaves it open.

I searched the content pages for `R_int` and found no other page that says it is zero on `SU(2)`. `prop:qou-canonical-action-scale` has `R = 0` for `A = R = Z`, which agrees with
`id - P = 0` there.

How it was checked: the file compiles here on Lean 4.24, with the case of zero added to two inductions and higher limits for the search for instances. The statement is
unchanged and the theorem uses only `propext`, `Classical.choice`, `Quot.sound`. I did not compile on Lean 4.35.

Settled in the draft with sha256 b908b88e6c51; the Lean file is the same as before. Item 2 now says "with this choice of two-forms" and names the scalar `kappa` of
`prop:frobenius-form-variation` for another choice. This is a reading of the mathematics, not an approval to merge; the change of the page needs the owner's card.
