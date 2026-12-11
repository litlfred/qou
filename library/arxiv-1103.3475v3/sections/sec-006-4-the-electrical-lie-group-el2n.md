---
doc_id: arxiv-1103.3475v3
doc_title: "ELECTRICAL NETWORKS AND LIE THEORY"
section_id: sec-006-4-the-electrical-lie-group-el2n
section_title: "The electrical Lie group EL2n"
section_number: 4
pages: 6-7
source_pdf: arxiv-1103.3475v3.pdf
source_sha256: 1f702878e28472db
toc_source: outline
doc_brief: "ELECTRICAL NETWORKS AND LIE THEORY — We introduce a new class of “electrical” Lie groups."
---
LetEL2n be a split real Lie group with Lie algebra el2n. For concreteness, we shall choose
EL2n to be the real symplectic group, but we will use the notation EL2n to remind the
reader that the generators we consider are associated to the pr esentation of el2n, rather than
the usual presentation of sp2n. Let ui(a) = exp(aei) denote the the one-parameter subgroups
corresponding to the generators of el2n.
Theorem 4.1. The elements ui(a) satisfy the relations
(1) ui(a)ui(b) = ui(a +b),
(2) ui(a)uj(b) = uj(b)ui(a), if |i −j|> 1;
(3) ui(a)uj(b)ui(c) = uj(bc/(a +c +abc))ui(a+c+abc)uj(ab/(a +c +abc)), if |i−j| = 1.
Proof. The ﬁrst two relations are clear. For the third, observe that for e ach 1 ≤i ≤ 2i − 1,
the elements ei, ei+1, and [ ei,e i+1] are the usual Chevalley generators of a Lie subalgebra
isomorphic to sl2. Thus we can verify the relation inside SL2(R):
(
1 a
0 1
) (
1 0
b 1
) (
1 c
0 1
)
=
(
1 +ab a +c +abc
b 1 +bc
)
=
(
1 0
bc/(a +c +abc) 1
) (
1 a +c +abc
0 1
) (
1 0
ab/(a +c +abc) 1
)
.
□
Remark 4.1. There is a one-parameter deformation which connects the relation Theorem
4.1(3) with Lusztig’s relation [Lus] in total positivity:
(2) ui(a)uj(b)ui(c) = uj(bc/(a +c))ui(a +c)uj(ab/(a +c)).
Consider the associative algebra Uτ (el2n) where the generators ε1,ε 2,...,ε 2n satisfy the fol-
lowing deformed Serre relations:
• εiεj =εjεi if |i −j|> 1;
• εiεjεi =τε i + (ε2
iεj +εjε2
i )/2, if |i −j| = 1.
This is a one-parameter family of algebras which at τ = 0 reduces to U(n+), where sl2n+1 =
n− ⊕ h ⊕ n+ is the Cartan decomposition, while at τ = 1 it gives the universal enveloping
algebraU(el2n) of the electrical Lie algebra. For Uτ (el2n), the “braid move” for the elements
exp(aεi) then takes the form
ui(a)uj(b)ui(c) = uj(bc/(a +c +τabc ))ui(a +c +τabc )uj(ab/(a +c +τabc )) if |i −j| = 1.
Atτ = 0 this reduces to (2), and at τ = 1 it is the relation Theorem 4.1(3).
6
