---
doc_id: arxiv-1506.04490v3
doc_title: "MULTISPECIES TASEP AND COMBINATORIAL R"
section_id: sec-002-22-quantum-r-matrix
section_title: "Quantum R matrix"
section_number: 2.2
pages: 3-3
source_pdf: arxiv-1506.04490v3.pdf
source_sha256: 7b609a820af97cbd
toc_source: outline
---
V l ⊗ V m, where 1 ≤ l, m < L are arbitrary. It is known that they are irreducible if z := x/y
is generic. Moreover there is a linear map R(z) = Rl,m (z) : V l ⊗ V m → V m ⊗ V l called a
quantum R matrix which is uniquely characterized by the intertwining relation with the qu antum
group ∆ x,y (g)R(z) = R(z)∆ y,x (g) for g ∈ Uq( ˆslL) up to an overall scalar. Let us write its matrix
elements on the basis |i⟩ ⊗ |j⟩ ∈ V l ⊗ V m as
R(z)
(
|i⟩ ⊗ |j⟩
)
=
∑
a, b
R(z)a, b
i, j |b⟩ ⊗ |a⟩, (2.2)
where ( |i|, |j|) = ( l, m) and the sum extends over a, b such that ( |a|, |b|) = ( l, m). The matrix
elements have the support property reﬂecting the weight conser vation:
R(z)a, b
i, j = 0 unless a + b = i + j (∈ {0, 1, 2}L). (2.3)
The R matrix satisﬁes the Yang-Baxter equation [3]
(Rl,m (z) ⊗ 1)(1 ⊗ Rk,m (zz ′))(Rk,l (z′) ⊗ 1) = (1 ⊗ Rk,l (z′))(Rk,m (zz ′) ⊗ 1)(1 ⊗ Rl,m (z)) (2.4)
for any 1 ≤ k, l, m < L . We normalize the Rl,m (z) so that
R(z)
(
|e≤l⟩ ⊗ |e≤m⟩
)
= ¯̺(z)|e≤m⟩ ⊗ |e≤l⟩, ¯̺(z) =
min(l,m )−1∏
i=(l+m−L)+
(1 − (−1)l+mql+m−2iz), (2.5)
where ( m)+ = max( m, 0) and |e≤l⟩ = |e1 + · · · + el⟩ ∈ V l. Then all the elements R(z)a, b
i, j are
polynomials in q and z.
Example 2.1. The R1, 1(z) is the well known R matrix for the vector representation of Uq( ˆslL).
The L = 2 case corresponds to the six-vertex model [3]. The nonzero ele ments read
R(z)ei, ei
ei, ei = 1 − q2z, R(z)ei, ej
ei, ej = q(1 − z), R(z)ej , ei
ei, ej = (1 − q2)zθ(i<j),
where 1 ≤ i ⁄= j ≤ L and θ(true) = 1, θ(false) = 0.
Example 2.2. Nonzero elements of R1, 2(z) for Uq( ˆsl3) are as follows.
R100, 110
100, 110 = R010, 110
010, 110 = R100, 101
100, 101 = R001, 101
001, 101 = R010, 011
010, 011 = R001, 011
001, 011 = 1 + q3z,
R001, 110
001, 110 = R010, 101
010, 101 = R100, 011
100, 011 = q(1 + qz), R001, 110
010, 101 = R010, 101
100, 011 = zR100, 011
001, 110 = −q(1 − q2)z,
R001, 110
100, 011 = zR010, 101
001, 110 = zR100, 011
010, 101 = (1 − q2)z.
Example 2.3. Nonzero elements of R2, 1(z) for Uq( ˆsl3) are as follows.
R110, 100
110, 100 = R110, 010
110, 010 = R101, 100
101, 100 = R101, 001
101, 001 = R011, 010
011, 010 = R011, 001
011, 001 = 1 + q3z,
R011, 100
011, 100 = R101, 010
101, 010 = R110, 001
110, 001 = q(1 + qz), R011, 100
101, 010 = R101, 010
011, 001 = zR110, 001
011, 100 = −q(1 − q2)z,
R011, 100
110, 001 = zR101, 010
011, 100 = zR110, 001
101, 010 = (1 − q2)z.
See for example [6] for more information on the quantum R matrix.
