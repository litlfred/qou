---
doc_id: arxiv-1302.6298v3
doc_title: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆"
section_id: sec-014-44-g2-case
section_title: "G2 case"
section_number: 4.4
pages: 12-13
source_pdf: arxiv-1302.6298v3.pdf
source_sha256: ea50f3161eece08c
toc_source: outline
doc_brief: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆ — For a finite-dimensional simple Lie algebra g, let U + q (g) be the positive part of the"
---
We have (q1,q 2) = (q,q 3). Let T = (tij)1≤i,j≤7 be the 7× 7 matrix of the generators of Aq(G2).
We use Oscq3 =⟨A+, A−, K⟩ in addition to Osc q =⟨a+, a−, k⟩ (16). The fundamental repre-
sentationsπi :Aq(G2)→ End(Fqi) (i = 1, 2) are given by
π1(T ) =


µ1a− α1k 0 0 0 0 0
−qα−1
1 kµ−1
1 a+ 0 0 0 0 0
0 0 ( µ1a−)2 [2]1α1µ1k a− (α1k)2 0 0
0 0 −qα−1
1 µ1a− k a −a+− k2 α1µ−1
1 k a+ 0 0
0 0 ( qα−1
1 k)2 −[2]1(α1µ1)−1k a+ (µ−1
1 a+)2 0 0
0 0 0 0 0 µ1a− α1k
0 0 0 0 0 −qα−1
1 kµ−1
1 a+


,
π2(T ) =


1 0 0 0 0 0 0
0 µ2A− α2K 0 0 0 0
0 −q3α−1
2 K µ−1
2 A+ 0 0 0 0
0 0 0 1 0 0 0
0 0 0 0 µ2A− α2K 0
0 0 0 0 −q3α−1
2 K µ−1
2 A+ 0
0 0 0 0 0 0 1


, (27)
where αi, µi are nonzero parameters and [2] 1 =q +q−1 as defined after (4).
PBW Bases and Quantized Algebra of Functions 13
The Weyl group W =⟨s1,s 2⟩ is the Coxeter system with the relations
s2
1 =s2
2 = 1, s 2s1s2s1s2s1 =s1s2s1s2s1s2.
Thus we have the isomorphism π212121≃ π121212. Let Φ be the corresponding intertwiner and
denote by F the checked intertwiner Φ∨
π212121Φ = Φπ121212, π 212121F =Fπ′
212121, π ′
212121 =P16P25P34π121212P16P25P34,
F = ΦP16P25P34∈ End(Fq3⊗Fq⊗Fq3⊗Fq⊗Fq3⊗Fq). (28)
Define the matrix elements of F and its parameter-free part F by
F|i,j,k,l,m,n ⟩ =
∑
a,b,c,d,e,f
Fabcdef
ijklmn|a,b,c,d,e,f ⟩,
Fabcdef
ijklmn =µ3c−3k+d−l+3e−3m
1 µ2k−2c+l−d+3m−3e+n−f
2 Fabcdef
ijklmn.
Then the following properties are valid for F = (Fabcdef
ijklmn):
Fabcdef
ijklmn∈ Z[q],
Fabcdef
ijklmn = 0 unless
( a +b + 2c +d +e
b + 3c + 2d + 3e +f
)
=
( i +j + 2k +l +m
j + 3k + 2l + 3m +n
)
, (29)
F−1 = F, Fabcdef
ijklmn = (q6)i(q2)j(q6)k(q2)l(q6)m(q2)n
(q6)a(q2)b(q6)c(q2)d(q6)e(q2)f
Fijklmn
abcdef. (30)
Due to (29), F is the infinite direct sum of finite-dimensional matrices. The formula for
Fabcdef
ijklmn|q=0 can be deduced by the ultradiscretization (tropical form) of [3, Theorem 3.1(c)].
Although a tedious algorithm can be formulated for calculating any given Fabcdef
ijklmn by using (28),
an explicit formula for it is yet to be constructed.
Example 3. The following is the list of all the nonzero Fabcdef
010101:
F000200
010101 =q4(
1−q2)(
1−q2−q4−q6)
,
F001001
010101 =−q
(
1−q2)(
1−q2−q4 +q8 +q10)
,
F010010
010101 =−q
(
1−q2)(
1−q2−q4 +q8 +q10)
,
F010101
010101 = 1− 2q2 + 2q6 + 3q8− 2q12− 2q14−q16,
F020002
010101 =q4(
−2 + 2q6 +q8 +q10)
,
F100011
010101 =−q3(
1−q2)(
1−q6−q8)
,
F100102
010101 =q
(
1−q2−q4−q6 +q10 +q12 +q14)
,
F200004
010101 =q4,
F110003
010101 =q
(
1−q +q2)(
1 +q +q2)(
1−q2−q8)
.
