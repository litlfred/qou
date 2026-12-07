---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-011-41-combinatorial-r
section_title: "Combinatorial R"
section_number: 4.1
pages: 10-12
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
tensor representation of the quantum aﬃne algebra Uq( ˆslL) [5, 12]. The combinatorial R is the
quantum R matrix at q = 0. It is a bijection
R = Rℓ,m : Bℓ⊗ Bm→ Bm⊗ Bℓ; x⊗ y↦→y′⊗ x′. (4.1)
To describe it explicitly we set x = ( x1, . . . , xL), y = ( y1, . . . , yL), x′ = ( x′
1, . . . , x′
L) and y′ =
(y′
1, . . . , y′
L). Note that ∑
i xi = ∑
i x′
i = ℓ and ∑
i yi = ∑
i y′
i = m. Given x = (0 , 3, 2, 2, 1) and
y = (2 , 0, 2, 1, 0) for instance, we depict them as the diagram (i) given below. In this paper we
MULTISPECIES TAZRP I 11
will only encounter the case ℓ > m . Then the algorithm [21, Rule 3.11] known as the NY-rule for
ﬁnding x′ and y′ goes as follows:
x =
y = •• •• •
•••
•• •• •
•• •• •
...... ......
•••
•• •• •
= x′
= y′
•• • ••• ••
•• • • •
(i) (ii) (iii)
(i) Choose a dot, say d, in y and connect it to a dot d′ in x to form a pair. d′ should be the
rightmost one among those located strictly left of d. If there is no such dot, take d′ to be
the rightmost one in x, i.e., seek such d′ under the periodic boundary condition . (Dots in
the same box are regarded to be in the same position. If d′ is to be chosen from more than
one dots in a box, any of them can be taken.)
(ii) Repeat (i) for yet unpaired dots until all dots in y are paired to some dots in x.
(iii) Move the l− m unpaired dots in x vertically up to y. The resulting diagrams give x′ and
y′.
In the above example we have x′ = (2 , 1, 3, 2, 0) and y′ = (0 , 2, 1, 1, 1). The lines pairing the
dots are called H-lines2. We note that the NY-rule implies
R(x⊗ y) = y′⊗ x′∈ Bm⊗ Bℓ =⇒ x≥ y′, x′≥ y (4.2)
for ℓ > m , where in general for u = ( u1, . . . , uL), v = ( v1, . . . , vL)∈ ZL, u≥ v is deﬁned by
u− v∈ (Z≥0)L.
Remark 4.1.
(1) In (i) and (ii), the H-lines depend on the order of choosing dots from y. However the ﬁnal
result x′ and y′ are independent of it due to [21, Prop.3.20].
(2) A similar algorithm is known for the case ℓ < m . Rℓ,m is identity for ℓ = m. In any case
Rℓ,mRm,ℓ = id Bm⊗Bℓ holds.
(3) The above rule is close to but slightly diﬀerent from the combinato rial R of the antisym-
metric tensor representation which was identiﬁed [17] with the arrival/ser vice/departure
process relevant to TASEP [8]. In this interpretation one regards t hat time increases hor-
izontally to the left (apart from the periodic boundary condition). T hen the customers
(dots in y) in the present case have to avoid the service (dots in x) that becomes available
simultaneously with their arrival. Another signiﬁcant diﬀerence is, th ere can be multiple
arrival and service at a time reﬂecting the symmetric tensor repre sentation.
(4) The following explicit formula having background in geometric crys tals and soliton cellular
automata [11] is known to hold either for ℓ≥ m or ℓ≤ m [24]:
x′
i = xi + Qi(x, y)− Qi−1(x, y), y ′
i = yi + Qi−1(x, y)− Qi(x, y) ( i∈ ZL),
Qi(x, y) = min
{ k−1∑
j=1
xi+j +
L∑
j=k+1
yi+j| 1≤ k≤ L
}
.
It is customary to depict the relation (4.1) as a vertex:
x x ′
y
y′
✲✻
(4.3)
2 The nomenclature H originates in [4, (2.5)] and [15, (1.1.3)] etc., which has th e meaning of local Hamiltonian
of corner transfer matrices [1].
12 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
One may rotate it arbitrarily. The thick arrows here carry crystals Bℓ or Bm. They are to be
distinguished from the thin arrows carrying a Fock space F which will be used in Section 5.2 and
5.3.
The most signiﬁcant property of the combinatorial R is the Yang-Baxter equation [1]:
(R⊗ 1)(1⊗ R)(R⊗ 1) = (1⊗ R)(R⊗ 1)(1⊗ R)
as maps Bℓ⊗ Bm⊗ Bk→ Bk⊗ Bm⊗ Bℓ for any ℓ, m, k. For example the two sides acting on the
element 0121⊗ 1101⊗ 2000∈ B4⊗ B3⊗ B2 lead to 3
0011 0111 3100
✸❦ ✻
0021 0101 3100
✻ ✸❦
0021 1201 2000
✸❦ ✻
0121 1101 2000
=
0011 0111 3100
✻ ✸❦
0011 0211 3000
✸❦ ✻
0121 0101 3000
✻ ✸❦
0121 1101 2000 (4.4)
Here = means that starting from the same bottom line one ends up wit h the same top line. In this
way one can move the arrows across other vertices without chang ing outer states. This property
will be utilized eﬃciently in the sequel.
Combinatorial R’s form the most systematic examples of the set theoretical solutio ns to the
Yang-Baxter equation [6, 23] connected to the representation t heory of quantum groups, which
have numerous applications [9, 11, 15, 16, 21, 24].
