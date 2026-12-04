---
doc_id: arxiv-1403.7482v1
doc_title: "Deformed Spinor Networks for Loop Gravity: Towards Hyperbolic Twisted Geometries"
section_id: sec-001-i-standard-spinor-phase-space-and-holonomy-recon
section_title: "I Standard spinor phase space and holonomy reconstruction"
section_number: null
pages: 2-4
source_pdf: arxiv-1403.7482v1.pdf
source_sha256: 9eabd4bbf29b1dfa
toc_source: outline
doc_brief: "Deformed Spinor Networks for Loop Gravity: Towards Hyperbolic Twisted Geometries — 10 sections: Front matter; Introduction; I Standard spinor phase space and"
---
Let us consider a spinor |ζ⟩∈ C2 and its conjugate⟨ζ|∈ C2,
|ζ⟩ =
(
ζ0
ζ1
)
, ⟨ζ| = (¯ζ0, ¯ζ1), (1)
provided with the canonical Poisson brackets:
{ζ0, ¯ζ0} ={ζ1, ¯ζ1} =−i. (2)
We also introduce the dual spinor:
|ζ] =
(
−¯ζ1
¯ζ0
)
=
(
0 −1
1 0
)
|¯ζ⟩, [ζ| =
(
−ζ1
ζ0
)
. (3)
We will also write NA =ζA ¯ζA for the modulus of the spinor components for A = 0, 1 and N =N0 +N1 for their
sum. It is easy to check that these generate dilatations on the complex variables:
{NA,ζB} =iδABζA, {NA, ¯ζB} =−iδAB ¯ζB.
Considering the rank-1 Hermitian matrix X≡ |ζ⟩⟨ζ|, one deﬁnes its projection onto the identity and the Pauli
matrices σi for i = 1..3:
X0 = 1
2Tr|ζ⟩⟨ζ| = 1
2⟨ζ|ζ⟩ = N0 +N1
2 = N
2 , ⃗X = 1
2Tr⃗ σ|ζ⟩⟨ζ| = 1
2⟨ζ|⃗ σ|ζ⟩∈ R3, X =
(
X0I + ⃗X·⃗ σ
)
. (4)
These satisfy the obvious equality X0 =|⃗X| and their Poisson brackets form a su(2) algebra:
{Xi,Xj} =ϵijkXk, {X0, ⃗X} = 0. (5)
We can also decompose this in self-dual and anti-self-dual components:
X =X0I +X3σ3 +X+σ− +X−σ+ =
(
(X0 +X3) X−
X+ (X0−X3)
)
, X + = ¯ζ0ζ1, X − =ζ0 ¯ζ1,
{X3,X±} =∓iX± {X+,X−} =−2iX3. (6)
Note that [ζ|⃗ σ|ζ] =−⟨ζ|⃗ σ|ζ⟩ hence the dual spinor|ζ] deﬁnes the opposite vector−⃗X. The vector ⃗X actually generates
SU(2) transformations on the spinor:
{⃗X,|ζ⟩} = i
2⃗ σ|ζ⟩, e {⃗ u·⃗X,•}|ζ⟩ =e
i
2⃗ u·⃗ σ|ζ⟩, e
i
2⃗ u·⃗ σ∈ SU(2). (7)
These ﬁnite SU(2) transformations act on the spinor ζ as 2×2 matrices as in the fundamental representation while
they simply induce 3d rotations on the vector ⃗X:
|ζ⟩ −→g|ζ⟩
|ζ] −→ g|ζ]
)
↝ X −→gXg −1↝
(X0 −→ X0
⃗X −→ g−1⊿ ⃗X (8)
where the spinor ζ and its dual both transform properly under SU(2) transformations. We can also give the details
of the inﬁnitesimal transformations of the spinor components:
{X3,ζ 0} = i
2ζ0 {X3,ζ 1} =−i
2ζ1
{X+,ζ 0} =iζ1 {X+,ζ 1} = 0
{X−,ζ 0} = 0 {X−,ζ 1} =iζ0
We now consider one oriented edge of a twisted geometry. We have two vectors at each end of the edge, ⃗X and ⃗~X,
and a SU(2) group element g. We assume the standard T∗SU(2) Poisson brackets:
{Xi,g} =−i
2gσi, {~Xi,g} = +i
2σig, {g,g} = 0, (9)
{Xi,Xj} =ϵijkXk, {~Xi, ~Xj} =ϵijk~Xk. (10)
Now we further impose the condition that the holonomy g sends one vector onto the other, which can be equivalent
written in terms of the corresponding 2×2 Hermitian matrices X and ~X (see Fig. 1):
g−1⊿ ⃗X =−⃗~X, gXg −1 = ~Xs, with X = 1
2(|⃗X| I + ⃗X·⃗ σ), ~Xs = 1
2(|⃗~X| I− ⃗~X·⃗ σ). (11)
The sign ﬂip is important for the consistency of this condition with the Poisson brackets. Indeed it compensates
the sign diﬀerence in the brackets of X and ~X with the holonomy g in (9) so that the brackets of this parallel
transport condition with g, X and ~X vanish. This condition gXg−1 = ~Xs can be re-written in terms of 3d Poincar´ e
transformations or equivalently as ISO(3)∼ SU(2) ⋉ R3 group elements represented as pairs consisting of a rotation
and a translation :
(g, ⃗X) = (I, ⃗X)(g, 0) = (g, 0)(I,−⃗~X) = (g,−g⊿ ⃗~X).
Noticing that the parallel transport condition gX = ~Xsg does not entirely ﬁx the holonomy g in terms of the two
vectorsX and ~X but leaves the possibility of an arbitrary 3d rotation around the ⃗X axis for instance. It is possible to
replace this condition by a slightly stronger one using spinor variables. This parametrization of twisted geometries in
terms of spinors allows to reconstruct both vectors variables X, ~X and SU(2) holonomies g as composite observables
on the spinor phase space. These structures are called the spinor networks.
Starting with two spinors ζ and ˜ζ as above, we deﬁne the vectors X and ~X as previously:
X =|ζ⟩⟨ζ|, ~X =|˜ζ⟩⟨˜ζ|. (12)
We assume the norm matching condition,⟨ζ|ζ⟩−⟨ ˜ζ|˜ζ⟩ = 0, which implies that ⃗X and ⃗~X have equal norms. We then
deﬁne the holonomy g as the unique SU(2) group element mapping the C2 orthonomal basis|ζ⟩,|ζ] to|˜ζ],−|˜ζ⟩:
g = |˜ζ]⟨ζ|−| ˜ζ⟩[ζ|√
⟨ζ|ζ⟩⟨˜ζ|˜ζ⟩
∈ SU(2), g |ζ⟩ =|˜ζ], g |ζ] =−|˜ζ⟩. (13)
This properly implements the required parallel transport:
gXg −1 =g|ζ⟩⟨ζ|g−1 =|˜ζ][˜ζ| = ~Xs. (14)
Finally, it is straightforward to check that the components of this SU(2) group element weakly commute with each
other assuming the norm-matching-condition:
{g1,g 2}≃ 0, (15)
which provides us with the correct T∗SU(2) Poisson structure.
Note that it is possible to avoid the sign ﬂip of ~X in this formalism. Imposing gX = ~Xg would require switching
the sign of the brackets {~X,g} and{~X, ~X}. Modifying the latter would create an asymmetry between the X and ~X
sectors.
