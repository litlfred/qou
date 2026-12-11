---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-017-52-parametrizing-the-levels
section_title: "Parametrizing the levels"
section_number: 5.2
pages: 27-29
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
is a natural way of deﬁning a function λ : No →No>N whose values are the simplest
representatives for the ≍L-equivalence classes.
Deﬁnition 5.12. Let x ∈No and let x = {x′} | {x′′} be its canonical representa-
tion. We deﬁne
λx := {k, exph(k logh(λx′))} |

exph
1
k logh(λx′′)

where h, k range in N∗.
Note that the terms of the left-hand side are increasing in h and k, while those
on the right-hand side are decreasing in h and k.
Proposition 5.13. The function x 7→λx is well deﬁned, increasing, and if x < y,
then λx ≺L λy.
Proof. By abuse of notation we say “λx is well deﬁned” if there exists a (necessarily
unique) function z 7→λz deﬁned for all z ≤s x which satisﬁes the equation in
Deﬁnition 5.12 on its domain of deﬁnition. Obviously, if λx is well deﬁned, then
λx > N and λz is well deﬁned for all z ≤s x. If x = {x′} | {x′′} is a canonical
representation and λx is well deﬁned, then
{k, exph(k logh(λx′))} < λx <

exph
1
k logh(λx′′)

for all h, k ∈N∗. By deﬁnition of ≺L, it follows that λx′ ≺L λx and λx ≺L λx′′.
Therefore, if λx and λy are both well deﬁned and y <s x, then
x < y ⇐⇒λx ≺
L λy,
y < x ⇐⇒λy ≺
L λx.
The above equivalences then hold even without the assumption y <s x, since we
can always ﬁnd some z between x and y with z ≤s x, y.
28
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
To prove that λx is well deﬁned for every x we proceed by induction on simplicity.
Consider the canonical representation x = {x′} | {x′′}. By inductive hypothesis we
can assume that all λx′, λx′′ are well deﬁned and therefore, by the above arguments,
λx′, λx′′ > N and λx′ ≺L λx′′. By deﬁnition of ≺L it follows that k logh(λx′) <
1
k logh(λx′′) for all h, k ∈N∗, hence
exph(k logh(λx′)) < exph
1
k logh(λx′′)

for all h, k ∈N∗. By the comment after Deﬁnition 5.12, this implies that the convex
class associated to the deﬁnition of λx is non-empty, and therefore λx is also well
deﬁned.
□
Remark 5.14. It is immediate to see that x ≤s y if and only if λx ≤s λy.
Corollary 5.15. The deﬁnition of λx is uniform.
Proof. The uniformity follows easily from the fact that if x < y, then λx ≺L λy.
□
In the same way one proves that every surreal number x is in the same archimedean
class of some ωy, we can prove that every x > N is in the same level of some λy.
Proposition 5.16. For every x ∈No with x > N there is a (unique) y ∈No such
that x ≍L λy and λy ≤s x. In particular, λy is the simplest number in its level.
Proof. Since x is positive inﬁnite, its canonical representation is of the form x =
N ∪A | B, where A is greater than N. By induction on simplicity, we can assume
that every element c ∈A ∪B is in the same level of some λz ≤s c. Deﬁne F = {z :
(∃a ∈A)(a ≍L λz)} and G = {z : (∃b ∈B)(b ≍L λz)}. Note that F and G are sets.
We distinguish a few cases.
If F̸ < G, there are z ∈F, w ∈G with z ≥w, whence λz ≥λw. Let a ∈A and
b ∈B be such that a ≍L λz ≤s a and b ≍L λw ≤s b. Since a < x < b and the levels
are convex, we immediately get that λz = λw (so z = w) and x ≍L a ≍L λz. In
particular, x ≍L λz ≤s a <s x, and we are done.
Suppose now that F < G. If x ≍L λy for some y ∈F ∪G, we are done, so
assume otherwise. We must have [λy′] < x < [λy′′] for every y′ ∈F, y′′ ∈G. By
inductive hypothesis, we have A ⊂S
y′∈F [λy′] and B ⊂S
y′′∈G[λy′′]. Therefore, if
we let y := F | G, we have x = N ∪A | B = N ∪S
y′∈F [λy′] | S
y′′∈G[λy′′] = λy, and
we are done.
□
Corollary 5.17. We have L = λNo = {λx : x ∈No}.
Proof. By Corollary 5.9 and Proposition 5.16, both classes L and λNo are exactly
the class of the simplest numbers in each level, and therefore they are equal.
□
Remark 5.18. It is easy to verify that λ0 = ω and λ1 = exp(ω).
Indeed, by deﬁnition we have λ0 = {k} | ∅for k ranging in N, hence λ0 = ω.
It follows that λ1 = {k, exph(k logh(ω))} | ∅for h, k ranging in N. We observe
that exp(ω) is log-atomic and exp(ω) ≻L ω, hence exp(ω) > exph(k logh(ω)) for all
h, k ∈N. It follows that λ1 ≤s exp(ω). On the other hand, by Theorem 3.8 we
have exp(ω) =

ωk	
| ∅for k ranging in N. Since λ1 > ωk = exp(k log(ω)) for all
k ∈N, we get exp(ω) ≤s λ1, hence λ1 = exp(ω), as desired.
With a similar argument, one can verify that λn = expn(ω) and λ−n = logn(ω)
for all n ∈N. It follows, for instance, that there exist several log-atomic numbers
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
29
between ω and exp(ω), such as λ 1
2 , and in particular several levels between [ω] and
[exp(ω)].
