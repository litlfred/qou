---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-005-24-summability
section_title: "Summability"
section_number: 2.4
pages: 11-12
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
to No the notion of inﬁnite sum.
Deﬁnition 2.9. Let I be a set and (xi : i ∈I) be an indexed family of surreal
numbers. We say that (xi : i ∈I) is summable if S
i S(xi) is reverse well-ordered
and if for each m ∈S
i S(xi) there are only ﬁnitely many i ∈I such that m ∈S(xi).
When (xi : i ∈I) is summable, we deﬁne its sum y := P
i∈I xi as the unique
surreal number such that S(y) ⊆S
i S(xi) and, for every m ∈M,
ym =
 X
i∈I
xi
!
m
=
X
i∈I
(xi)m.
By assumption, for each m there are ﬁnitely many i such that (xi)m̸ = 0, so that
each ym is a well deﬁned real number.
The result is coherent with our previous deﬁnitions: if x ∈No, the family
(xmm : m ∈S(x)) is obviously summable, and its sum P
m xmm in the just deﬁned
sense is exactly x.
12
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
Remark 2.10. The following criterion for summability follows at once from the
deﬁnition: (xi : i ∈I) is summable if and only if there are no injective sequence
n 7→in ∈I and monomials mn ∈S(xin) such that mn ≤mn+1 for every n ∈N.
Remark 2.11. It can be veriﬁed that inﬁnite sums are inﬁnitely associative and
distributive over products, see [Gon86] for the details.
Deﬁnition 2.12. A function F : No →No is strongly linear if for all x =
P
m xmm we have F(x) = P
m xmF(m) (in particular, (xmF(m) : m ∈M) is
summable).
Proposition 2.13. If F : No →No is strongly linear, then for any summable
(xi : i ∈I) the family (F(xi) : i ∈I) is summable and
F
 X
i∈I
xi
!
=
X
i∈I
F(xi).
Proof. We have
F
 X
i∈I
xi
!
= F
 X
m∈M
 X
i∈I
xi
!
m
m
!
=
X
m∈M
X
i∈I
(xi)mF(m) =
X
i∈I
F(xi).
□
