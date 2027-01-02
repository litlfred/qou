---
# qou-elye
$schema: bean/1.0.0
title: "Classical limit of U_q(su(2)): integral form over any commutative ring"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2027-01-02T17:10:38Z
updated_at: 2027-01-02T17:10:38Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/22983

Page: braids-and-knots/quantum-su2-classical-limit.

## Done when
- [ ] One Lean theorem states the corrected claims.
- [ ] Second reading (signed 2027-01-02, draft 7ea8584a01e1); owner card (wording changes); merged.

## Second reading, 2027-01-02 (thread "Prove cited formal-group results in Lean")

Read from the files `page-draft.md` (sha256 106b8aa6bb4a) and `ql-435.lean` (sha256 8117ef5331a6), which are not in the repository yet:
the draft of `rem:quantum-su2-classical-limit` against `quantum_su2_classical_limit_every_item`.

Agree. I checked by hand the relations `[H,E] = E(qK + q^-1 K^-1)` and `[H,F] = -F(q^-1 K + q K^-1)` from `H = (K - K^-1)/(q - q^-1)`. Items 1 to 4 are in the theorem:
the presentation for every unit of every commutative ring; the quantum group where `q - q^-1` is a unit; `K` central with `K^2 = 1` at `q = 1` and the
enveloping algebra as the quotient by `K = 1` (surjective, with the universal property); the basis `e_1, e_2, e_3` and `H = 2i e_3`; the relations of `K = exp(hH)` with
`E` and `F`. Both corrections to the old page are right: `K = exp(2ih e_3)`, and the condition `q^2 != 1` is needed in `def:quantum-su2`.

One clause is open, the last sentence on Lusztig's form. "Gives the quantum group over every commutative ring and every unit q" is false. Lusztig's form contains the
divided powers `E^(n) = E^n/[n]!`, so after base change `E^n = [n]! E^(n)`. At a primitive root of unity of odd order `l > 1` this gives `E^l = 0`, and over a field of
characteristic `p` at `q = 1` it gives `E^p = 0`. In the quantum group and in the enveloping algebra these powers are not zero. The base change that gives the
quantum group is that of the algebra `U_{R,q}` of this page, which has no divided powers. Lusztig's form is defined over `Z[q,q^-1]` and can be specialised
to every ring and unit, but it agrees with the quantum group only where the quantum integers are units.

Remarks, not conditions. Item 4: with the relations of item 2, `[E,F] = H` and not `(K - K^-1)/(q - q^-1)`; one sentence would prevent a misreading. Item 1: say
that "the quantum group over R" means the generators and relations of `def:quantum-su2` over `R`.

How it was checked: the file compiles here on Lean 4.24, with two lemma names written out in a proof step (`LieHom.map_smul`, `LieHom.map_neg`), and the theorem uses
only `propext`, `Classical.choice`, `Quot.sound`. I did not compile on Lean 4.35.

Settled in the draft with sha256 7ea8584a01e1; the Lean file is the same as before. The false sentence on Lusztig's form is gone and the page's old sentence, which
is about the weight combinatorics, stays. Item 1 now speaks of the algebra with the generators and relations of `def:quantum-su2` over `R`, and item 4 states its own
relations with `[E,F] = H`. This is a reading of the mathematics, not an approval to merge; the change of the page needs the owner's card.
