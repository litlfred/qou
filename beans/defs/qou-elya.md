---
# qou-elya
$schema: bean/1.0.0
title: "Hilbert space completion of the Markov trace on the Hecke tower"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T03:49:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21475

Page: algebraic-gns-completion.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (read 2027-01-02 at dead94eb323c, one clause open); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at dead94eb323c: `rem:algebraic-gns-completion` against `markov_hilbert_space_every_item`.

Agree, and the mathematics of the page is correct: the star with its uniqueness, the uniqueness of the trace and the second trace `s_i -> q`, positivity,
the weights (`weight` is the quantum integer of `l1 - l2 + 1`), the null ideal as the kernel of the maps to the Temperley-Lieb algebras, and the
separable Hilbert space with the bounded `*`-representation and its kernel.

One clause is open. The page makes three claims that the named theorem does not state, although lemmas have them. (a) The displayed formula
`tr(x* x) = sum_a k_a |x e_a|^2`, with `k_a` a product of `n` positive factors `q^(+-1)/(q + q^-1)`. (b) An element of `H_n(q)` is null exactly if it acts
as zero on the `n`-th tensor power of `C^2`. (c) The explicit null element `sum_w (-q)^(-l(w)) T_w` of `H_3(q)`, and the value
`1 + 2q^-2 + 2q^-4 + q^-6` on it; the theorem only says that some non-zero null element exists. Please add them to the theorem.

How it was checked: the theorem compiles here on Lean 4.24 in the version before the port (commit 887061bd1bf9) and uses only `propext`,
`Classical.choice`, `Quot.sound`. Its statement is the same at dead94eb323c; I compared the texts. I did not compile the Lean 4.35 version.
