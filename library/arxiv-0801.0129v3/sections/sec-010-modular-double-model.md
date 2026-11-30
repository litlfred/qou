---
doc_id: arxiv-0801.0129v3
doc_title: "Quantum geometry of 3-dimensional lattices"
section_id: sec-010-modular-double-model
section_title: "Modular double model"
section_number: null
pages: 17-21
source_pdf: arxiv-0801.0129v3.pdf
source_sha256: 9bfbc3fdc8c09cdc
toc_source: outline
doc_brief: "Quantum geometry of 3-dimensional lattices — We study geometric consistency relations between angles on 3-dime nsional (3D) circu- lar quadrilateral lattices — lattices whose faces are planar"
---
In this subsection we set in (49)
ξ = −i, ℏ = π b2, (67)
where b is a free parameter, Re b ⁄= 0. Here it will be more convenient to work with a slightly
modiﬁed version 5 of the map (22), with the value ε = −1. It is worth noting that this modiﬁca-
tion does not aﬀect the bulk properties of the classical syste m (41) and leads only to boundary
eﬀects. In particular the equations of motion (44) remain unc hanged.
Consider a non-compact representation [44] of the q-oscillator algebra (53) in the space of
functions f (σ) ∈ L2(R) on the real line admitting an analytical continuation into an appropriate
horizontal strip, containing the real axis in the complex σ-plane (see [44] and [38] for further
details). Such representation essentially reduces to that of the Weyl algebra
Wq : k w = q w k, q = eiπb2
, (68)
realized as multiplication and shift operators
k |σ⟩ = ieπσb |σ⟩ , w |σ⟩ = |σ − ib⟩. (69)
The generators a, a∗ in (53) are expressed as
a = (1 − q k2)1/2 w−1, a ∗ = (1 − q−1k2)1/2 w. (70)
As explained in [45] the representation (69) is not, in gener al, irreducible. Therefore, the relation
(55) alone does not unambiguously deﬁne the linear operator R123 in this case. Following the
idea of [45] consider the modular dual of the algebra (68),
W˜q : ˜k ˜w = ˜q ˜w ˜k, ˜q = e−iπb−2
, (71)
acting in the same representation space
˜k |σ⟩ = −ieπσb−1
|σ⟩ , ˜w |σ⟩ = |σ + ib−1⟩. (72)
We found that if the relation (55) is complemented by its modu lar dual
˜R123
( ˜F
)
= R123 ˜F R −1
123, ˜F ∈ Osc˜q ⊗ Osc˜q ⊗ Osc˜q , (73)
then the pair of relations (55) and (73) determine the operat or R123 uniquely6. The dual q-
oscillator algebra Osc˜q is realized through the dual Weyl pair (71) and the relations
˜a = (1 − ˜q ˜k2)1/2 ˜w−1, ˜a∗ = (1 − ˜q−1˜k2)1/2 ˜w. (74)
The dual version of the map ˜R123 is deﬁned by the same formulae (22), where quantities kj, aj, a∗
j ,
j = 1, 2, 3 are replaced by their “tilded” counterparts ˜kj, ˜aj, ˜a∗
j . The value of q does not, actually,
enter the map (22), but needs to be taken into account in the re lations between the generators
of the q-oscillator algebra. Thus, the linear operator R123 in this case simultaneously provides
the two maps R123 and ˜R123 (with ε = −1). The explicit form of this operator is given below.
5Note that the map (22) with ε = ± 1 is a particular case a three-parameter map considered in [2 1].
6It is worth mentioning similar phenomena in the constructio n of the R-matrix [46] for the modular double of
the quantum group Uq(sl2) and the representation theory of Uq(sl2, R) [47].
17
Denote
η = b + b−1
2 , (75)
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
, (76)
where ϕ is the non-compact quantum dilogarithm [10]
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
. (77)
The values of c1, c2, c3, c4 are assumed to be such that poles of numerator in the integran d of
(76) lie above the real axis, while the zeroes of the denomina tor lie below the real axis. For
other values of cj the integral (76) is deﬁned by an analytic continuation. For Im b2 > 0 the
integral 2Ψ 2 can be evaluated by closing the integration contour in the up per half plane. The
result reads
2Ψ 2
( c1, c2
c3, c4
⏐⏐⏐⏐c0
)
= eiπ(c0+iη)(c1−iη)−iπ(4η2+1)/12
ϕ
( c2 − c1
2 + iη
)
ϕ
( c3 − c1
2
)
ϕ
( c4 − c1
2
)
× 2φ1(−˜q eπ(c1−c3)/b, −˜q eπ(c1−c4)/b, ˜q2 eπ(c1−c2)/b; ˜q2, −˜q eπ(c3+c4−c1−c2+2c0)/b)
× 2φ1(−q eπ(c3−c1)b, −q eπ(c4−c1)b, q2 eπ(c2−c1)b; q2, −q e2πbc0) + ( c1 ↔ c2),
(78)
where 2φ1 is deﬁned by (60). This formula is very convenient for numeri cal calculations.
The kernel of R-matrix serving the pair of the maps (55) and (73) is given by
⟨σ|R |σ′⟩ = δσ1+σ2,σ′
1+σ′
2
δσ2+σ3,σ′
2+σ′
3
eiπ(σ′
1σ′
3+iη(σ′
1+σ′
3−σ2))
×
√
ϕ(σ1)ϕ(σ2)ϕ(σ3)
ϕ(σ′
1)ϕ(σ′
2)ϕ(σ′
3) 2Ψ 2
( σ1 − σ3, −σ1 + σ3
σ1 + σ3, −σ′
1 − σ′
3
⏐⏐⏐⏐σ2
)
(79)
It satisﬁes the constant tetrahedron equation (56),
∫
R
dσ′
1...dσ′
6 Rσ′
1,σ′
2,σ′
3
σ1,σ2,σ3
Rσ′′
1 ,σ′
4,σ′
5
σ′
1,σ4,σ5
Rσ′′
2 ,σ′′
4 ,σ′
6
σ′
2,σ′
4,σ6
Rσ′′
3 ,σ′′
5 ,σ′′
6
σ′
3,σ′
5,σ′
6
=
=
∫
R
dσ′
1...dσ′
6 Rσ′
3,σ′
5,σ′
6
σ3,σ5,σ6
Rσ′
2,σ′
4,σ′′
6
σ2,σ4,σ′
6
Rσ′
1,σ′′
4 ,σ′′
5
σ1,σ′
4,σ′
5
Rσ′′
1 ,σ′′
2 ,σ′′
3
σ′
1,σ′
2,σ′
3
(80)
where
⟨σ1, σ2, σ3|R |σ′
1, σ′
2, σ′
3⟩ = Rσ′
1,σ′
2,σ′
3
σ1,σ2,σ3 (81)
and the integrals are taken along the real line from −∞ to + ∞.
18
Similarly to (63) deﬁne a “modular double model”
ZM =
∫
· · ·
∫ ∏
(vertices)
⟨σ|R |σ′⟩
∏
(edges)
dσ , (82)
where the edge spins σ now take continuous values on the real line. We assume ﬁxed bo undary
conditions. Note that due to the presence of two delta-funct ions in (79) the edge spins are
constrained by two relations
σ1 + σ3 = σ′
1 + σ′
3, σ 2 + σ3 = σ′
2 + σ′
3, (83)
at each vertex of the lattice.
Consider the quasi-classical limit of the R-matrix (79)
b → 0, |σj|, |σ′
j| → ∞ , (84)
such that the variables
kj = ieπbσj , k ′
j = ieπbσ′
j , j = 1, 2, 3, (85)
are kept ﬁnite. Anticipating a connection with the classica l formula (45) let us identify the
variables (85) with those in (34). Further, for real b the squares k2
j and k′
j
2 are negative (notice
the factor i in front of the exponents in (85)). To accommodate this extra minus sign we will
use a slightly modiﬁed form of (35), namely,
e2iω2 = v′
2
v′
1v′
3
, e 2iω1 = v2
v1v′
3
, e 2iω0 = v′
2
v1v3
, e 2iω3 = v2
v′
1v3
,
e−2iω2 = v2
v1v3
, e −2iω1 = v′
2
v′
1v3
, e −2iω0 = v2
v′
1v′
3
, e −2iω3 = v′
2
v1v′
3
.
(86)
where the new variables ωj and ω′
j obey the relations
ω′
k = π
2 + ωk − (ω0 + ω1 + ω2 + ω3)/2, k = 0, 1, 2, 3 . (87)
Note also a useful identity
ωi + ωj + ω′
k + ω′
l = π, (i, j, k, l) = perm(0 , 1, 2, 3), (88)
where ( i, j, k, l) is any permutation of (0 , 1, 2, 3). If the ω-variables lie in the domain
0 < ω k < π, 0 < ω ′
k < π, k = 0, 1, 2, 3, (89)
then in the quasi-classical limit (84) the integral (76) ent ering the formula (79) can be estimated
by the saddle point method
⟨σ|R |σ′⟩ = exp
{
− LM(k, k′)
πb2 + O(1)
}
, b → 0 . (90)
In practice, it is easier to calculate logarithmic derivati ves of (79) with respect variables kj and
k′
j, rather than the expression (79) itself. In this way one obta ins
dLM(k, k′) = 1
2
3∑
j=0
(
ωjd log sin ωj + ω′
jd log sin ω′
j
)
− π
2
(
d log sin ω2 + d log sin ω′
2
)
. (91)
19
It follows then
LM(k, k′) = LM(v, v′) + Legendre terms , (92)
where the non-trivial part
LM(v, v′) = 1
2
3∑
j=0
(
L(ωj) + L(ω′
j)
)
, (93)
is expressed in terms of the Lobachevsky function [48],
L(ω) = −
∫ ω
0
log 2 sin x dx , 0 < ω < π , (94)
while the Legendre terms read
Legendre terms = 1
2
3∑
j=0
(
ωj log 2 sin ωj + ω′
j log 2 sin ω′
j
)
− π
2
(
log 2 sin ω2 + log 2 sin ω′
2
)
. (95)
Note, that in terms of the variables k, k′, v, v′ (connected with ω’s by (34) and (86)) the diﬀer-
ential of (93) reads
dLM(v, v′) = 1
2i
3∑
j=1
(
log kj
i d log vj − log
k′
j
i d log v′
j
)
, (96)
while the Legendre terms take the form
Legendre terms = − 1
2i
3∑
j=1
(
log kj
i log vj − log
k′
j
i log v′
j
)
. (97)
The formulae (96) and (97) are in a complete agreement with (3 3) and (45), except the overall
normalization and the replacement kj → kj/i and k′
j → k′
j/i which is a gauge transformation
resulting from a diﬀerent of choice of the canonical variable s. The total action
S (cl)
M ({k}) =
∑
m∈Z3
LM(k(m), k′(m)) (98)
coincides (to within an overall factor i−1 and boundary terms) with an analytic continuation
of (46) into a regime where the variables k2
j are negative and the variables vj are unimodular.
Substituting (90) into (82) one obtains
log ZM = − 1
πb2 S (cl)
M + O(1), b → 0 (99)
where S (cl)
M is the classical action (98) evaluated at its stationary poi nt. It is obvious from (93)
that this expression is real.
Before concluding this section let us make a remark about the spatial symmetry properties
of the modular model. It is convenient to introduce another k ernel,
⟨σ|~R|σ′⟩ = ⟨σ|R |σ′⟩ eπη(σ1−σ2+σ3+σ′
1−σ′
2+σ′
3)/2 (100)
diﬀering from (79) by a phase factor which introduces particu lar “external ﬁelds” but does not
destroy the integrability of the model. The new kernel ~R obeys simple relations
~Rσ′
1,σ′
2,σ′
3
σ1,σ2,σ3
= ~Rσ′
2,σ′
2,σ′
1
σ3,σ2,σ1
= ~R−σ2,σ′
1,−σ′
3
−σ′
2,σ1,−σ3
. (101)
which generate the whole cube symmetry group.
20
