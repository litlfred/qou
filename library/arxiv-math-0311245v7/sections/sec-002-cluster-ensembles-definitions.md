---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-002-cluster-ensembles-definitions
section_title: "Cluster ensembles: definitions"
section_number: null
pages: 5-11
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
They are deﬁned by a combinatorial data — seed — similar 2 to the one used in the deﬁnition of cluster
algebras [FZI].
Seeds and seed tori. Recall that a lattice is a free abelian group.
Deﬁnition 1.4 A seed is a datum (Λ , (∗, ∗), {ei}, {di}), where
i) Λ is a lattice;
ii) (∗, ∗) is a skewsymmetric Q-valued bilinear form on Λ ;
iii) {ei} is a basis of the lattice Λ , and I0 is a subset of basis vectors, called frozen basis vectors;
iv) {di} are positive integers assigned to the basis vectors, such th at
εij := (ei,ej)dj ∈ Z unless i,j ∈I0 ×I0.
The numbers {di} are called the multipliers. We assume that their greatest common divisor is 1.
Seeds as quivers. A seed is a version of the notion of a quiver. Precisely, let us assume for simplicity
that the set of frozen basis vectors is empty. A quiver corres ponding to a seed is a graph whose set of
vertices {i} is identiﬁed with the set of basis vectors {ei}; two vertices i,j are connected by |(ei,ej )|
arrows going from i to j if (ei,ej) > 0, and from j to i otherwise; the i-th vertex is marked by di, see
Fig. 1. The (enhanced by multipliers) quivers we get have the following property: all arrows between
any two vertices are oriented the same way, and there are no ar rows from a vertex to itself. Clearly any
enhanced quiver like this corresponds to a unique seed.
3
Figure 1: Picturing seeds by quivers - we show di’s only if they diﬀer from 1.
Lattices and split algebraic tori . Recall that a lattice Λ gives rise to a split algebraic torus
XΛ := Hom(Λ , Gm).
The set of its points with values in a ﬁeld F is the group Hom(Λ ,F ∗).
2although diﬀerent in detail– we do not include the cluster co ordinates in the deﬁnition of a seed, and give a coordinate
free deﬁnition
An element v ∈ Λ provides a character Xv of XΛ . Its value on a homomorphism x ∈ X Λ is x(v).
The assignment Λ − → XΛ is a contravariant functor providing an equivalence of cate gories
the dual to the category of ﬁnite rank lattices ∼− →the category of split algebraic tori .
The inverse functor assigns to a split algebraic torus T its lattice of characters Hom( T, Gm).
There is the dual lattice
Λ ∗ := Hom(Λ , Z).
An element a ∈ Λ ∗ gives rise to a cocharacter
ϕa : Gm − →Hom(Λ , Gm).
On the level of F -points, ϕa(f ) is the homomorphism v ↦− →fa(v).
The seed X -torus is a split algebraic torus XΛ := Hom(Λ , Gm). It carries a Poisson structure provided
by the form ( ∗, ∗):
{Xv,Xw} = (v,w )XvXw.
The basis {ei} provides cluster X -coordinates {Xi}. They form a basis in the group of characters of XΛ .
The basis {ei} provides a dual basis {e∗
i } of the lattice Λ ∗. We need a quasidual basis {fi} given by
fi =d−1
i e∗
i. (4)
Let Λ ◦ ⊂ Λ ∗ ⊗ Q be the sublattice spanned by the vectors fi. The seed A-torus is a split algebraic torus
AΛ := Hom(Λ ◦, Gm).
The basis {fi} provides cluster A-coordinates {Ai}.
Let O(Y )∗ be the group of invertible regular functions on a variety Y . There is a map
d log ∧d log : O(Y )∗ ∧ O(Y )∗ − →Ω 2(Y ), f ∧g ↦− →d log(f ) ∧d log(g).
The skew-symmetric bilinear form ( ∗, ∗), viewed as an element of ⋀ 2 Λ ◦
i , provides an element
W ∈ O (AΛ )∗ ∧ O(AΛ )∗.
Applying the map d log ∧d log to W we get a closed 2-form Ω on the torus AΛ :
Ω := d log ∧d log(W ) ∈ Ω 2(AΛ ).
There is a non-symmetric bilinear form [ ∗, ∗] on the lattice Λ, deﬁned by setting
[ei,ej] := (ei,ej )dj. (5)
There is a natural map of lattices
p∗ : Λ − →Λ ◦, v ↦− →
∑
j
(v,ej )e∗
j =
∑
j
[v,ej ]fj.
It gives rise to a homomorphism of seed tori
p : AΛ − → XΛ. (6)
The following lemma is straightforward.
Lemma 1.5 The ﬁbers of the map p are the leaves of the null-foliation of the 2-form Ω . The subtorus
UΛ :=p(AΛ ) is a symplectic leaf of the Poisson structure on XΛ .
The symplectic structure on UΛ induced by the form Ω on AΛ coincides with the symplectic structure
given by the restriction of the Poisson structure on XΛ .
Summarising, a seed i gives rise to seed X - and A-tori. Although they depend only on the lattice Λ,
we denote them by Xi and Ai to emphasize the cluster coordinates on these tori provided by the seed i.
Seed mutations. Set [α]+ =α if α ≥ 0 and [α]+ = 0 otherwise. So [ α]+ = max(0,α ).
Given a seed i and a non-frozen basis vector ek, we deﬁne a new seed i′, called the seed obtained
from i by mutation in the direction of a non-frozen basis vector ek. The seed i′ is obtained by changing
the basis {ei} – the rest of the datum stays the same. The new basis {e′
i} is
e′
i :=
{ ei + [εik]+ek if i ⁄=k
−ek if i =k. (7)
We denote by µek(i), or simply by µk(i), the seed i mutated in the direction of a basis vector ek. By
deﬁnition, the frozen/non-frozen basis vectors of the muta ted seed are the images of the frozen/non-
frozen basis vectors of the original seed.
The basis {fi} in Λ ◦ mutates as follows:
f ′
i :=
{ −fk + ∑
j∈I[−εkj ]+fj if i =k
fi if i ⁄=k. (8)
Therefore, although the deﬁnition of the lattice Λ ◦ involves a choice of a seed, the lattice does not
depend on it.
Remark. The basis µ2
k({ei}) does not necessarily coincide with {ei}. For example, let Λ be a rank
two lattice with a basis {e1,e 2}, and (e1,e 2) = 1. Then
{e1,e 2}
µ2
− → {e1 +e2, −e2}
µ2
− → {e1 +e2,e 2}.
However, although the seeds µ2
k(i) and i are diﬀerent, they are canonically isomorphic.
Coordinate description.
Deﬁnition 1.6 A seed i is a quadruple (I,I 0,ε,d ), where
i) I is a ﬁnite set, and I0 is a subset of I;
ii) ε =εij is a Q-valued function on I ×I, such that εij ∈ Z, unless (i,j ) ∈I0 ×I0;
iii) d = {di}, where i ∈I, is a set of positive rational numbers, such that the functio n
ˆεij =εijd−1
j is skew-symmetric: ˆεij = −ˆεji.
Deﬁnitions 1.4 and 1.6 are equivalent. Indeed, given a seed f rom Deﬁnition 1.6, we set
Λ := Z[I], e i := {i}, i ∈I, (ei,ej ) := εij d−1
j .
The non-symmetric bilinear form is the function ε:
[ei,ej] = εij.
The function ε is called the exchange function . The numbers {di} are the multipliers. The subset I0 ⊂I
is the frozen subset of I, and its elements are the frozen elements of I. Elements of the set I are often
called vertices.
The Poisson structure on the torus Xi looks in coordinates as follows:
{Xi,Xj} = ˆεijXiXj, ˆεij :=εijd−1
j . (9)
The 2-form Ω on the torus Ai is
Ω =
∑
i,j∈I
~εijd logAi ∧d logAj, ~εij :=diεij. (10)
The homomorphism p – see (6) – is given by
p : Ai − → Xi, p ∗Xi =
∏
j∈I
Aεij
j . (11)
Given a seed i = (I,I 0,ε,d ), every non-frozen element k ∈I −I0 provides a mutated in the direction
k seed µk(i) = i′ = (I ′,I ′
0,ε ′,d ′): one has I ′ :=I,I ′
0 :=I0,d ′ :=d and
ε′
ij :=



−εij if k ∈ {i,j }
εij if εikεkj ≤ 0, k ⁄∈ {i,j }
εij + |εik| ·εkj if εikεkj > 0, k ⁄∈ {i,j }.
(12)
This procedure is involutive: the mutation of ε′
ij at the vertex k is the original function εij.
This deﬁnition of mutations is equivalent to the coordinate free deﬁnition thanks to the following
Lemma.
Lemma 1.7 One has ε′
ij = (e′
i,e ′
j)dj , where ε′
ij is given by formula (12).
Proof. Clearly ( e′
i,e ′
k) = (ei + [εki]+ek, −ek) = −ˆεik = ˆε′
ik. Assume that k ⁄∈ {i,j }. Then
(e′
i,e ′
j) = (ei + [εik]+ek,ej + [εjk ]+ek) = ˆεij + [εik]+ˆεkj + ˆεik[εjk ]+
= ˆεij + [εik]+ˆεkj +εik[−ˆεkj ]+ = ˆε′
ij.
The lemma is proved.
Cluster transformations. This is the heart of the story. A seed mutation µk induces positive rational
maps between the corresponding seed X - and A-tori, denoted by the same symbol µk. Namely, denote
the cluster coordinates related to the seed µk(i) by X ′
i and A′
i. Then we deﬁne
µ∗
kX ′
i :=
{
X −1
k if i =k
Xi(1 +X −sgn(εik)
k )−εik if i ⁄=k, (13)
Ak ·µ∗
kA′
k :=
∏
j|εkj>0
Aεkj
j +
∏
j|εkj<0
A−εkj
j ; µ∗
kA′
i =Ai, i ⁄=k. (14)
Here if just one of the sets {j|εkj > 0} and {j|εkj < 0} is empty, the corresponding monomial is 1. If
εkj = 0 for every j, the right hand side of the formula is 2, and µ∗
kX ′
k =X −2
k , µ∗
kX ′
i =Xi for i ⁄=k.
Seed isomorphisms σ obviously induce isomorphisms between the corresponding s eed tori, which are
denoted by the same symbols σ:
σ∗X ′
σ(i) =Xi, σ ∗A′
σ(i) =Ai. (15)
A seed cluster transformation is a composition of seed isomorphisms and mutations. It give s rise to
a cluster transformation of the corresponding seed X - or A-tori. The latter is a rational map obtained
by the composition of isomorphisms and mutations correspon ding to the seed isomorphisms and mu-
tations forming the seed cluster transformation. Given a se miﬁeld P , cluster transformations induce
isomorphisms between the sets of P -points of the corresponding cluster tori.
Two seeds are called equivalent if they are related by a cluster transformation. The equival ence class
of a seed i is denoted by |i|.
Mutation formulas (12) and (14) were invented by Fomin and Ze levinsky [FZI]. Clearly the functions
obtained by cluster A- (resp. X -) transformations from the coordinate functions on the ini tial seed A-
torus (resp. seed X -torus) are positive rational functions on this torus. The r ational functions Ai
obtained this way generate the cluster algebra.
Cluster modular groupoids. A seed cluster transformation i → i is called trivial, if the correspond-
ing maps of the seed A-tori as well as of the seed X -tori are the identity maps. 3
We deﬁne the cluster modular groupoid G|i| as a groupoid whose objects are seeds equivalent to a
given seed i, and morphisms are cluster transformations modulo the triv ial ones. The fundamental
group Γ i of this groupoid (based at i) is called the cluster modular group .
The A- and X - positive spaces. We have deﬁned three categories. The ﬁrst is the groupoid G|i|.
The other two have seed A-/X -tori as objects and cluster transformations of them as morp hisms. There
are canonical functors from the ﬁrst category to the second a nd third. They provide a pair of positive
spaces of the same dimension, denoted by A|i| and X|i|, which share a common coordinate groupoid G|i|.
We skip the subscript |i| whenever possible, writing X for X|i| etc.
Examples of trivial cluster transformations. Given a seed i, denote by σij(i) a new seed induced
by the map of sets I →I interchangingi and j.
Proposition 1.8 Leth = 2, 3, 4, 6 when p = 0, 1, 2, 3 respectively. Then if εij = −pεji = −p,
(σij ◦µi)h+2 = a trivial cluster transformation . (16)
Relations (16) are aﬃliated with the rank two Dynkin diagram s, i.e. A1 ×A1,A 2,B 2,G 2. The number
h = 2, 3, 4, 6 is the Coxeter number of the diagram. One can present these r elations in the form
µi ◦µj ◦µi ◦µj ◦... ∼=σh+2
ij ,
where the number of mutations on the left equals h + 2. Notice that the right hand side is the identity
in all but A2 cases. We prove Proposition 1.8 in Section 2.5.
Special cluster modular groupoid and modular groups. Special trivial seed cluster transforma-
tions are compositions of the one given by (16) and isomorphisms. W e do not know any other general
procedure to generate trivial cluster transformations.
Deﬁnition 1.9 Special cluster modular groupoid ˆG is a connected groupoid whose objects are seeds,
and morphisms are cluster transformations modulo the speci al trivial ones.
The fundamental group ˆΓ of the groupoid ˆG is called the special cluster modular group .
So there is a canonical functor ˆG → G inducing a surjective map ˆΓ → Γ.
The groupoid ˆG has a natural geometric interpretation, which justiﬁes Deﬁ nition 1.9. Namely,
thanks to Theorem 2.23 the group Γ acts, with ﬁnite stabilize rs, on a certain manifold with a polyhedral
decomposition. So it acts on the dual polyhedral complex ˆM , called the modular complex. The groupoid
ˆG is identiﬁed with the fundamental groupoid of this polyhedr al complex, see Theorem 2.30.
The cluster ensemble. We show (Proposition 2.2) that cluster transformations com mute with the
map p – see (11). So the map p gives rise to a monomial morphism of positive spaces
p : A − → X. (17)
3We conjecture that one of them implies the identity of the oth er.
Deﬁnition 1.10 The cluster ensemble related to seed i is the pair of positive spaces A|i| and X|i|, with
common coordinate groupoid G|i|, related by a (monomial) morphism of positive spaces (17).
The algebra of regular functions on the A-space is the same thing as the algebra of universal Laurent
polynomials L(A). The Laurent phenomenon theorem [FZ3] implies that the clu ster algebra of [FZI] is
a subalgebra of L(A). The algebra L(A) is bigger then the cluster algebra in most cases. It coincid es
with the upper cluster algebra introduced in [BFZ].
Alternatively, one can describe the above families of birat ional isomorphisms of seed tori by intro-
ducing cluster X - and A-schemes. By the very deﬁnition, a cluster X -scheme is the scheme X ∗ related
to the positive space X , and similarly the cluster A-scheme. Below we skip the superscript ∗ in the
notation for cluster schemes.
Cluster transformations respect both the Poisson structur es and the forms Ω. Thus X is a Poisson
space, and there is a 2-form on the space A. (Precisely, X is understood as a functor from the coordinate
groupoid to the appropriate category of Poisson tori.) In pa rticular the manifold X (R>0) has a Γ-
invariant Poisson structure. We show in Sections 3 and 6 that the Poisson structure on the space X and
the 2-form on the space A are shadows of more sophisticated structures, namely a non- commutative
q-deformation of the X -space, and motivic avatars of the form Ω.
The chiral and Langlands duality for seeds. We deﬁne the Langlands dual seed by
i∨ := (I,I 0,ε ∨
ij,d ∨
i ), ε ∨
ij := −εji, d ∨
i :=d−1
i D, D := l.c.m.{di}4.
This procedure is evidently involutive. Here is an alternat ive description.
(i) We deﬁne the transposed seed it := (I,I 0,εt
ij,dt
i), where εt
ij :=εji and dt
i :=d−1
i D.
(ii) We deﬁne the chiral dual seed io := (I,I 0,εo
ij,do
i ), where εo
ij := −εij, and do
i :=di.
Deﬁnitions (i)-(ii) are consistent with mutations. Combin ing them, we get the Langlands duality on
seeds. On the language of lattices. the Langlands duality am ounts to replacing the bilinear form [ a,b ]
to the one −[b,a ], and changing the multipliers.
Here is a natural realization of the Langlands dual seed. Let Λ ∨ be the lattice dual to the lattice
Λ ◦. So, given a seed i =
(
Λ , [∗, ∗]Λ , {ei},di
)
, there is an isomorphicm of lattices
δi : Λ − →Λ ∨, e i ↦− →e∨
i :=diei. (18)
Let us introduce a bilinear form on Λ ∨ by setting
[e∨
i,e ∨
j ]Λ ∨ := −[ej,ei]Λ.
Lemma 1.11 The map δi provides an isomorphism of the Langlands dual seed i∨ with the seed
(
Λ ∨, [∗, ∗]Λ ∨, {e∨
i },d ∨
i
)
.
This isomorphism is compatible with mutations, i.e. the fol lowing diagram is commutative:
{ei}
δi
− → { e∨
i }
µk ↓ ↓ µ∨
k
{e′
i}
δi′
− → { (e′
i)∨}
Proof. The case i = k is obvious. If i ⁄= k, we have µk(diei) = (diei) +di[εik]+d−1
k (dkek). So the
Lemma follows from the formula
diεikd−1
k = −εki. (19)
4Here D is the least common multiple of the set of positive integers di.
