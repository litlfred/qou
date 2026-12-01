---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-001-positive-schemes-and-positive-spaces
section_title: "Positive schemes and positive spaces"
section_number: null
pages: 2-5
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
A semiﬁeld is a set P equipped with the operations of addition and multiplicatio n, so that addition is
commutative and associative, multiplication makes P an abelian group, and they are compatible in a
usual way: (a +b)c =ac +bc fora,b,c ∈P . A standard example is given by the set R>0 of positive real
numbers. Here are more exotic examples. Let A be one of the sets Z, Q or R. The tropical semiﬁeld At
associated with A is the set A with the multiplication ⊗ and addition ⊕ given by
a ⊗b :=a +b, a ⊕b := max(a,b ).
One more example is given by the semiﬁeld R>0((ε)) of Laurent series in ε with real coeﬃcients and a
positive leading coeﬃcient, equipped with the usual additi on and multiplication. There is a homomor-
phism of semiﬁelds −deg : R>0((ε)) → Zt, given by f ↦− → −deg(f ). It explains the origin of the tropical
semiﬁeld Zt.
Recall the standard notation Gm for the multiplicative group. It is an aﬃne algebraic group. The
ring of regular functions on Gm is Z[X,X −1], and for any ﬁeld F one has Gm(F ) = F ∗. A product of
multiplicative groups is known as a split algebraic torus over Z, or simply a split algebraic torus.
Let H be a split algebraic torus. A rational function f on H is called positive if it belongs to the
semiﬁeld generated, in the ﬁeld of rational functions on H, by the characters of H. So it can be written
as f = f1/f2 where f1,f 2 are linear combinations of characters with positive integr al coeﬃcients. A
positive rational map between two split tori H1,H 2 is a rational map f :H1 →H2 such that f ∗ induces
a homomorphism of the semiﬁelds of positive rational functi ons. Equivalently, for any character χ ofH2
the composition χ ◦f is a positive rational function on H1. A composition of positive rational functions
is positive. Let Pos be the category whose objects are split a lgebraic tori and morphisms are positive
rational maps. A positive divisor in a torus H is a divisor given by an equation f = 0, where f is a
positive rational function on H.
Deﬁnition 1.1 A positive atlas on an irreducible scheme/stack X over Q is a family of birational
isomorphisms
ψα :Hα − →X, α ∈ CX, (1)
between split algebraic tori Hα and X, parametrised by a non empty set CX , such that:
i) each ψα is regular on the complement of a positive divisor in Hα;
ii) for any α,β ∈ CX the map ψα,β :=ψ−1
β ◦ψα :Hα − →Hβ is a positive rational map 1.
A positive atlas is called regular if each ψα is regular.
Birational isomorphisms (1) are called positive coordinat e systems on X. A positive scheme is a
scheme equipped with a positive atlas. We will need an equiva riant version of this deﬁnition.
Deﬁnition 1.2 Let Γ be a group of automorphisms of X. A positive atlas (1) on X is Γ -equivariant if
Γ acts on the set CX , and for every γ ∈ Γ there is an isomorphism of algebraic tori iγ :Hα
∼− →Hγ(α)
making the following diagram commutative:
Hα
ψα
− → X
↓iγ ↓γ
Hγ(α)
ψγ(α)
− → X
(2)
Quite often a collection of positive coordinate systems is t he only data we need when working with
a positive scheme. Axiomatizing this observation, we arriv e at the category of positive spaces deﬁned
below.
A groupoid is a category where all morphisms are isomorphism s. We assume that the set of mor-
phisms between any two objects is non-empty. The fundamental group of a groupoid is the automorphism
group of an object of the groupoid. It is well deﬁned up to an in ner automorphism.
1A positive atlas covers a non-empty Zariski open subset of X, but not necessarily the whole space X
Deﬁnition 1.3 Let GX be a groupoid. A positive space is a functor
ψX : GX − →Pos. (3)
The groupoid GX is called the coordinate groupoid of a positive space. Thus for every object α of GX
there is an algebraic torus Hα, called a coordinate torus of the positive space X , and for every morphism
f :α − →β in the groupoid there is a positive birational isomorphism ψf :Hα − →Hβ.
Let ψ1 and ψ2 be functors from coordinate groupoids G1 and G2 to the category Pos. A morphism
fromψ1 toψ2 is a pair consisting of a functor µ : G2 → G 1 and a natural transformation F :ψ2 →ψ1 ◦µ.
A morphism is called a monomial morphism if for every object α ∈ G 2 the map Fα :ψ2(α) →ψ1(µ(α))
is a homomorphism of algebraic tori.
Example 1 . A positive variety X provides a functor (3) as follows. The fundamental group of
the coordinate groupoid GX is trivial, so it is just a set. Precisely, the objects of GX form the set CX
of coordinate charts of the positive atlas on X. The morphisms are given by the subset of CX × CX
consisting of pairs of charts with nontrivial intersection , with the obvious source and target maps.
In particular, the morphisms form the set CX × CX if X is irreducible. The functor ψX is given by
ψX (α) := Hα and ψX (α →β) := ψα,β.
Example 2 . A Γ-equivariant positive scheme X provides a positive space X given by a functor (3).
The fundamental group of its coordinate groupoid is isomorp hic to Γ.
Given a split torus H and a semiﬁeld P we deﬁne the set of P -valued points of H as
H(P ) := X∗(H) ⊗ZP,
whereX∗(H) is the group of cocharacters of H, and the tensor product is with the abelian group deﬁned
by the semiﬁeld P . A positive birational isomorphism ψ :H →H ′ induces a map ψ∗ :H(P ) →H ′(P ).
Example 3. If At is a tropical semiﬁeld, then the map ψ∗ is given by a piece-wise linear map, the
tropicalization of the map ψ.
An inverse to a positive map may not be positive – the inverse o f the map x′ = x +y,y ′ = y is
x =x′ −y′,y =y′. If ψ−1 is also positive, the map ψ∗ is an isomorphism.
Given a positive space X there is a unique set X (P ) of P -points of X . It can be deﬁned as
X (P ) =
∐
α
Hα(P )/(identiﬁcations ψα,β∗).
For every objectα of the coordinate groupoid GX there are functorial (with respect to the maps X → X ′)
isomorphisms
X (P ) ∼=Hα(P ) ∼=P dimX.
Therefore the fundamental group of the coordinate groupoid acts on the set X (P ).
A positive space X gives rise to a prescheme X ∗. It is obtained by gluing the tori Hα, where α runs
through the objects of GX , according to the birational maps ψf corresponding to morphisms f :α →β.
It, however, may not be separable, and thus may not be a scheme . Each torus Hα embeds to X ∗ as a
Zariski open dense subset ψα(Hα).
The ring of regular functions on X ∗ is called the ring of universally Laurent polynomials for X and
denoted by L(X ). In simple terms, the ring L(X ) consists of all rational functions which are regular at
every coordinate torus Hα.
It is often useful to take the aﬃne closure of X ∗, understood as the spectrum Spec( L(X )).
The positive structure on X ∗ provides the semiﬁeld of all positive rational functions on X ∗. Inter-
secting it with the ring L(X ) we get the semiring ~L+(X ). As an example 1 −x +x2 = (1 +x3)/(1 +x)
shows, a rational function can be positive, while the coeﬃci ents of the corresponding Laurent polynomial
may be not. So we deﬁne a smaller semiring L+(X ) of positive universally Laurent polynomials for X as
follows: an element of L+(X ) is a rational function on X ∗ whose restriction to one (and hence any) of
the embedded coordinate tori ψα(Hα) is a linear combination of characters of this torus with pos itive
integral coeﬃcients.
