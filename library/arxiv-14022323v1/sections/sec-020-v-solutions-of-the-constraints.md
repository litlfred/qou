---
doc_id: arxiv-14022323v1
doc_title: "Deformed phase space for 3d loop gravity and hyperbolic discrete geometries"
section_id: sec-020-v-solutions-of-the-constraints
section_title: "Solutions of the constraints"
section_number: V
pages: 21-30
source_pdf: arxiv-1402.2323v1.pdf
source_sha256: f1882e3b56971717
toc_source: inferred
doc_brief: "Deformed phase space for 3d loop gravity and hyperbolic discrete geometries — 22 sections: Front matter; Introduction; LQG phase space and its deformatio"
---
We show in this section that the theory is topological, in the sense that the reduced phase space, i.e. the set of
solutions of the constraints, only depends on the topology and not on the choice of cell decomposition. We proceed
in a way completely analogous to the way the moduli space of ﬂat connections is identiﬁed as the set of solutions in
BF theory (2D Yang-Mills at weak coupling). In fact since both cases ISO(3) and SL(2 , C) are expressed in the same
formalism, the proof for the ﬂat case extends in a direct manner to the curved case, once we have re-expressed the
variables in terms of the Heisenberg double variables. Let us consider the SL(2 , C) case since it is new.
Just as in the ﬂat case, ﬁrst we have to gauge ﬁx the (SU(2)) rotational and (SB(2 , C)) deformed translational
symmetries (up to global residual symmetries), then solve the constraints on as many faces and vertices as possible,
until we arrive at equations which only depend on the topology.
We consider the graph dual to a triangulation of a surface of genus g, with V,E,F denoting the sets of vertices,
edges and faces. The set E of edges can be partitioned into 3 sub-sets: a spanning tree T in the graph (with |V|− 1
edges), a set of edgesT∗ dual to a spanning tree in the triangulation (with |F|− 1 =|E|−| V| + 1− 2g edges), and a
set of 2g “crossing” edges CE.
The gauge ﬁxing of the SU(2) symmetry consists of setting ue = I for e∈T . This implies
∀e∈T , u e = ˜ue = I, 𝓁 e = ˜𝓁e. (117)
The gauge ﬁxing of the SB(2, C) symmetry is similar in the dual: we take 𝓁e = I for e∈T ∗ so that
∀e∈T ∗, 𝓁 e = ˜𝓁e = I, u e = ˜ue. (118)
These two gauge ﬁxings are consistent with one another because the condition (117) is left invariant under a
SB(2,C ) transformation (the transformed u(m) is deﬁned by um = (u)mu (m) which means (u)m =m and u(m) = 1
when m = 1), and the condition (118) is left invariant by SU(2) transformations. They can be seen graphically as a
retract of the ribbon lines carrying the SU(2) elements for the edges in T (the solid lines in the Figure 1 are reduced
to two points) and a thinning of the ribbon edges in T∗ so that they become regular edges (and the dashed lines in
the Figure 1 disappear).
We choose arbitrary roots for T and the spanning tree dual to T∗ in the triangulation. This induces a natural
orientation of their edges from the leaves towards the root. There is then a canonical procedure to solve the constraints.
Let us start with the ﬂatness constraints. The vertices of the spanning tree in the triangulation are dual to faces of
the ribbon graph and we denote FT∗ this set of faces. We can solve the set of constraints {Cf}f∈FT∗ except for the
face dual to the root. Indeed, each edge in T∗ is shared by exactly two faces, one being the source and the other the
target with respect to the orientation induced by the root. Moreover, each such edge carries a single SU(2) element
sinceue = ˜ue, which appears in the ﬂatness constraints of the source and target faces only. Moreover, ue only appears
once in those constraints. We can therefore use the constraint at the source face to express ue =f({uα}) as a product
of other SU(2) elements. This expression is then injected in the constraint at the target face. We say that this way ue
has been eliminated. Starting from the faces dual to the leaves, down to the root face, we see that all SU(2) elements
carried by the edges inT∗ are eliminated, since they are expressed as products of the only SU(2) elements we are left
with, i.e. those on the edges in CE. Graphically, this elimination process simply consists in removing the edges of
T∗ which merges all faces together until only one remains, with the ribbon edges of CE on the boundary. It is called
a deletion process.
We proceed similarly for the Gauss constraints. Each edge e∈T carries a single SB(2, C) element since 𝓁e = ˜𝓁e,
which appears in exactly two Gauss constraints, those at the source and target vertices e is incident to. We solve
the Gauss constraints along T , from its leaves down to its root vertex. At each step we use the constraint at the
source vertex to express𝓁e as a product of other elements which is then injected in the constraint at the target vertex.
All{𝓁e}e∈T are thus expressed as functions on {𝓁e}e∈CE. One is left with the constraint at the root vertex on the
remaining variables. Graphically, this process contracts the ribbon edges of T so as to merge the ribbon vertices they
are incident to. This is called a contraction process.
The sequence of contractions and deletions we described above is well known and turns the ribbon graph we started
with in a “rosette” which has a single ribbon vertex, 2 g ribbon edges and a single face, as shown in the Figure 7.
u2
˜u2
u1 ˜u1
𝓁1 𝓁2
˜𝓁1
˜𝓁2
. . .
. . .
FIG. 7: The rosette graph, with a single ribbon vertex, 2 g ribbon edges and a single face.
From this rosette it is trivial to read the remaining constraints,
C =u1˜u−1
2 ˜u−1
1 u2··· u2g−1˜u−1
2g ˜u−1
2g−1u2g = I, (119)
G = ˜𝓁−1
2g ˜𝓁−1
2g−1𝓁2g𝓁2g−1··· ˜𝓁−1
2 ˜𝓁−1
1 𝓁2𝓁1 = I. (120)
We end up with them no matter which triangulation we started with and they clearly depend on the genus only,
meaning that we have successfully deﬁned a topological theory.
Conclusion & Outlook
We have constructed topological models describing ﬂat and hyperbolic discrete geometries. In the ﬂat case, we
have recalled the standard discretization of BF theory and we have reformulated it in the less standard formalism
of Heisenberg double. This reformulation has allowed us to construct in a direct manner a new phase space, namely
SL(2, C), as a deformation of the Heisenberg double of the ﬂat case. The new SL(2, C) phase space is constructed from
the classical r-matrix of sl(2, C) and is interpreted as a deformation of the ﬂat ISO(3) case, with deformed notions of
rotations and translations. This phase space can be viewed as a SU(2) conﬁguration space and a curved momentum
space SB(2, C) (identiﬁed as the hyperboloid of time-like normalized vectors in Minkowski space-time).
Considering a ribbon decomposition of the 2D surface, provided with one copy of SL(2 , C) on each edge, we
introduced closure constraints on vertices and ﬂatness constraints on faces. On the one hand, these constraints
generate rotations and SB(2 , C) translations; on the other hand, they have a natural geometrical meaning: on the
trivalent graph dual to a 2D triangulation, the closure constraint at each vertex (dual to a triangle) imposes the
hyperbolic cosine law on the triangle, and the ﬂatness constraint on each face (dual to a point) ensures that these
triangles are consistently glued in the sense that the triangulation can be embedded in a homogeneous hyperbolic
geometry. From this perspective, we have showed how this new model describes discrete hyperbolic geometries. We
have further proved that this model is topological, in a way similar to discretized BF theory.
This new phase space and model open up many diﬀerent routes to explore.
Link with continuum limit: In the ﬂat case, we know that we have considered a discretization of the BF theory
with Λ = 0. We would like to show that similarly the new model corresponds to a discretization of BF theory with
Λ< 0 (of the formBF +ΛB3). This would ensure that we are indeed describing 3D Riemannian gravity with negative
cosmological constant. It would require understanding how to derive the SL(2 , C) phase space from the continuous
triad and connection ﬁelds of BF theory. This is currently under investigation.
Quantization: Once again in the ﬂat case, we know that the quantization of this model gives rise to LQG which
can be precisely related to the Ponzano-Regge model. In the SL(2 , C) case, we would expect to obtain LQG and the
Turaev-Viro model deﬁned in terms of Uq(su(2)) (with q real though). Some elements of the quantization process
already exist. For example in [20], the quantum analogue of the components of 𝓁 are given, with q =eℏκ
𝓁→ ˆ𝓁 =
( K−1 0
−(q
1
2−q− 1
2 )J+ K
)
l→ ˆl =
(
K (q
1
2−q− 1
2 )J−
0 K−1
)
. (121)
Hence it seems natural to identify λ→K−1 =q−Jz/2,z→− (q
1
2−q− 1
2 )J+,z→− (q
1
2−q− 1
2 )J−, where we recognize
the usualUq(su(2)) generators. The quantum version R of the classical r-matrix becomes
r = iκ
4


1
−1
4 −1
1

 ↝ R =q− 1
4


q
1
2
1
q
1
2−q− 1
2 1
q
1
2

∼ 1−iℏr. (122)
The quantum version of the Poisson bracket is then given by
R†ˆ𝓁1ˆ𝓁2 = ˆ𝓁2ˆ𝓁1R†, R †ˆl1ˆl2 = ˆl2ˆl1R†, R †ˆl1ˆ𝓁2 = ˆ𝓁2ˆl1R†, (123)
which give then theUq(su(2)) commutation relations
KJ±K−1 =q± 1
2J±, [J+,J−] = K 2−K−2
q1/2−q−1/2. (124)
The precise quantization procedure is currently under investigation.
Braiding: In the quantum group case such as forUq(su(2)), the tensor product becomes ”non-commutative” which
leads to the notion of braiding. This braiding is characterized by the quantum R-matrix. In the construction we have
proposed here, there are diﬀerent braidings involved. We have seen that both the translations and the rotations have
a diﬀerent type of braiding in Proposition II.2 and II.3. We have also seen that the vector ˆb was constructed from
the boosts, using a diﬀerent braiding (cf (98)). It would be interesting to see how these braidings relate together and
to theUq(su(2)) braiding used to construct the observables in the LQG context [10, 11]. A priori the braiding of the
symmetries is likely to be related to the braiding of the Drinfeld double Uq(SL(2, C)). The quantum analogue of the
braiding for the ˆb is less clear.
Link with Chern-Simons: It is well known that a BF theory with a cosmological constant can be rewritten
as a Chern-Simons theory [6, 22, 23]. The discretization of the phase space approach to Chern-Simons theory is
well-understood and is given by the Fock-Rosly formalism [21]. In the ﬂat case Λ = 0, the link between the discretized
BF theory and the Fock-Rosly formalism was given in [4]. It would be interesting to see how their approach can be
generalized to our construction.
Curved twisted geometries: Spin networks deﬁned with gauge group SU(2) can be interpreted as the quan-
tization of a special type of discrete geometries, the twisted geometries [24]. The generalization of this framework
to the curved case would be extremely interesting. Another useful tool, related to the twisted geometries, is their
parametrization in terms of spinor variables [25–27]. The quantum group version of this approach has been described
in details in [11]. It would be interesting to explore what are the classical analogue of these spinor operators and how
they could be used to parametrize the SL(2 , C) phase space. Essentially one would like to deﬁne the variables that
transforms as spinors or vectors under the action of the non trivial Poisson Lie group SU(2). This is currently under
investigation.
Other signatures and signs for Λ: For simplicity we have focused here on the Euclidian case with Λ ≤ 0. The
other combinations are also of interest. For example, the Euclidian case with Λ > 0 would be interesting to explore
to get discrete spherical geometries. It would lead supposedly to the quantum group Uq(su(2)) with q root of unity.
In this case, it is well known that this quantum group is not a Hopf algebra but a quasi-Hopf algebra. Hence, at the
classical level, we would expect to deal with quasi-bialgebras [29]. This is currently under investigation.
Insights for the 4D case? The fact that the cosmological constant is implemented using a quantum group in
a 3D space-time has been used as a motivation to do the same thing for a 4D space-time [30–33]. The proof of this
conjecture is a long standing problem. Thanks to our model we have now some new tools to explore if this proposal
is actually justiﬁed. Indeed, we can expect that unlocking the link between our model with the continuum model in
3D will shed some new light on how the kinematical space is aﬀected by Λ ⁄= 0.
Acknowledgements
We would like to thank L. Freidel for sharing his idea regarding the use of the ribbon formalism in LQG. We are also
grateful to B. Schroers for an enlightening discussion on our approach and its relation to the Fock-Rosly formalism.
M. Dupuis also thanks C. Meusburger and K. Noui for interesting discussions. M. Dupuis and F. Girelli acknowledge
ﬁnancial support from the Government of Canada through respectively a Banting fellowship and a NSERC Discovery
grant.
Appendix A: The ISO(3) case
Generators andr-matrix: The so(3) generators (in the spin 1 representation) can be written as 3×3 anti-symmetric
matrices:
j1 =


0 0 0
0 0 −1
0 1 0

, j 2 =


0 0 1
0 0 0
−1 0 0

, j 3 =


0 −1 0
1 0 0
0 0 0

. (A1)
They satisfy the following commutation relations: [ ji,jj] = ϵ k
ij jk. The generators of the Abelian Lie algebra R3 are
3-vectors:
e1 =


1
0
0

, e2 =


0
1
0

, e3 =


0
0
1

. (A2)
We can write the generators of the classical double of so(3) using 4× 4 matrices:
Ji =
(
ji 0
0 0 0 0
)
, E i =
(
03×3 ei
0 0 0 0
)
. (A3)
Then the r-matrix is given by
r =
∑
i
Ei⊗Ji =


0 0 0 J1
0 0 0 J2
0 0 0 J3
0 0 0 0

, r t =
∑
i
Ji⊗Ei =


0 E3 −E2 0
−E3 0 E1 0
E2 −E1 0 0
0 0 0 0

. (A4)
They are 16× 16 matrices written by blocks of 4× 4 matrices. If so(3) with generators Ji is equipped with the trivial
cocycle δ = 0 then the Abelian Lie algebra R3 is its dual Lie algebra. Its associate cocycle is δ(Ek) =ϵk
ijEi⊗Ej. To
completely precise the structures of the classical double d0(so(3)), we need to introduce the d0-invariant bilinear form
which characterizes the fact that Ei is the dual of Ji:⟨Ei,Jj⟩ =δi
j,⟨Ji,Jj⟩ =⟨Ei,Ej⟩ = 0.
The Heisenberg double and Poisson bracket structure: Let D∈ ISO(3), its left decomposition is given by
D = (R, X) =𝓁u, 𝓁 =
(
I3×3 X
0 0 0 1
)
, u=
(
R 0
0 0 0 1
)
, (A5)
where X is a 3-vector and R is a 3× 3 rotation matrix. Introducing the notation D1 = D⊗ I and D2 = I⊗D, its
commutation relations, for ISO(3) seen as a Heisenberg double, can be written as
{D1,D 2} =−rD1D2 +D1D2rt. (A6)
which imply for the rotation and translation variables, u and 𝓁 respectively,
{𝓁1,𝓁 2} =−[r,𝓁 1𝓁2], {𝓁1, u2} =−𝓁1ru2, {u1, 𝓁2} =𝓁2r†u1, {u1,u 2} =−[r†,u 1u2]. (A7)
This gives as back the usual Poisson brackets of the ﬂux and holonomy variables of LQG,
{Xi,Xj} =ϵk
ijXk, {Xi, R} =−jiR, {R, R} = 0. (A8)
For the right Iwasawa decomposition of ISO(3), D = ˜u˜𝓁, we get,
{˜𝓁1, ˜𝓁2} =−[r, ˜𝓁1˜𝓁2], {˜𝓁1, ˜u2} = ˜u2r˜𝓁1, {˜u1, ˜𝓁2} =−˜u1rt˜𝓁2, {˜u1, ˜u2} =−[rt, ˜u1˜u2], (A9)
or equivalently,
{ ˜Xi, ˜Xj} =ϵ k
ij ˜Xk, { ˜Xi, ˜R} = ˜Rji, { ˜R, ˜R} = 0. (A10)
Appendix B: The SL(2, C) case
Generators and r-matrix: The su(2) generators (in the spin 1/2 representation) can be represented by the Pauli
matrices⃗ σsatisfying [σi,σj] = 2iϵk
ijσk. Explicitly,
σx =
(
0 1
1 0
)
, σ y =
(
0 −i
i 0
)
, σ x =
(
1 0
0 −1
)
. (B1)
The generators of sb(2, C) which generate the triangular matrix 𝓁 are modiﬁed boosts deﬁned by
κ−1τi =iσi− i
2[σz,σi] =iσi +ϵk
ziσk (B2)
κ−1τx =iσx +σy =
(
0 0
2i 0
)
, κ −1τy =iσy−σx =iτx =
(
0 0
−2 0
)
, κ −1τz =iσz =
(
i 0
0 −i
)
.
They satisfy the commutation relations, [τi,τ j] = 2iκ(δjzτi−δizτj).
The r-matrix then explicitly reads as,
r = 1
4
∑
i
τi⊗σi = iκ
4


1
−1
4 −1
1

 and rt = 1
4
∑
i
σi⊗τi = iκ
4


1
−1 4
−1
1

. (B3)
If su(2) with generators σi is equipped with the cocycle δ(σk) = 2 iκ
(
δi
kδj
z−δj
kδi
z
)
σi⊗σj, then the Lie algebra
sb(2, C) is its dual algebra. Its associated cocycle is δ∗(τk) = 2iϵk
ijτi⊗τj. To precise completely the structures of
the classical double d(su(2)), we need to introduce the d-invariant bilinear form which characterizes the fact that τi
is the dual of σi:⟨τi,σj⟩ =δi
j,⟨σi,σj⟩ =⟨τi,τ j⟩ = 0.
The Heisenberg double and Poisson bracket structure: The phase space SL(2 , C) can be seen as a Heisenberg
double. Then its symplectic structure is given by (18) for its left Iwasawa decomposition where D =𝓁u∈ SL(2, C).
We expand the SL(2, C) Poisson brackets (19), (21) explicitly in terms of the components of the momentum variables
𝓁, l = (𝓁†)−1 and conﬁguration variables u.
• The brackets between components of the triangular matrix 𝓁 and 𝓁†:
{λ,z} = iκ
2 λz, {λ,z} =−iκ
2 λz, {z,z} =−iκ
(
λ2−λ−2)
, (B4)
• The brackets between components of the unitary matrix u:
{α,β} =−iκ
2αβ, {α, ¯β} =−iκ
2α ¯β, {α, ¯α} =iκ|β|2,
{¯α,β} = iκ
2 ¯αβ, {¯α, ¯β} = iκ
2 ¯α ¯β, {β, ¯β} = 0,
(B5)
• The brackets between 𝓁 or l and u:
{λ,α} =−iκ
4λα, {λ,β} = iκ
4λβ, {λ, ¯α} = iκ
4λ¯α, {λ, ¯β} =−iκ
4λ ¯β,
{λ−1,α} = iκ
4λ−1α, {λ−1,β} =−iκ
4λ−1β, {λ−1, ¯α} =−iκ
4λ−1 ¯α, {λ−1, ¯β} = iκ
4λ−1 ¯β,
{z,α} =−iκ
4 (zα + 4λ−1β), {z,β} = iκ
4zβ, {z, ¯α} = iκ
4z ¯α, {z, ¯β} =−iκ
4 (z ¯β− 4λ−1 ¯α),
{¯z, ¯α} = iκ
4 (¯z ¯α + 4λ−1 ¯β), {¯z, ¯β} =−iκ
4 ¯z ¯β, {¯z,α} =−iκ
4 ¯zα, {¯z,β} =−iκ
4 (−¯zβ + 4λ−1α),
(B6)
Let us now use the relation between the right and left Iwasawa decompositions to determine the Poisson brackets
between the𝓁,u variables of the left Iwasawa decomposition and the˜𝓁, ˜u variables of the right Iwasawa decomposition.
Starting from 𝓁u = ˜u˜𝓁, we get rid of ˜u by considering ˜𝓁†˜𝓁 =u−1𝓁†𝓁u, which gives
(˜λ2 +|˜z|2 ˜λ−1˜z
˜λ−1˜z ˜λ−2
)
=
(
α β
−β α
)(
λ2 +|z|2 λ−1z
λ−1z λ −2
)(
α −β
β α
)
. (B7)
We deduce that
˜λ−2 =λ−2 +|β|2(
λ2−λ−2 +|z|2)
−λ−1(
αβz +αβz
)
˜z = ˜λ
(
−αβ
(
λ2−λ−2 +|z|2)
+λ−1(
α2z−β2z
))
.
(B8)
This allows to evaluate the Poisson brackets between ˜𝓁 and 𝓁 and u,
{
˜𝓁−1
1 ,u 2
}
=u2r ˜𝓁−1
1 ,
{
˜𝓁1,𝓁 2
}
= 0. (B9)
From the ﬁrst equality of the above equation, we can in particular infer that
{˜l1,u 2} =−˜l1u2r†. (B10)
Finally, using ˜u =𝓁u˜𝓁−1, we get
{˜u1,u 2} = 0, {˜u1,𝓁 2} =−r† ˜u1𝓁2. (B11)
In terms of the components, we have
• The brackets between ˜𝓁 and u:
{˜λ,α} =−iκ
4α˜λ, {˜λ,α} =iκ
4α˜λ, {˜λ,β} =−iκ
4β˜λ, {˜λ,β} =−iκ
4β˜λ, (B12)
{˜z,α} =−iκ
4α˜z, {˜z,α} =iκ
4α˜z−iκ˜λ−1β, {˜z,β} =−iκ
4β˜z, {˜z,β} =iκ
4β˜z +iκ˜λ−1α. (B13)
• The brackets between ˜𝓁† and u:
{˜z,α} =−iκ
4 (−4β˜λ−1 + ˜zα), {˜z,β} = iκ
4 ˜zβ, {˜z,β} =−iκ
4 (4α˜λ−1 +β˜z), {˜z,α} = iκ
4 ˜zα. (B14)
Appendix C: Inﬁnitesimal symmetries
Translations
We have the translations realized as
D→mD =m𝓁u = (m)𝓁 (m)u→
{ (m)u =u
(m)𝓁 =m𝓁 , D →Dm =𝓁um =𝓁(m) u(m)→
{ (u)mu (m) =mu
𝓁(m) =𝓁
( (u)m
) (C1)
ISO(3) case, translation: In the case of the right translation for ISO(3), we have (u)m = umu−1 and u(m) = u.
Setting m = 1 +δm = 1 +⃗ ε· ⃗E, and plugging it into (C1), we obtain
Inﬁnitesimal left translations:
{
δ(m)
L u = 0
δ(m)
L 𝓁 =δm𝓁 , Inﬁnitesimal right translations:
{
δ(m)
R u = 0
δ(m)
R 𝓁 =𝓁 (uδmu−1) (C2)
Let us calculate now the diﬀerent Poisson brackets we proposed in Proposition II.2.
δ(m)
R u =⟨δm1;u−1
1 {u1,u 2}⟩ 1 =⟨δm1; 0⟩1 = 0 , (C3)
δ(m)
R 𝓁 =⟨δm1;u−1
1 {u1,𝓁 2}⟩1 =⟨δm1;u−1
1 𝓁2rtu1⟩1 =
∑
i
⟨⃗ ε· ⃗E⊗ 1;u−1Jiu⊗𝓁Ei⟩1 = 𝓁 (uδmu−1) (C4)
δ(m)
L u =⟨δm1;{˜u1,u 2} ˜u−1
1 ⟩1 =⟨δm1; 0⟩1 = 0 (C5)
δ(m)
L 𝓁 =⟨δm1;{˜u1,𝓁 2} ˜u−1
1 ⟩1 =⟨δm1;𝓁2rt˜u1, ˜u−1
1 ⟩1 =
∑
i
⟨⃗ ε· ⃗E⊗ 1;Ji⊗𝓁Ei⟩1 = δm𝓁 (C6)
SL(2, C) case, deformed translation: We write again m = 1 +δm ∈ SB(2, C), and furthermore introduce
M =mm†, as well as δM =δm +δm†. We can actually express δm in terms of δM .
δm =
(
εz 0
ε+ −εz
)
, δM =
(
2εz ε−
ϵ+ −2εz
)
, 1
2[δM,σz] =
(
0 −ε−
ε+ 0
)
, δm = 1
2
(
δM + 1
2[δM,σz]
)
. (C7)
We focus ﬁrst on the right inﬁnitesimal deformed translations. We deduce the twisted inﬁnitesimal translation (u)δm,
coming from (u)m in (C1), using (u)M =uMu −1,
(u)δm = 1
2
(
uδMu −1 + 1
2[uδMu −1,σz]
)
. (C8)
This allows to recover each of the transformations.
δ(m)
R u = u(m)−u∼ (1− (u)δm)u (1 +δm)−u = 1
4u [δM,σz−u−1σzu], (C9)
δ(m)
R 𝓁 = 𝓁( (u)δm) = 𝓁1
2
(
uδMu −1 + 1
2[uδMu −1,σz]
)
. (C10)
We would like now to relate the expression in terms of the Poisson brackets given in (II.3) to these inﬁnitesimal
transformations. For this we use once again the explicit expression Poisson brackets.
Tr1δM1u−1
1 {u1,u 2} = Tr 1δM1u−1
1 (r†u1u2−u1u2r†) =
∑
i
(
Tr(uδMu−1τ†
i ) (σiu)− Tr(δMτ†
i ) (uσi)
)
. (C11)
Then coming back to the expression of τi in terms of the Pauli matrices, τ†
i =−iκ(σi + 1
2[σz,σi]), and using the
identity∑
i Tr(Aσi)σi = 2A− TrA 1, holding for arbitrary 2×2 matrices A, we have:
∑
i
Tr(Aτ†
i )σi = iκ(−2A− [A,σz] + TrA). (C12)
Putting the pieces together, we ﬁnally get:
κ−1 Tr1δM1u−1
1 {u1,u 2} = −i
2
(
(uδMu−1 + 1
2[uδMu−1,σz])u−u (δM + 1
2[δM,σz])
)
= iu
4 [δM,σz−u−1σzu],
κ−1 Tr1δM1u−1
1 {u1,𝓁 2} = −κ−1 Tr1δM1u−1
1 𝓁2r†u1 =− 1
4κ𝓁
∑
i
Tr(uδMu−1τ†
i )σi
= i𝓁
2
(
uδMu−1 + 1
2[uδMu−1,σz]
)
, (C13)
which match respectively (C9) and (C10), modulo the factor−i. Let us consider now the inﬁnitesimal left translations,
which are much easier to determine, since we are using the left decomposition. By inspection of (C1), we have directly
that
δ(m)
L u = 0, δ (m)
L 𝓁 =δm𝓁. (C14)
We now evaluate directly the Poisson brackets from Proposition II.3 (TO CHECK again)
δ(m)
L u = − i
4κ Tr1δM1{˜u1,u 2} ˜u−1
1 , =− i
4κ Tr1δM10 = 0 , (C15)
δ(m)
L 𝓁 = − i
4κ Tr1δM1{˜u1,𝓁 2} ˜u−1
1 = i
4κ
∑
i
Tr(δMτ†
i )σi𝓁 = δm𝓁, (C16)
where we used (C7) and (C12) in the last equation.
Rotations
The action of the rotations is given by
D→Dv =𝓁uv =𝓁(v) u(v)→
{
u(v) =uv
𝓁(v) =𝓁 , D →vD =v𝓁u = (v)𝓁 (v)u→
{ (v)u =v(𝓁)u
(v)𝓁v (𝓁) =v𝓁 (C17)
ISO(3) case, rotation: A quick inspection of (C17) with v = 1 +i⃗ ε·J = 1 +V in mind leads to
Inﬁnitesimal left rotations:
{
δ(v)
L u =V u
δ(v)
L 𝓁 =V𝓁−𝓁V , Inﬁnitesimal right rotations:
{
δ(v)
R u =uV
δ(v)
R 𝓁 = 0 . (C18)
Let us calculate now the diﬀerent Poisson brackets we proposed in Proposition II.4.
δv
L𝓁 = −⟨V1;𝓁−1
1 {𝓁1,𝓁 2}⟩1 =⟨V1;𝓁−1
1 (r𝓁1𝓁2−𝓁1𝓁2r)⟩1 =
∑
i
⟨⃗ ε· ⃗J; (𝓁−1Ei𝓁⊗Ji𝓁−Ei⊗𝓁Ji)⟩1 =V𝓁−𝓁V,(C19)
δv
Lu = −⟨V1;𝓁−1
1 {𝓁1,u 2}⟩1 =⟨V1;𝓁−1
1 𝓁1ru2⟩1 =
∑
i
⟨⃗ ε· ⃗J;Ei⊗Jiu⟩1 = V u. (C20)
δv
R𝓁 = ⟨V1; ˜𝓁−1
1 {˜𝓁1,𝓁 2}⟩1 =⟨V1; 0⟩1 = 0, (C21)
δv
Ru = ⟨V1; ˜𝓁−1
1 {˜𝓁1,u 2}⟩1 =⟨V1; ˜𝓁−1
1 u2r˜𝓁1⟩1 =
∑
i
⟨⃗ ε· ⃗J;Ei⊗uJi⟩1 = uV, (C22)
SL(2, C) case, rotation: We are going to plug in v = 1 +i⃗ ε·⃗ σinto (C17) to get the action of the left inﬁnitesimal
rotation. To study the transformation of 𝓁 under such inﬁnitesimal rotation, it is actually convenient to look at how
L transforms since L→vLv−1. Recalling the expressions for 𝓁 and L,
𝓁 =
(
λ 0
z λ−1
)
, L =
(
λ2 λ ¯z
λz λ−2 +|z|2
)
,
we explicitly parameterize the SU(2) matrix v and we get the parameters (v)λ and (v)z of (v)𝓁 as functions of 𝓁 and
v:
v =
(
α − ¯β
β ¯α
)
⇒
⏐⏐⏐⏐
(v)λ2 = |α|2λ2 +|β|2(λ−2 +|z|2)− ¯α ¯βλz−αβλ¯z
(v)λ (v)z = ¯α2λz−β2λ¯z + ¯αβ(λ2−λ−2−|z|2)
Replacing v by its inﬁnitesimal version, we get at leading order in ε the components of δ(v)
L 𝓁:
δ(v)
L λ =λ(v)−λ∼ i
2(ε−z−ε+¯z), δ (v)
L z =z(v)−z∼− 2iεzz− i
2λz(ε−z−ε+¯z) + i
λε+(λ2−λ−2−|z|2). (C23)
The twisted SU(2) transformation v(𝓁) is given by v(𝓁) = ( (v)𝓁)−1v𝓁 and its inﬁnitesimal version is
v(𝓁) = 1 +i⃗ε′·⃗ σ with ϵ′
z =ϵz + zε− + ¯zε+
2λ , ϵ ′
+ =λ−2ε+. (C24)
That v(𝓁) is not simply obtained from v by conjugation by 𝓁 comes from the fact that triangular matrices are not
stable under conjugation by SU(2) matrices and vice-versa. This allows to recover the components ofδ(v)
L u∼i(⃗ε′·⃗ σ)u.
δ(v)
L α = i(ε′
zα +ε′
−β) = i(εzα + 1
2λ−1(ε−z +ε+¯z)α +λ−2ε−β)
δ(v)
L β = i(−ε′
zβ +ε′
+α) = i(−εzβ− 1
2λ−1(ε−z +ε+¯z)β +λ−2ε+α) (C25)
We can recover these transformations thanks to the Poisson brackets given in Proposition II.5 by brute force. We
ﬁrst recall that
κ−1 TrVL = κ−1(2ϵzλ2 +ϵ−λz +ϵ+λ¯z) = (2 ϵz(T0 +Tz) +ϵ−T+ +ϵ+T−). (C26)
We have then from Proposition II.5
δ(v)
L 𝓁 =−λ−2{κ−1 TrVL,𝓁}, δ (v)
L u =−λ−2{κ−1 TrVL,u}, (C27)
and by considering each component, we prove they match (C23) and (C25).
δ(v)
L z = −κ−1λ−2{2εzλ2 +ε−λz +ε+λ¯z, z} =−2iεzz +iε+λ−1(λ2−λ−2− 1
2|z|2)−iε−λ−1z2 (C28)
δ(v)
L λ = −λ−2κ−1{2εzλ2 +ε−λz +ε+λ¯z, λ} = 1
κλ2 (ε−{λ,λz} +ε+{λ,λ ¯z}) = i
2(ε−z−ε+¯z), (C29)
δ(v)
L α = −κ−1λ−2{2εzλ2 +ε−λz +ε+λ¯z, α} = i(εzα + 1
2λ−1(ε−z +ε+¯z)α +λ−2ε−β) (C30)
δ(v)
L β = −κ−1λ−2{2εzλ2 +ε−λz +ε+λ¯z, β} = i(−εzβ− 1
2λ−1(ε−z +ε+¯z)β +λ−2ε+α) (C31)
The right rotations take a simple form as one can see in (C17). Their inﬁnitesimal version is therefore given by
δ(v)
R 𝓁 = 0, δ (v)
R u =iu(⃗ ε·⃗ σ). (C32)
We want to show how to recover these expressions from the Poisson brackets in (II.5). The action on the 𝓁 variable
is direct since{˜𝓁,𝓁} = 0.
δ(v)
R 𝓁 =
˜λ2
κ{TrV (˜Lop)−1,𝓁} = 0. (C33)
We calculate the action on u component by component, using (B12).
δ(v)
R u =
˜λ2
κ{TrV (˜Lop)−1,u}↝
{
δ(v)
R α =i(εzα−ε+β)
δ(v)
R β =i(εzβ +ε+α) ↝δ(v)
R u =iu(⃗ ε·⃗ σ). (C34)
[1] S. Carlip, Quantum gravity in 2+1 dimensions , Cambridge, UK: Univ. Pr. (1998)
[2] L. Freidel and D. Louapre, Ponzano-Regge model revisited II: Equivalence with Chern-Simons , gr-qc/0410141.
[3] K. Noui, Three Dimensional Loop Quantum Gravity: Particles and the Quantum Double , J. Math. Phys. 47 (2006) 102501
[gr-qc/0612144].
[4] C. Meusburger and K. Noui, The Hilbert space of 3d gravity: quantum group symmetries and observables , Adv. Theor.
Math. Phys. 14 (2010) 1651 [arXiv:0809.2875 [gr-qc]].
[5] K. Noui and A. Perez, Three-dimensional loop quantum gravity: Physical scalar product and spinfoam models, Class. Quant.
Grav. 22 (2005) 1739 [gr-qc/0402110].
[6] E. Witten, (2+1)-Dimensional Gravity as an Exactly Soluble System , Nucl. Phys. B 311 (1988) 46.
[7] V. G. Turaev and O. Y. Viro, State sum invariants of 3 manifolds and quantum 6j symbols , Topology 31 (1992) 865.
[8] J. Roberts, Skein theory and Turaev-Viro invariants , Topology, 34, 4, (1995) 771-787.
[9] K. Noui, A. Perez and D. Pranzetti, Canonical quantization of non-commutative holonomies in 2+1 loop quantum gravity ,
JHEP 1110 (2011) 036. [arXiv:1105.0439 [gr-qc]].
[10] M. Dupuis and F. Girelli, Quantum hyperbolic geometry in loop quantum gravity with cosmological constant , Phys. Rev. D
87 (2013) 121502 [arXiv:1307.5461 [gr-qc]].
[11] M. Dupuis and F. Girelli, Observables in loop quantum gravity with a cosmological constant , [arXiv:1311.6841 [gr-qc]].
[12] V. Bonzom and L. Freidel, The Hamiltonian constraint in 3d Riemannian loop quantum gravity , Class. Quant. Grav. 28
(2011) 195006 [arXiv:1101.3524 [gr-qc]].
[13] V. Bonzom and E. R. Livine, A New Hamiltonian for the Topological BF phase with spinor networks , arXiv:1110.3272
[gr-qc].
[14] S.A. Frolov, Gauge-invariant Hamiltonian formulation of lattice Yang-Mills theory and the Heisenberg double ,
Mod.Phys.Lett. A10 (1995) 2619-2632 [arXiv:hep-th/9501143]
[15] S.A. Frolov, Hamiltonian lattice gauge models and the Heisenberg double, Mod.Phys.Lett. A10 (1995) 2885-2896 [arXiv:hep-
th/9502121]
[16] Y. Kosmann-Schwarzbach, Lie bialgebras, Poisson Lie groups and dressing transformations . (1997). Lecture Notes in
Physics 495, (1997), 104-170.
[17] V. Chari and A. Pressley, A guide to quantum groups , Cambridge, UK: Univ. Pr. (1994)
[18] J. H. Lu, Multiplicative and Aﬃne Poisson Structures on Lie Groups , PhD thesis, University of California, Berkeley, 1990.
[19] G. Marmo, A. Simoni and A. Stern, “Poisson lie group symmetries for the isotropic rotator,” Int. J. Mod. Phys. A 10
(1995) 99 [hep-th/9310145].
[20] A. Stern and I. Yakushin, “Deformation quantization of the isotropic rotator,” Mod. Phys. Lett. A 10 (1995) 399 [hep-
th/9312125].
[21] V. V. Fock and A. A. Rosly, Poisson structure on moduli of ﬂat connections on Riemann surfaces and r matrix , Am. Math.
Soc. Transl. 191 (1999) 67 [math/9802054 [math-qa]].
[22] C. Meusburger and B. J. Schroers, Quaternionic and Poisson-Lie structures in 3d gravity: The Cosmological constant as
deformation parameter, J. Math. Phys. 49 (2008) 083510 [arXiv:0708.1507 [gr-qc]].
[23] B. J. Schroers, Quantum gravity and non-commutative spacetimes in three dimensions: a uniﬁed approach , Acta Phys.
Polon. Supp. 4 (2011) 379 [arXiv:1105.3945 [gr-qc]].
[24] L. Freidel and S. Speziale, Twisted geometries: A geometric parametrisation of SU(2) phase space, Phys. Rev. D 82, 084040
(2010).
[25] F. Girelli and E. R. Livine, Reconstructing quantum geometry from quantum information: Spin networks as harmonic
oscillators, Class. Quant. Grav. 22 (2005) 3295 [gr-qc/0501075].
[26] L. Freidel and E. R. Livine, The Fine Structure of SU(2) Intertwiners from U(N) representations, J. Math. Phys. 51 (2010)
082502 [arXiv:0911.3553 [gr-qc]].
[27] M. Dupuis, S. Speziale and J. Tambornino, Spinors and Twistors in Loop Gravity and spinfoams , arXiv:1201.2120 [gr-qc].
[28] L. Freidel and S. Speziale, From twistors to twisted geometries , Phys. Rev. D 82 (2010) 084041.
[29] M. Bangoura, Y. Kosmann-Schwarzbach, The Double of a Jacobian Quasi-Bialgebra , Letters in Mathematical Physics 28,
13-29, 1993.
[30] D. Yetter, Generalized Barrett-Crane Vertices and Invariants of Embedded Graphs , arXiv:math/9801131 [math.QA]
[31] K. Noui and P. Roche, Cosmological deformation of Lorentzian spinfoam models , Class. Quant. Grav. 20 (2003) 3175
[gr-qc/0211109].
[32] W. J. Fairbairn and C. Meusburger, Quantum deformation of two four-dimensional spinfoam models , J. Math. Phys. 53
(2012) 022501 [arXiv:1012.4784 [gr-qc]].
[33] M. Han, 4-dimensional Spin-foam Model with Quantum Lorentz Group , J. Math. Phys. 52 (2011) 072501.
