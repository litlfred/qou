---
doc_id: arxiv-14022323v1
doc_title: "Deformed phase space for 3d loop gravity and hyperbolic discrete geometries"
section_id: sec-008-ii-poisson-lie-symmetries
section_title: "Poisson Lie symmetries"
section_number: II
pages: 9-12
source_pdf: arxiv-1402.2323v1.pdf
source_sha256: f1882e3b56971717
toc_source: inferred
doc_brief: "Deformed phase space for 3d loop gravity and hyperbolic discrete geometries — 22 sections: Front matter; Introduction; LQG phase space and its deformatio"
---
The introduction of Poisson Lie groups is motivated by the identiﬁcation of the phase space symmetries. They must
be compatible with the Poisson structure, meaning that the symmetry action is a Poisson map [16]. The symmetries
are then called Poisson-Lie group symmetries . Having such a symmetry amounts to putting a Poisson structure 2 on
the symmetry group, which is compatible with the group product (i.e. the group multiplication is a Poisson map).
In this case we have a Poisson Lie group as symmetry group. Often this Poisson structure does not need to be
speciﬁed, but when the phase space symplectic structure is non trivial, the Poisson structure on the symmetry group
also becomes non trivial and cannot be overlooked.
In the previous section, we have considered some examples of Poisson Lie groups. We had for G = SU(2) or SO(3)
and its dual G∗,
(G,{,}G)↝{u1,u 2}G =−[rt,u 1u2], (G∗,{,}G∗)↝{𝓁1,𝓁 2}G =−[r,𝓁 1𝓁2]. (39)
FromG andG∗, we constructedD =G∗ ⊿◁G. As a phase space, D was equipped with the symplectic structure π+ of
the Heisenberg double which is not a Poisson Lie group structure. D can also be equipped with the Poisson structure
π−(D) =−[a,D 1⊗D2] =−[r,D 1D2], D ∈D. (40)
Then,D =Dπ− is a Poisson Lie group and is called a Drinfeld double. The Drinfeld double Dπ− can actually be seen
as the symmetry structure behind the Heisenberg double Dπ+ as the following theorem shows.
Theorem II.1. Drinfeld double as symmetry structure
The multiplication maps
Dπ−×Dπ+ → Dπ+
(U,D ) → UD
Dπ+×D−π− → Dπ+
(D,V ) → DV
2 It will never be symplectic by construction.
are Poisson maps, so they deﬁne left and right Poisson actions of respectively Dπ− andD−π− onDπ+, [18]. Explicitly,
we have the symmetry transformations U andV that do Poisson commute with D an element of the Heisenberg double
and
{U1D1,U 2D2}π+ = {U1,U 2}π−D1D2 +U1U2{D1,D 2}π+, (41)
{D1V1,D 2V2}π+ = {D1,D 2}π+V1V2−D1D2{V1,V 2}π−, U,V,D ∈D. (42)
Therefore,Dπ− equipped with (40) is the symmetry structure behind a phase space with symplectic structure
deﬁned by π+. The symmetries of the phase spaces considered in the previous section, namely Dπ+ = ISO(3) and
SL(2, C), are respectively Dπ− = ISO(3), SL(2, C) equipped with (40) which makes them Poisson Lie groups. The
r-matrix of (40) is the one in the deﬁnition of the symplectic structure of Dπ+ given by (A4) for ISO(3) and (16) for
SL(2, C). Explicitly, if we write an element D seen as generating a symmetry transformation in the left decomposition
D =mv, with m∈G∗ and v∈G, the diﬀerent Poisson brackets read
{m1,m 2}π− =−[r,m 1m2], {v1,v 2}π− =−[rt,v 1v2], {m1,v 2}π− ={v1,m 2}π− = 0. (43)
If G = SU(2) or SO(3), v is a rotation and m is a translation in the case G∗ = R3 or a deformed translation for
G∗ = SB(2, C). From the previous commutation relations, we can see that in general the coordinates encoding the
symmetry transformation will not Poisson commute. Upon quantization, they will then give rise to the notion of
quantum group. Indeed Poisson Lie groups are the classical version of a quantum group [17].
To have the explicit action of the rotations v and the (deformed) translations m on the phase space variables 𝓁 and
u, we split the action of the Drinfeld double Dπ− on the Heisenberg double Dπ+ into the action of its subgroups, G
and G∗ onDπ+. The left or right actions of G and G∗ by multiplication on the Heisenberg double Dπ+ are given
below where we have chosen the left decomposition of D =𝓁u∈D π+.
The left and right (deformed) translations are given by the action of G∗ onD.
D→mD =m𝓁u = (m)𝓁 (m)u→
{ (m)u =u
(m)𝓁 =m𝓁 , D →Dm =𝓁um =𝓁(m) u(m)→
{ (u)mu (m) =mu
𝓁(m) =𝓁
( (u)m
) . (44)
Note that to keep track on the side of the action, we use the (standard) notation 𝓁(m) and u(m) for the right action
of m, as opposed to (m)𝓁 and (m)u for the left action. We use a similar notation for the rotation v.
The left and right rotations are given by the action of G onD.
D→vD =v𝓁u = (v)𝓁 (v)u→
{ (v)u =v(𝓁)u
(v)𝓁v (𝓁) =v𝓁 , D →Dv =𝓁uv =𝓁(v) u(v)→
{
u(v) =uv
𝓁(v) =𝓁 . (45)
In the caseD = ISO(3), these transformations take a well known form. Indeed, if we denotem = (1, a), v= (g, 0), 𝓁=
(1, X), u= (R, 0), we recover that
left translations:
{ (m)u =u
(m)𝓁 =m𝓁↝ X→ X + a right translations:



(u)mu (m) =um↝
{ (u)m =umu−1,
u(m) =u
𝓁(m) =𝓁
( (u)m
)
↝ X→ X + R⊿ a
left rotations:
{ (v)u =vu, (𝓁)v =v,
(v)𝓁 =v𝓁v −1↝ X→g⊿ X right rotations:
{
u (v) =uv
𝓁 (v) =𝓁
(46)
The interpretation of the SL(2, C) case is more complicated but some analogues of the above equations can be found
in the appendix C.
In order to relate the constraints introduced in the next section to the above Poisson Lie symmetries, we express
the inﬁnitesimal version of the Poisson Lie symmetries (44) and (45) in terms of Poisson brackets on the Heisenberg
double. Indeed, later on we will build a lattice gauge theory with constraints which are functions over several copies
of the SL(2, C) phase space. We will have to show that the Poisson brackets from the symplectic structure{,}π+ with
the constraints generate gauge symmetries. Due to the diﬀerent representations we have been using in the ISO(3)
and SL(2, C) cases (vector versus spinor representations), the formulae will not look exactly the same.
The proofs of the following propositions consists on one hand in determining the inﬁnitesimal version of (44) and
(45) and on the other hand calculating explicitly the Poisson brackets we will give to get a match. Most of these
details are found in the appendix C.
In the following, we consider m∼ 1 +δm and v∼ 1 +i⃗ ε· ⃗J, where ⃗J are the su(2) generators in the relevant
representation.
Proposition II.2. Translations for ISO(3)
ForD+ = ISO(3), we consider δm = ⃗ ε· ⃗E and we recall that we have the duality ⟨Ei;Jj⟩ = δij. The inﬁnitesimal
right translation (44) acting on 𝓁 and u can then be rewritten as
δ(m)
R u =⟨δm1;u−1
1 {u1,u 2}⟩ 1 = 0, δ (m)
R 𝓁 =⟨δm1;u−1
1 {u1,𝓁 2}⟩1 =𝓁uδmu −1 (47)
The inﬁnitesimal left translation acting on 𝓁 and u can be rewritten as
δ(m)
L u =⟨δm1;{˜u1,u 2} ˜u−1
1 ⟩1 = 0 δ(m)
L 𝓁 =⟨δm1;{˜u1,𝓁 2} ˜u−1
1 ⟩1 =δm𝓁 (48)
In the SB(2, C) case, δm cannot not contain the full information, as we have seen in the previous section when we
used 𝓁 and 𝓁† to build a vector from L = 𝓁𝓁† . So we need to consider δm† as well and to this goal we introduce
M = mm† and δM = δm +δm†. The inﬁnitesimal deformed translations for the SL(2 , C) case are given by the
following proposition.
Proposition II.3. Deformed translations for SL(2, C)
We use Tr1 for the trace on the ﬁrst factor of the tensor product. The inﬁnitesimal right and left translation acting
on 𝓁 and u can be rewritten as
δ(m)
R u =−iκ−1 Tr1δM1u−1
1 {u1,u 2} = 1
4u [δM,σz−u−1σzu],
δ(m)
R 𝓁 =−iκ−1 Tr1δM1u−1
1 {u1,𝓁 2} = 1
2𝓁
(
uδMu −1 + 1
2[uδMu −1,σz]
)
. (49)
The inﬁnitesimal left translation acting on 𝓁 and u can be rewritten as
δ(m)
L u = − i
4κ Tr1δM1{˜u1,u 2} ˜u−1
1 , =− i
4κ Tr1δM10 = 0 , (50)
δ(m)
L 𝓁 = − i
4κ Tr1δM1{˜u1,𝓁 2} ˜u−1
1 = i
4κ
∑
i
Tr(δMτ†
i )σi𝓁 = δm𝓁, (51)
We now address the rotations. As expected, they are generated by the variables 𝓁 and ˜𝓁 in the ISO(3) case.
Proposition II.4. Rotations for ISO(3)
ForD+ = ISO(3), consider a SU(2) group element v∼ 1 +i⃗ ϵ· ⃗J = 1 +V where ⃗J is in the vector representation.
Then the variations of 𝓁 and u under a left inﬁnitesimal SU(2) transformations are given by
δv
L𝓁 =−⟨V1;𝓁−1
1 {𝓁1,𝓁 2}⟩1 =V𝓁−𝓁V δ v
Lu =−⟨V1;𝓁−1
1 {𝓁1,u 2}⟩1 =V u (52)
The variations of 𝓁 and u under a right inﬁnitesimal SU(2) transformations are given instead by the Poisson brackets
with the Hermitian matrix ˜𝓁.
δv
R𝓁 =⟨V1; ˜𝓁−1
1 {˜𝓁1,𝓁 2}⟩1 = 0, δ v
Ru =⟨V1; ˜𝓁−1
1 {˜𝓁1,u 2}⟩1 =uV (53)
In the SB(2, C) case, 𝓁 does not contain the full information about the ﬂux, we need to consider also 𝓁†. Hence, we
can use L =𝓁𝓁† and ˜Lop = ˜𝓁†˜𝓁 to generate the left and right rotations.
Proposition II.5. Rotations for SL(2, C)
ForD+ = SL(2, C), consider a SU(2) group element v = 1 +i⃗ ϵ·⃗ σand the matrix V
v = 1 +i(V− 1
2 TrV 1), V =
(
2ϵz ϵ−
ϵ+ 0
)
=ϵz(1 +σz) +ϵ−σ+ +ϵ+σ−. (54)
Then the variations of 𝓁 andu under a left inﬁnitesimal SU(2) transformations are given by the Poisson brackets with
the Hermitian matrix L =𝓁𝓁†.
δv
L𝓁 =−λ−2
κ {TrVL,𝓁}, δ v
Lu =−λ−2
κ {TrVL,u}, (55)
The generators of the rotations TrVL can be expanded explicitly as:
κ−1 TrVL = κ−1(2ϵzλ2 +ϵ−λz +ϵ+λ¯z) = (2 ϵz(T0 +Tz) +ϵ−T+ +ϵ+T−).
The variations of 𝓁 and u under a right inﬁnitesimal SU(2) transformations are given instead by the Poisson brackets
with the Hermitian matrix ˜Lop = ˜𝓁†˜𝓁.
δ(v)
R u =
˜λ2
κ{TrV (˜Lop)−1,u}, δ (v)
R 𝓁 =
˜λ2
κ{TrV (˜Lop)−1,𝓁} = 0. (56)
