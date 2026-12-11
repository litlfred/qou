---
doc_id: arxiv-0911.3693v1
doc_title: "QUANTUM GEOMETRY OF 3-DIMENSIONAL LATTICES"
section_id: sec-008-fock-representation-solution
section_title: "Fock representation solution"
section_number: null
pages: 12-12
source_pdf: arxiv-0911.3693v1.pdf
source_sha256: fab7763f29ec4a9f
toc_source: outline
doc_brief: "QUANTUM GEOMETRY OF 3-DIMENSIONAL LATTICES — We study geometric consistency relations between angles of 3-dime nsional (3D) circu- lar quadrilateral lattices — lattices whose faces are planar"
---
In this subsection we set ξ = 1 in (26) and q = e−ℏ. Deﬁne the Fock representation of a single
q-oscillator algebra (30),
a |0⟩ = 0, a |n + 1⟩ = |n⟩, a ∗ |n⟩ = (1 − q2+2n) |n + 1⟩, k |n⟩ = qn+1/2 |n⟩, (34)
spanned by the vectors |n⟩, n = 0, 1, . . . ,∞. Then using (18), (30), (31) and (32) one can show
that
⟨n1, n2, n3|R |n′
1, n ′
2, n3⟩ = δn1+n2,n′
1+n′
2
δn2+n3,n′
2+n′
3
(−1)n2 q(n′
1−n2)(n′
3−n2)
×
( n3
n′
2
)
q2
2φ1(q−2n′
2, q2(1+n′
3), q2(1−n′
2+n3); q2, q2(1+n1)) ,
(35)
where
(x; q2)n =
n−1∏
j=0
(1 − q2jx) ,
( n
k
)
q2
= (q2; q2)n
(q2; q2)k(q2; q2)n−k
, (36)
and
2φ1(a, b, c; q2, z) =
∞∑
n=0
(a; q2)n(b; q2)n
(q2; q2)n(c; q2)n
zn (37)
is the q-deformed Gauss hypergeometric series. This 3D R-matrix satisﬁes the constant tetra-
hedron equation (33). In matrix form this equation reads
∞∑
n′
j =0
Rn′
1,n′
2,n′
3
n1,n2,n3 Rn′′
1 ,n′
4,n′
5
n′
1,n4,n5
Rn′′
2 ,n′′
4 ,n′
6
n′
2,n′
4,n6
Rn′′
3 ,n′′
5 ,n′′
6
n′
3,n′
5,n′
6
=
=
∞∑
n′
j =0
Rn′
3,n′
5,n′
6
n3,n5,n6 Rn′
2,n′
4,n′′
6
n2,n4,n′
6
Rn′
1,n′′
4 ,n′′
5
n1,n′
4,n′
5
Rn′′
1 ,n′′
2 ,n′′
3
n′
1,n′
2,n′
3
(38)
where the sum is taken over six indices n′
1, n′
2, n′
3, n′
4, n′
5, n′
6 and
Rn′
1,n′
2,n′
3
n1,n2,n3 = ⟨n1, n2, n3|R |n′
1, n′
2, n′
3⟩ . (39)
Note that Eq.(38) does not contain any spectral parameters. Originally the R-matrix (35) was
obtained in [16] in terms of a solution of some recurrence rel ation, which was subsequently
reduced to the q-hypergemetric function in [6].
