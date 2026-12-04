---
doc_id: arxiv-1403.7482v1
doc_title: "Deformed Spinor Networks for Loop Gravity: Towards Hyperbolic Twisted Geometries"
section_id: sec-002-ii-sl2c-phase-space
section_title: "II SL(2,C) phase space"
section_number: null
pages: 4-5
source_pdf: arxiv-1403.7482v1.pdf
source_sha256: 9eabd4bbf29b1dfa
toc_source: outline
doc_brief: "Deformed Spinor Networks for Loop Gravity: Towards Hyperbolic Twisted Geometries — 10 sections: Front matter; Introduction; I Standard spinor phase space and"
---
The SL(2, C) phase space is deﬁned from the SL(2, C) group elementD provided with the following Poisson bracket:
{D1,D 2} =−rD1D2−D1D2r†, (16)
with the standard convention D1 =D⊗ I and D2 = I⊗D and the classical r-matrix:
r = κ
4
∑
i
τi⊗σi = iκ
4


1 0 0 0
0 −1 0 0
0 4 −1 0
0 0 0 1

 , (17)
in terms of the Pauli matrices σi and τi =i(σi− 1
2[σ3,σi]) = (iσi +ϵk
3iσk). We are using here the usual notation for
the tensor product of two 2×2 matrices as a 4×4 matrix:
A1B2 =A⊗B =
(A11B A12B
A21B A22B
)
.
The key to our analysis of the phase space structure is the (left) Iwasawa decomposition SL(2, C) = SB(2, C)⊿◁SU(2):
D =𝓁u, 𝓁 ∈ SB(2, C), u ∈ SU(2). (18)
The SL(2, C) bracket (16) reads in this parametrization:
{𝓁1,𝓁 2} =−[r,𝓁 1𝓁2], {u1,u 2} = [r†,u 1u2], {𝓁1,u 2} =−𝓁1ru2, {u1,𝓁 2} =−𝓁2r†u1. (19)
To get the full symplectic structure, one also computes the brackets with the complex conjugate variables 𝓁†. For
more details, the reader can refer to [16]. Deﬁning l =𝓁†−1, we get:
{l1,𝓁 2} =−[r†,l 1𝓁2]. (20)
This formula contains all the brackets between the components of 𝓁 and their complex conjugate. More precisely, we
explicitly parametrize the triangular matrix as:
𝓁 =
(
λ 0
z λ−1
)
∈ SB(2, C), λ ∈ R+, z ∈ C, (21)
and compute the Poisson algebra:
{λ,z} = iκ
2 λz, {λ, ¯z} =−iκ
2 λ¯z, {z,z} =iκ
(
λ2−λ−2)
. (22)
Let us underline that these brackets are invariant under the exchange 𝓁←→ ¯𝓁−1, or explicitly (λ,z )←→(λ−1,z).
Here we have used the left Iwasawa decomposition. We will also need the right Iwasawa decomposition, which
corresponds to the left Iwasawa decomposition for the inverse of the SL(2 , C) group element D:
D = ˜u−1˜𝓁−1, D −1 = ˜𝓁˜u. (23)
FIG. 1: We fatten the edges of a graph into a ribbon. The ribbon can be read clockwise as a plaquette encoding the constraint
(˜𝓁˜u)(𝓁u) =D−1D = I, which encodes the equivalence of the two Iwasawa decompositions.
We use a slightly diﬀerent convention from the one previously used in [16], to account for the sign ﬂip. The Poisson
brackets for the components of the inverse matrix are easy to compute:
{D−1
1 ,D−1
2 } =−r†D−1
1 D−1
2 −D−1
1 D−1
2 r, (24)
which amounts in the end to switching the classical r-matrix with its Hermitian conjugate. This leads to the following
brackets between the triangular matrix and the SU(2) holonomy:
{˜𝓁1, ˜𝓁2} =−[r†, ˜𝓁1˜𝓁2], {˜u1, ˜u2} = [r, ˜u1˜u2], {˜𝓁1, ˜u2} =−˜𝓁1r†˜u2, {˜u1, ˜𝓁2} =−˜𝓁2r˜u1. (25)
We complete this algebra with the bracket with the complex conjugate of the triangular matrix, ˜l = ˜𝓁†−1:
{˜𝓁1, ˜l2} =−[r, ˜𝓁1˜l2]. (26)
Parametrizing the triangular matrix ˜𝓁 as before:
˜𝓁 =
(
˜λ 0
˜z ˜λ−1
)
,
we get exactly the same brackets for the tilded sector as for the original sector:
{˜λ, ˜z} = iκ
2
˜λ˜z, {˜λ, ¯˜z} =−iκ
2
˜λ¯˜z, {˜z, ¯˜z} =iκ
(
˜λ2− ˜λ−2
)
, (27)
We can also calculate the Poisson brackets between the two diﬀerent decompositions.
{𝓁1, ˜𝓁2} ={u1, ˜u2} = 0, {˜u1,𝓁 2} = ˜u1r†𝓁2, {˜𝓁1,u 2} =u2r˜𝓁1. (28)
Our goal will be ﬁrst to reproduce the Poisson brackets (27) from some spinor variables and then to reconstruct
the whole SL(2, C) phase space, with in particular the SU(2) group elements u and ˜u, from those spinors.
