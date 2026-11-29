---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-007-26-the-omega-map
section_title: "The omega-map"
section_number: 2.6
pages: 12-13
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
class M of monomials can be parametrized in a rather canonical way by the surreal
numbers themselves.
Deﬁnition 2.15 ([Con76, p. 31]). Given x ∈No, we let
ωx := {0, kωx′} |
 1
2k ωx′′
where k ranges over the natural numbers, x′ ranges over the surreal numbers such
that x′ <s x and x′ < x, and x′′ over the surreal numbers such that x′′ <s x and
x < x′′.
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
13
As in the case of the ring operations, the above deﬁnition is uniform, namely
if x = A | B is any representation of x, the equation in the deﬁnition of ωx
remains true if we let x′, x′′ range over A, B respectively. The following remark
follows at once from the fact that for x ≤s y the convex class associated to the
above representation of ωx includes the convex class associated to the corresponding
representation of ωy.
Remark 2.16. If x ≤s y, then ωx ≤s ωy.
Fact 2.17 ([Con76, Thms. 19 and 20], [Gon86, Thms. 5.3 and 5.4]). The map
x 7→ωx is an isomorphism from (No, +, <) to (M, ·, <). In particular, ωx is the
simplest positive representative of its archimedean class, ω0 = 1 and ωx+y = ωx·ωy.
From the equalities No = R((M)) and M = ωNo we obtain
No = R((ωNo)),
namely every surreal number x can be written uniquely in the form
x =
X
y∈No
ayωy
where ay ∈R and ay̸ = 0 if and only if ωy is in the support of x. This representation
is called the normal form of x and it coincides with Cantor’s normal form when
x ∈On ⊂No.
