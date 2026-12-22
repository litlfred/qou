---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-046-106-proof-of-proposition-101
section_title: "Proof of Proposition 10.1"
section_number: 10.6
pages: 64-65
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
Proof. Letα =⟨Ω, Σ⟩ be an exponential period for the log-pair ( X,Y ) over
f. We want to express it as a naive exponential period.
We work with the hypercovers U• and Y• as in Section 10.3. By deﬁni-
tion, Σ ∈ H rd
n (X,Y,f ). We compute rapid decay homology via the com-
plex S∆
∗ (X,Y,f ) of Proposition 10.9. By deﬁnition this means that the
cohomology class Σ is represented by a tuple ( σbc)∈ ⨁ S∆
a (Ub∩Yc) with
a +b +c =n− 1, b≥ 0, c≥− 1.
Also by deﬁnition, Ω is represented by a cycle in Ω∗(Cone(U•∩Y•→U•)),
i.e., a tuple ( ωbc)∈ ⨁ Ωa(Ub∩Yc) with a +b +c = n− 1, b≥ 0, c≥− 1
(again we use the convention that Y−1 = X). By deﬁnition of the period
pairing, the value ⟨Ω, Σ⟩ is obtained by taking a linear combination of the
integrals ∫
σbc
e−fωbc.
Each of theσbc is a linear combination ofk0-semi-algebraic simplices globally
of class C 1 with values in B♯(Ub∩Yc)⊂B◦(Ub∩Yc).
Recall that naive exponential periods form an algebra, henc e it suﬃces to
show that the integrals for the individual simplices deﬁne n aive exponential
periods.
Let U = Ub∩Yc⊂ AN, ω = ωbc∈ Ωa(U). Let T : ¯∆a→ B♯(U,f ) be a
k0-semi-algebraic C 1-simplex. Let G =T ( ¯∆a)∩U an. We equip it with the
pseudo-orientation induced from ∆a. It is a closed k0-semi-algebraic subset
of CN because U is aﬃne and the inclusion U an → B♯
¯U(U,f ) is k0-semi-
algebraic. Moreover, as U is aﬃne, f|G is the restriction of a polynomial in
k[X1,...,X N] to G andω|G the restriction of an algebraic diﬀerential form.
We need to check the condition on f(G). The closure ¯G = T ( ¯∆a)⊂
B♯(U,f ) is compact, hence so is its image in B♯ = C∪{ 1∞}. This implies
that f(G)⊂ C is contained in a strip Sr,s as we want. Compactness of ¯G
EXPONENTIAL PERIODS AND O-MINIMALITY 65
also implies that the map ¯G→ ˜P1 is proper. The preimage of the circle at
inﬁnity is precisely ¯G /integerdivideG, hence f : G→ C is also proper.
Therefore our α is a linear combination of numbers of the form
∫
¯∆ a
e−f ◦TT ∗ω =
∫
G
e−fω,
which are naive exponential periods. □
