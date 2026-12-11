---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-003-22-field-operations
section_title: "Field operations"
section_number: 2.2
pages: 8-9
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
simplicity as follows:
x + y := {x′ + y, x + y′} | {x′′ + y, x + y′′}
where x′ ranges over the numbers simpler than x such that x′ < x and x′′ ranges over
the numbers simpler than x such that x < x′′; in other words, when x = {x′} | {x′′}
and y = {y′} | {y′′} are the canonical representations of x and y respectively.
The deﬁnition of the product is slightly more complicated:
xy := {x′y + xy′ −x′y′, x′′y + xy′′ −x′′y′′} | {x′y + xy′′ −x′y′′, x′′y + xy′ −x′′y′}.
The ﬁrst expression in the left bracket ensures x′y + xy′ −x′y′ < xy, namely
(x −x′)(y −y′) > 0. The mnemonic rule for the other expressions can be obtained
in a similar way.
Remark 2.4. The deﬁnitions of sum and product are uniform in the sense of
[Gon86, p. 15], namely the equations that deﬁne x + y and xy continue to hold if
we choose arbitrary representations x = A | B and y = C | D (not necessarily the
canonical ones) and we let x′, x′′, y′, y′′ range over A, B, C, D respectively.
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
9
It is well know that these operations, together with the order, make No into
an ordered ﬁeld, which is in fact a real closed ﬁeld (see [Gon86, Thm. 5.10]). In
particular, we have a unique embedding of the rational numbers in No, so we can
identify Q with a subﬁeld of No. The subgroup of the dyadic rationals m
2n ∈Q,
with m, n ∈N, correspond exactly to the surreal numbers s : k →{0, 1} of ﬁnite
ordinal length k ∈N.
The real numbers R can be isomorphically identiﬁed with a subﬁeld of No by
sending z ∈R to the number A | B where A ⊆No is the set of rationals < z
and B ⊆No is the set of rationals > z. This turns out to be a homomorphism,
and therefore it agrees with the previous deﬁnition for z ∈Q. We may thus write
Q ⊂R ⊂No. By [Gon86, p. 33], the length of a real number is at most ω (the
least inﬁnite ordinal). There are however surreal numbers of length ω which are
not real numbers.
The ordinal numbers can be identiﬁed with a subclass of No by sending the
ordinal α to the sequence s : α →{0, 1} with constant value 1. Under this iden-
tiﬁcation, the ring operations of No, when restricted to the ordinals On ⊂No,
coincide with the Hessenberg sum and product of ordinal numbers. On the other
hand, the sequence s : α →{0, 1} with constant value 0 corresponds to the additive
inverse of the ordinal α, namely −α. We remark that x ∈On if and only if x admits
a representation of the form x = A | B with B empty, and similarly x ∈−On if
and only if we can write x = A | B with A empty. Under the above identiﬁcation
of Q as a subﬁeld of No, the natural numbers N ⊆Q are exactly the ﬁnite ordinals.
