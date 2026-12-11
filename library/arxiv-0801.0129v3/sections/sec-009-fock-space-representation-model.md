---
doc_id: arxiv-0801.0129v3
doc_title: "Quantum geometry of 3-dimensional lattices"
section_id: sec-009-fock-space-representation-model
section_title: "Fock space representation model"
section_number: null
pages: 15-17
source_pdf: arxiv-0801.0129v3.pdf
source_sha256: 9bfbc3fdc8c09cdc
toc_source: outline
doc_brief: "Quantum geometry of 3-dimensional lattices — We study geometric consistency relations between angles on 3-dime nsional (3D) circu- lar quadrilateral lattices — lattices whose faces are planar"
---
In this subsection we set ξ = 1 in (49). Assuming ℏ > 0 we have q = e−ℏ < 1. Deﬁne the Fock
space representation of a single q-oscillator algebra (53),
Fq : a |0⟩ = 0 , |n⟩ = (a∗)n
√
(q2; q2)n
|0⟩ , k |n⟩ = qn+1/2 |n⟩ , n ≥ 0 (57)
Then using (22), (53), (54) and (55) one can show that the the m atrix elements of R are given
by
⟨n1, n2, n3|R |n′
1, n′
2, n3⟩ = δn1+n2,n′
1+n′
2
δn2+n3,n′
2+n′
3
√
(q2; q2)n′
1
(q2; q2)n′
2
(q2; q2)n′
3
(q2; q2)n1 (q2; q2)n2 (q2; q2)n3
× (−1)n2 q(n′
1−n2)(n′
3−n2)
(q2; q2)n′
2
(q2(1−n′
2+n3); q2)∞
(q2(1+n3); q2)∞
2φ1(q−2n′
2, q2(1+n′
3), q2(1−n′
2+n3); q2, q2(1+n1)) ,
(58)
where
(x; q2)n = (1 − x)(1 − q2x) · · ·(1 − q2(n−1)x) , (59)
and
2φ1(a, b, c; q2, z) =
∞∑
n=0
(a; q2)n(b; q2)n
(q2; q2)n(c; q2)n
zn (60)
is the q-deformed Gauss hypergeometric series. Eq.(55) together w ith (22) and (54) lead to
recurrence relations for the matrix elements of R. Such relations along with expressions for
matrix elements of R for small values of the occupation numbers ni, were obtained in [21] (see
Eqs.(30-32) therein). We have now solved those recurrence r elations and obtained the explicit
formula (58), given above 4. This 3D R-matrix satisﬁes the constant tetrahedron equation (56),
∞∑
n′
j=0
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
(61)
4Eq.(58) follows from Eqs.(29,30) of [21] where Pβ ′ (q2α , q 2β , q 2γ ) is substituted with
Pβ ′ (q2α , q 2β , q 2γ ) = (q2(1−β ′+γ ); q2)∞
(q2(1+γ ); q2)∞
2φ 1(q−2β ′
, q 2(1−β ′+β +γ ), q 2(1−β ′+γ ); q2, q 2(1+α )).
15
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
3⟩ . (62)
Note that Eq.(61) does not contain any spectral parameters.
Now deﬁne a model of lattice ﬁeld theory. On each edge of the cu bic lattice place a ﬂuctuating
spin variable n, taking an inﬁnite number of integer values n = 0, 1, 2, . . .∞. To each vertex of
the lattice assign a local weight factor ⟨n1, n2, n3|R |n′
1, n′
2, n′
3⟩, given by (58), depending on six
spin variables placed on the edges surrounding the vertex, a rranged as in Fig.8. The partition
n′
1
n1
n′
2 n2
n3
n′
3
Figure 8: Graphical visualization of three-dimensional R-matrix (58) and its matrix elements. The
orientation of the axes is consistent with Fig. 2
function
ZF =
∑
(spins)
∏
(vertices)
⟨n1, n2, n3|R |n′
1, n′
2, n′
3⟩ , (63)
is deﬁned as the sum over all spin conﬁgurations of the whole l attice where each conﬁguration
is counted with the weight equal to the product of the vertex w eights over all lattice vertices.
For deﬁniteness we assume ﬁxed boundary condition. The subs cript “ F” stands for the “Fock
representation model”.
In the quasi-classical limit
q = e−ℏ → 1, ℏ → 0, n iℏ = − log ki = ﬁnite , (64)
with large occupation numbers ni, n′
i, such that ki and k′
i are kept ﬁnite, one obtains
lim
ℏ→0
⟨n1, n2, n3|R |n′
1, n′
2, n′
3⟩ = exp
(
− LF(k, k′)
ℏ
)
, (65)
where the arguments of LF(k, k′) are related by k1k2 = k′
1k′
2 and k2k3 = k′
2k′
3. The function
LF(k, k′) coincides with the classical Lagrangian (45) provided the variables k, k′ in (64) are
identiﬁed with those in (34). The sum (63) in this limit can be replaced by an integral and
estimated by the saddle point method,
log ZF = − 1
ℏ S (cl) + O(ℏ0), ℏ → 0, (66)
where S (cl) is the classical action (46) evaluated at its stationary poi nt.
16
