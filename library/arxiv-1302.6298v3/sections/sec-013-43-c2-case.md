---
doc_id: arxiv-1302.6298v3
doc_title: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆"
section_id: sec-013-43-c2-case
section_title: "C2 case"
section_number: 4.3
pages: 11-12
source_pdf: arxiv-1302.6298v3.pdf
source_sha256: ea50f3161eece08c
toc_source: outline
doc_brief: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆ — For a finite-dimensional simple Lie algebra g, let U + q (g) be the positive part of the"
---
We have (q1,q 2) = (q,q 2). Let T = (tij)1≤i,j≤4 be the 4× 4 matrix of the generators of Aq(C2).
We use Oscq2 =⟨A+, A−, K⟩ in addition to Osc q =⟨a+, a−, k⟩ (16). The fundamental repre-
sentationsπi :Aq(C2)→ End(Fqi) (i = 1, 2) are given by
π1(T ) =


µ1a− α1k 0 0
−qα−1
1 k µ−1
1 a+ 0 0
0 0 µ1a− −α1k
0 0 qα−1
1 k µ−1
1 a+

,
π2(T ) =


1 0 0 0
0 µ2A− α2K 0
0 −q2α−1
2 K µ−1
2 A+ 0
0 0 0 1

, (23)
where αi, µi are nonzero parameters.
The Weyl group W =⟨s1,s 2⟩ is the Coxeter system with the relations
s2
1 =s2
2 = 1, s 2s1s2s1 =s1s2s1s2.
Thus we have the isomorphismπ2121≃π1212. Let Φ be the corresponding intertwiner and denote
byK the checked intertwiner Φ∨
π2121Φ = Φπ1212, π 2121K =Kπ′
2121, π ′
2121 =P14P23π1212P14P23,
K = ΦP14P23∈ End(Fq2⊗Fq⊗Fq2⊗Fq).
12 A. Kuniba, M. Okado and Y. Yamada
Define the matrix elements of K and its parameter-free part K by
K|i,j,k,l ⟩ =
∑
a,b,c,d
Kabcd
ijkl|a,b,c,d ⟩, K abcd
ijkl =µ2(c−k)
1 µb−j
2 Kabcd
ijkl.
Then the following properties are valid for K = (Kabcd
ijkl ) [13]:
Kabcd
ijkl ∈ Z[q], Kabcd
ijkl = 0 unless ( a +b +c,b + 2c +d) = (i +j +k,j + 2k +l), (24)
K−1 = K, Kabcd
ijkl = (q4)i(q2)j(q4)k(q2)l
(q4)a(q2)b(q4)c(q2)d
Kijkl
abcd, (25)
Kabcd
ijkl|q=0 =δi,a′δj,b′δk,c′δl,d′, (26)
a′ =x +a +b−d, b ′ =c +d−x− min(a,c +x),
c′ = min(a,c +x), d ′ =b + (c−a +x)+, x = (c−a + (d−b)+)+.
Due to (24), K is the infinite direct sum of finite-dimensional matrices. An explicit formula of
Kabcd
ijkl is available in [13, equations (3.27), (3.28)]. This K and R in Section 4.2 satisfy [13] the
3D reflection equation (3).
Example 2. The following is the list of all the nonzero Kabcd
2110:
K1300
2110 =q8(
1−q8)
,
K2110
2110 =−q4(
1−q8 +q14)
,
K2201
2110 =−q6(
1 +q2)(
1−q2 +q4−q6−q10)
,
K3011
2110 = 1−q8 +q14,
K3102
2110 =−q10(
1−q +q2)(
1 +q +q2)
,
K4003
2110 =q4.
Thus Kabcd
2110|q=0 =δa,3δb,0δc,1δd,1 in agreement with (26).
