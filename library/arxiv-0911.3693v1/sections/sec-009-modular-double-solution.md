---
doc_id: arxiv-0911.3693v1
doc_title: "QUANTUM GEOMETRY OF 3-DIMENSIONAL LATTICES"
section_id: sec-009-modular-double-solution
section_title: "Modular double solution"
section_number: null
pages: 12-14
source_pdf: arxiv-0911.3693v1.pdf
source_sha256: fab7763f29ec4a9f
toc_source: outline
doc_brief: "QUANTUM GEOMETRY OF 3-DIMENSIONAL LATTICES — We study geometric consistency relations between angles of 3-dime nsional (3D) circu- lar quadrilateral lattices — lattices whose faces are planar"
---
In this subsection we set in (26)
ξ = −i, ℏ = π b2, q = eiπb2
(40)
12
where b is a free parameter, Re b ⁄= 0. Here it will be more convenient to work with a slightly
modiﬁed version 5 of the map (18), with the value ε = −1.
Consider a non-compact representation [40] of the q-oscillator algebra (30) in the space of
functions f (σ) ∈ L2(R) on the real line admitting an analytical continuation into an appropriate
horizontal strip, containing the real axis in the complex σ-plane (see [40] for further details).
Such representation essentially reduces to that of the Weyl algebra
Wq : k w = q w k, q = eiπb2
, (41)
realized as multiplication and shift operators
k |σ⟩ = ieπσb |σ⟩ , w |σ⟩ = |σ − ib⟩. (42)
The generators a, a∗ in (30) are expressed as
a = w−1 , a ∗ = (1 − q−1k2) w . (43)
As explained in [41] the representation (42) is not, in gener al, irreducible. Therefore, the relation
(32) alone does not unambiguously deﬁne the linear operator R123 in this case. Following the
idea of [41] consider the modular dual of the algebra (41),
W˜q : ˜k ˜w = ˜q ˜w ˜k, ˜q = e−iπb−2
, (44)
acting in the same representation space
˜k |σ⟩ = −ieπσb−1
|σ⟩ , ˜w |σ⟩ = |σ + ib−1⟩. (45)
We found that if the relation (32) is complemented by its modu lar dual
˜R123
( ˜F
)
= R123 ˜F R −1
123, ˜F ∈ Osc˜q ⊗ Osc˜q ⊗ Osc˜q , (46)
then the pair of relations (32) and (46) determine the operat or R123 uniquely6. The dual q-
oscillator algebra Osc˜q is realized through the dual Weyl pair (44) and the relations
˜a = ˜w−1 , ˜a∗ = (1 − ˜q−1˜k2) ˜w . (47)
The dual version of the map ˜R123 is deﬁned by the same formulae (18), where quantities kj, aj, a∗
j ,
j = 1, 2, 3 are replaced by their “tilded” counterparts ˜kj, ˜aj, ˜a∗
j . The value of q does not, actually,
enter the map (18), but needs to be taken into account in the re lations between the generators
of the q-oscillator algebra. Thus, the linear operator R123 in this case simultaneously provides
the two maps R123 and ˜R123 (given by (18) with ε = −1). The explicit form of this operator is
given below.
Denote
η = b + b−1
2 , (48)
and deﬁne a special function
2Ψ 2
( c1, c2
c3, c4
⏐⏐⏐⏐c0
)
=
∫
R
dz e2πiz(−c0−iη) ϕ(z + c1+iη
2 )ϕ(z + c2+iη
2 )
ϕ(z + c3−iη
2 )ϕ(z + c4−iη
2 )
, (49)
5Note that Eq.(18) is a particular case a general map consider ed in [16]; see also Eq.(59) below.
6It is worth mentioning similar phenomena in the constructio n of the R-matrix [42] for the modular double of
the quantum group Uq(sl2) and the representation theory of Uq(sl2, R) [43].
13
where ϕ is the non-compact quantum dilogarithm [44]
ϕ(z) = exp
( 1
4
∫
R+i0
e−2izx
sinh(xb)sinh(x/b)
dx
x
)
. (50)
The values of c1, c2, c3, c4 are assumed to be such that poles of numerator in the integran d of
(49) lie above the real axis, while the zeroes of the denomina tor lie below the real axis. For other
values of cj the integral (49) is deﬁned by an analytic continuation. Not e that for Im b2 > 0 the
integral 2Ψ 2 can be evaluated by closing the integration contour in the up per half plane (see
eq.(78) in [6]), which is very convenient for numerical calc ulations.
The matrix elements of R-matrix solving the pair of the equations (32) and (46) are gi ven
by
⟨σ1, σ 2, σ3|R |σ′
1, σ′
2, σ′
3⟩ = δσ1+σ2,σ′
1+σ′
2
δσ2+σ3,σ′
2+σ′
3
×
× eiπ(σ′
1σ′
3+iη(σ′
1+σ′
3−σ2)) 2Ψ 2
( σ1 − σ3, −σ1 + σ3
σ1 + σ3, −σ′
1 − σ′
3
⏐⏐⏐⏐σ2
)
.
(51)
This R-matrix satisﬁes the constant tetrahedron equation (33). I ts matrix form is given by (38)
where R
n′
i,n′
j,n′
k
ni,nj,nk is substituted by R
σ′
i,σ′
j,σ′
k
σi,σj ,σk = ⟨σi, σj, σk|R |σ′
i, σ′
j, σ′
k⟩, i, j, k = 1, 2, . . . ,6, and the
sums are replaced by the integrals over σ′
1, σ′
2, σ′
3, σ′
4, σ′
5, σ′
6 along the real lines −∞ < σ ′
i < ∞.
One can verify that these integrals converge. The solution ( 51) was obtained in [6].
