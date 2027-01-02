---
# qou-elyd
$schema: bean/1.0.0
title: "Bar-involution remark on c5: coupling and Markov weight from the relations"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T04:31:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21478

Page: braids-and-knots/bar-involution-c5-algebraic-identities.

## Done when
- [ ] One Lean theorem states the corrected claims.
- [ ] Second reading (signed 2027-01-02 at 189f25cd8f47); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at dead94eb323c: `rem:bar-involution-c5-algebraic-identities` against `half_step_identities_every_item`.

Agree. The factorisation of `h`; the coupling, where I checked the eight scalar equations by hand; `b c = 1 - 1/[2]^2` and the converse; `c_5` and its value
`-5/4` at `q = 1`; the solution of the weight equations. The step "not 1/z" is correct in the new wording with `u > 0` and `u^2 = q`: the equation is
`u^7 + u^5 - u^4 - 1 = 0`, the factorisation is right, and `u = 1` is the same as `q = 1`. Only the page changed here, not the Lean file.

One clause is open. The page says that the Markov trace is `y3 chi(3) + y21 chi(2,1) + y111 chi(1^3)`. The theorem has four equations whose
coefficients are the values of the characters on `1`, `s0`, `s0 s1`, `s0 s1 s0`, but it does not say that they are values of characters. Please state the item
with the characters: the two homomorphisms `s_i -> q` and `s_i -> -q^-1` and the trace of the two-dimensional representation, as an equality of linear
functionals on `H_3(q)`.

How it was checked: the theorem compiles here on Lean 4.24 in the version before the port (commit 409ce42ff3) and uses only `propext`,
`Classical.choice`, `Quot.sound`. Its statement is the same at dead94eb323c; I compared the texts. I did not compile the Lean 4.35 version.

Settled at 189f25cd8f47. The weights are now stated with the characters: `s_i -> q`, `s_i -> -q^-1` and the trace of the two-dimensional representation, as an equality of
functionals on `H_3(q)`, in both directions. The theorem also gives a representation for every factorisation `b c = 1 - 1/[2]^2`.
How it was checked: I compiled the changed files here on Lean 4.24, without changes, on the older versions of the files below them. The theorems use only
`propext`, `Classical.choice`, `Quot.sound`. I did not compile on Lean 4.35. The author reports the build of the dependent files as unfinished.
