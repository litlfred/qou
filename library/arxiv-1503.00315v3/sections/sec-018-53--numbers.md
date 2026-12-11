---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-018-53--numbers
section_title: "-numbers"
section_number: 5.3
pages: 29-30
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
3.1]. They can be deﬁned using again an appropriate notion of magnitude.
Deﬁnition 5.19. Given two elements x, y ∈No with x, y > N, we write
(1) x ⪯K y if x ≤exph(y) for some h ∈N;
(2) x ≺K y if x < logh(y) for all h ∈N;
(3) x ≍K y if logh(y) ≤x ≤exph(y) for some h ∈N.
It is easy to verify that the relation ≍K is an equivalence relation, and that ⪯K
induces a total order on its equivalence classes. The following proposition is also
easy, and its proof is left to the reader.
Proposition 5.20. For all x, y ∈No with x, y > N, x ≍L y implies x ≍K y.
The κ-numbers are a natural class of representatives for the ≍K-classes.
Deﬁnition 5.21 ([KM15, Def. 3.1]). Let x ∈No and let x = {x′} | {x′′} be its
canonical representation. We deﬁne
κx := {expn(0), expn(κx′)} | {logn(κx′′)} ,
where n runs in N. We call κNo the class of the numbers of the form κx.
Remark 5.22. It can be easily veriﬁed that κ0 = ω and κ1 = ε0, where ε0 is the
least ordinal such that ωε0 = ε0; see [KM15, Ex. 3.3].
One can verify that this deﬁnition is uniform, and again that x ≤s y if and only
if κx ≤s κy. One can also see that for every x > N there exists a κy ≤s x such
that κy ≍K x. In particular, κy is the simplest number in its ≍K-equivalence class.
Moreover, x < y implies κx ≺K κy. We refer to [KM15] for more details.
It is proved in [KM15] that logn(κx) is always of the form ωωy, and in particular
belongs to M, showing that the κ-numbers are log-atomic. We rephrase their state-
ment as follows, and we give an extremely short proof exploiting the relationship
between ≍L and ≍K.
Theorem 5.23 ([KM15, Thm. 4.3]). κNo ⊆L.
Proof. Since κx is the simplest number in its ≍K-equivalence class, by Proposition
5.20 it must also be the simplest number in its level. Therefore, by Corollary 5.9,
κx = λ for some λ ∈L, as desired.
□
It was conjectured in [KM15, Conj. 5.2] that κNo generates all the log-atomic
numbers by iterated applications of exp and log. However, we can exhibit numbers
in L that are not of this form.
Proposition 5.24. There are numbers in L that cannot be obtained from numbers
in κNo by ﬁnitely many applications of exp and log.
Proof. As seen in Remark 5.18, there are log-atomic numbers between ω and exp(ω),
such as λ 1
2 . On the other hand, it is easy to verify that no number of the form
logn(κ) or expn(κ), with n ∈N and κ ∈κNo, lies between ω and exp(ω). Indeed,
this is trivial if κ = ω, while if κ′ < ω < κ′′ we have κ′ ≺K ω ≺K κ′′, and in particular
expn(κ′) < ω < exp(ω) < logn(κ′′) for all n ∈N. Therefore, λ 1
2̸ = expn(κ) and
λ 1
2̸ = logn(κ) for all n ∈N and κ ∈κNo, as desired.
□
30
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
For our construction, the κ-numbers that matter are actually the ones of the
form κ−α for α ∈On.
Remark 5.25. If α ∈On, then
κ−α = N | {logn(κ−β) : n ∈N, β < α} ,
namely κ−α is the simplest positive inﬁnite number less than logn(κ−β) for all
n ∈N and β < α. Moreover, if β < α, then κ−β <s κ−α and of course κ−α < κ−β.
Proposition 5.26. The sequence (κ−α : α ∈On) is decreasing and coinitial in
the positive inﬁnite numbers, namely every positive inﬁnite number is greater than
some κ−α. In particular, L is coinitial in the positive inﬁnite numbers.
Proof. Let x > N. We know that x ≍K κy for some y. It now suﬃces to recall
that there exists an α ∈On such that −α < y, and therefore κ−α ≺K κy ≍K x. In
particular, κ−α < x, as desired.
□
