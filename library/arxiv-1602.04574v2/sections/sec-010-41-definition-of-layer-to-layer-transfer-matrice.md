---
doc_id: arxiv-1602.04574v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS: II. HA T RELATION AND TETRAHEDRON EQUATION"
section_id: sec-010-41-definition-of-layer-to-layer-transfer-matrice
section_title: "Definition of layer to layer transfer matrices"
section_number: 4.1
pages: 8-9
source_pdf: arxiv-1602.04574v2.pdf
source_sha256: 8d11e367a3ac9634
toc_source: outline
---
with the arrays b = ( b1, . . ., bn), j = ( j1, . . ., jn) ∈ (Z≥0)n and a = ( a1, . . ., am), i = ( i1, . . ., im) ∈
(Z≥0)m, we introduce T (z)a,b
i,j ∈ A⊗mn
q by
T (z)a,b
i,j =
∑
✲✲
✲
✲✲
✻✻✻✻
b1 b2 ... bn
j1 j2 ... jn
a1
a2
...
am
i1
i2
...
im
✲✻i a
b
j
= ˆRab
ij (z) in (3.3).
(4.2)
The sum here is taken with respect to all the internal edges over Z≥0. It is the “partition function”
of a 2D vertex model with ﬁxed boundary condition. The “Boltzmann weight” of a conﬁguration
is the tensor product of ˆRab
ij (z) ∈ Aq (3.3) attached to each vertex 9. It is naturally regarded as an
element in End( F ⊗mn) by (3.1). By using T (z)a,b
i,j , we deﬁne the main object of our study:
T(z)b
i = χ′
b χi
∑
a, j
χ′
a χj T (z)a,b
i,j , (4.3)
where the sum ranges over all a = ( a1, . . . , am) ∈ (Z≥0)m and j = ( j1, . . . , jn) ∈ (Z≥0)n. This is
the partition function of a 2D vertex model with the NW-ﬁxed and th e SE-free boundary condition
with the extra Boltzmann weight χ′
bχiχ′
aχj attached to the boundary edges. The T(z)b
i ∈ A⊗mn
q
is also regarded as an element in End( F ⊗mn).
The diagram for ˆRab
ij (z) in (4.2) is to be understood as the 2D projection of the actual 3D v ertex
in (3.4). When emphasizing this aspect, we employ more 3D looking diagr ams. For instance (4.3)
with ( m, n) = (3 , 4) is depicted as the layer in the cubic lattice as
T(z)b
i = χ′
b χi
∑
a, j
χ′
a χj
i1
i2
i3
a1
a2
a3
b1 b2 b3 b4
j1 j2 j3 j4
✲
✲
✲
✻ ✻ ✻ ✻
✰
✰
✰
✰
✰
✰
✰
✰
✰
✰
✰
✰
(4.4)
All the vertices here are penetrated from back to face by the blue arrows carrying the independent
copies of the Fock space as (3.4). The sum is taken not only for a = (a1, a2, a3) and j = (j1, j2, j3, j4)
but also for all the internal edges. In this way, one may either view t he T(z)b
i as a partition function
of the Aq-valued 2D vertex model, or as a layer to layer transfer matrix of th e 3D lattice model
as in (4.4). In the latter picture, the Boltzmann weight assigned with the vertex (3.4) is zj−bRabc
ijk
(3.7) when the blue arrow goes from k to c. By the deﬁnition the z-dependence of each summand
is a simple power z|j|−|b|.
Example 4.1. For (m, n) = (1 , 2) the deﬁnition (4.3) reads
T(z)b1,b2
i = χiχ′
b1,b2
∑
j1,j2
✻ ✻✲
b1 b2
i
j1 j2
χ′
i+j1+j2−b1−b2 χj1,j2
9 It is not (2.5) although the same diagram is used for simplicity. They are identiﬁed at q = 0 in Lemma 5.1.
MULTISPECIES TAZRP II 9
The sum is taken over {j1, j2|j1 ≥ (b1 − i)+, j 2 ≥ (b1 + b2 − i − j1)+}. For example one has
T(z)0,0
0 =
∑
j1,j2≥0
zj1+j2 χ′
j1+j2 χj1,j2 (a+)j2 kj1 ⊗(a+)j1 ,
T(z)0,0
1 = 1
1 − q
∑
j1,j2≥0
zj1+j2 χ′
j1+j2+1χj1,j2 (a+)j2 kj1+1⊗(a+)j1 k,
T(z)1,0
0 = −z−1(1 + q)q
∑
j1≥1,j2≥0
zj1+j2 1 − q2j1
1 − q2 χ′
j1+j2−1χi1,j2 (a+)j2 kj1−1⊗(a+)j1−1k.
