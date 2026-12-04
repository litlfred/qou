---
doc_id: arxiv-1302.6298v3
doc_title: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆"
section_id: sec-012-42-a2-case
section_title: "A2 case"
section_number: 4.2
pages: 10-11
source_pdf: arxiv-1302.6298v3.pdf
source_sha256: ea50f3161eece08c
toc_source: outline
doc_brief: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆ — For a finite-dimensional simple Lie algebra g, let U + q (g) be the positive part of the"
---
Let T = (tij)1≤i,j≤3 be the 3× 3 matrix of the generators of Aq(A2). The fundamental repre-
sentationsπi :Aq(A2)→ End(Fq) (i = 1, 2) are given by
π1(T ) =


µ1a− α1k 0
−qα−1
1 k µ−1
1 a+ 0
0 0 1

, π 2(T ) =


1 0 0
0 µ2a− α2k
0 −qα−1
2 k µ−1
2 a+

, (19)
where αi, µi are nonzero parameters.
The Weyl group W =⟨s1,s 2⟩ is the Coxeter system with the relations
s2
1 =s2
2 = 1, s 1s2s1 =s2s1s2.
Thus we have the isomorphism π121≃π212. Let Φ be the corresponding intertwiner and denote
byR the checked intertwiner Φ∨ explained after (1)
π121Φ = Φπ212, π 121R =Rπ′
212, π ′
212 =P13π212P13, R = ΦP13∈ End
(
F⊗3
q
)
.
For example π′
212(tij) =∑
k,lπ2(tl,j)⊗π1(tk,l)⊗π2(tik). Define the matrix elements of R and
its parameter-free part R by
R|i,j,k⟩ =
∑
a,b,c
Rabc
ijk|a,b,c⟩, R abc
ijk =µa−j+k
1 µb−a−k
2 Rabc
ijk.
PBW Bases and Quantized Algebra of Functions 11
Then the following properties are valid for R = (Rabc
ijk ) [13]:
Rabc
ijk∈ Z[q], Rabc
ijk = 0 unless ( a +b,b +c) = (i +j,j +k), (20)
R−1 = R, Rabc
ijk = Rcba
kji, Rabc
ijk = (q2)i(q2)j(q2)k
(q2)a(q2)b(q2)c
Rijk
abc, (21)
Rabc
ijk|q=0 =δi,b+(a−c)+δj,min(a,c)δk,b+(c−a)+. (22)
Here (q2)a =
a∏
m=1
(1−q2m) and (y)+ = max(0,y ). Due to (20), R is the infinite direct sum of
finite-dimensional matrices. An explicit formula of Rabc
ijk was obtained in [10] (unfortunately with
misprint) and in [1, equation (59)] (in a different context and gauge including square roots). The
formula exactly matching the present convention is [13, equation (2.20)]. The R satisfies [10]
the tetrahedron equation (2).
Example 1. The following is the list of all the nonzero Rabc
314:
R041
314 =−q2(
1−q4)(
1−q6)(
1−q8)
,
R132
314 =
(
1−q6)(
1−q8)(
1−q4−q6−q8−q10)
,
R223
314 =q2(
1 +q2)(
1 +q4)(
1−q6)(
1−q6−q10)
,
R314
314 =q6(
1 +q2 +q4−q8−q10−q12−q14)
,
R405
314 =q12.
Thus Rabc
314|q=0 =δa,1δb,3δc,2 in agreement with (22).
