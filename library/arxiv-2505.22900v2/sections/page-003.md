---
doc_id: arxiv-2505.22900v2
doc_title: "A Closer Look at Chapoton's q-Ehrhart Polynomials"
section_id: page-003
section_title: "Page 3"
section_number: null
pages: 3-3
source_pdf: arxiv-2505.22900v2.pdf
source_sha256: 3ffcb8637132df40
toc_source: undetermined
doc_brief: "A Closer Look at Chapoton's q-Ehrhart Polynomials — If P is a lattice polytope (i.e., P is the convex hull of finitely many integer points in Rd ), Ehrhart’s famous theorem (1962) asserts that the"
---
A CLOSER LOOK AT CHAPOTON’Sq-EHRHART POLYNOMIALS 3
Theorem 3.Each pole of ρλ
v (q)(defined in (1)) is an nth root of unity where n =|λ(g(w− v))| for
some adjacent vertexw.
Theorem 2 can easily be restated in terms of the coefficients of the Chapoton polynomials:
Corollary 4.If P is a lattice polytope and λ is an integral form that is generic and positive with respect
toP, then
chaλ
P(q,x) =
maxλ(v)
∑
k=0
(q−1) k
∑
vvertex ofP
λ(v)
k

ρλ
v (q)xk
whereρ λ
v (q)is the rational function defined in(1).
Corollary 5.If P is a lattice polytope and λ is an integral form that is generic and positive with respect
toP, then the leading coefficient of chaλ
P(q,x )is( q− 1)λ(v)ρλ
v (q)wherevis the vertex of P that
maximizesλ(v).
In [8, Section 4.1], Chapoton suggests to compute chaλ
P(q, 1
1−q ) (and does so in the case when
P is an order polytope), as an analogue of computing ehrλ
P(q,t ) in the limit as t→∞ . Theorem 2
immediately yields this evaluation:
Corollary 6.If P is a lattice polytope and λ is an integral form that is generic and positive with respect
toP, then
chaλ
P

q, 1
1−q

=
(
ρλ
0 (q)if0is a vertex ofP,
0otherwise.
The interpretation t→∞ is reflected in this formula: in the first case, P becomesK0 ast→∞ ,
whereas in the second case,Pwanders off into the horizon. 1
Our next result follows from Corollary 4; it was implicitly already proved in [8].
Corollary 7.If P is a lattice polytope and λ is an integral form that is generic and positive with respect
toP, then the constant term ofcha λ
P(q,x)is1.
Chapoton [8] also proved the following combinatorial reciprocity theorem, which lifts the classic
Ehrhart–Macdonald reciprocity theorem [13] into the q-world. We will show that it easily follows from
Theorem 2.
Theorem 8(Chapoton).If P is a lattice polytope and λ is an integral form that is generic and positive
with respect toP, then
(−1)dimP chaλ
P

1
q,[−t] 1
q

= chaλ
P◦ (q,[t]q).
Equivalently,
(−1)dimP chaλ
P

1
q,−qx

= chaλ
P◦(q,x).
Ehrhart counting functions can be considered also forrationalpolytopes, whose vertices are in Qd .
Ehrhart [10] proved that in this case ehrP(t) is aquasipolynomial, i.e., there exist p∈Z >0 such
that ehrP(kp +r ) is a polynomial in k, for 0≤r <p . (These polynomials are theconstituentsof the
quasipolynomial ehrP(t).) Moreover, one can choose p to be thedenominatorof P, i.e., the smallest
p such that pP is a lattice polytope. We prove the following rational analogues of Theorems 1 and 3:
1To the Ehrhart experts, we remark that cha λ
P (q,x) is not translation invariant.
