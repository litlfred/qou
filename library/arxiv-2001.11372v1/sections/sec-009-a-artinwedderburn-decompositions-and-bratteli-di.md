---
doc_id: arxiv-2001.11372v1
doc_title: "Fused braids and centralisers of tensor representations of Uq(glN )"
section_id: sec-009-a-artinwedderburn-decompositions-and-bratteli-di
section_title: "A Artin–Wedderburn decompositions and Bratteli diagrams"
section_number: null
pages: 45-49
source_pdf: 2001.11372v1.pdf
source_sha256: f2b775d5b8e853a1
toc_source: outline
doc_brief: "Fused braids and centralisers of tensor representations of Uq(glN ) — We present in this paper the algebra of fused permutations and its d eformation the fused Hecke algebra."
---
A.1 Semisimple algebras and algebras of the form P AP
Artin–W edderburn decomposition of a semisimple algebra. Let A be a ﬁnite-dimensional semisim-
ple algebra over C. Let S be an indexing set for a complete set of pairwise non-isomorp hic irreducible
representations of A. Then Artin–Wedderburn theorem asserts that we have the fol lowing isomorphism of
algebras:
A∼=
⨁
λ∈S
End(Vλ) , (45)
where Vλ is a realisation of the irreducible representation corresp onding to λ. The isomorphism is given
naturally by sending a∈ A to the endomorphism in End( Vλ) corresponding to the action of a on Vλ.
45
Algebras of the form P AP and their representations. Let A be a C-algebra with an idempotent P .
Then the subset P AP ={P xP| x∈ A} is an algebra with unit P . We recall very basic and classical facts
on the algebra P AP which can be found for example in [6, §6.2].
Let ρ : A↦→End(V ) be a representation of A and W := ρ(P )(V ) the image of the operator ρ(P ). The
subspace W is naturally a representation of the algebra P AP. Indeed W is obviously invariant under the
action of any element the form ρ(P xP), and thus the action of P AP on W is given simply by restriction:
P AP → End
(
W
)
P xP ↦→ ρ(P xP)|W
. (46)
From now on, we will always remove the map ρ from the notation, and keep the same notation for an element
of an algebra and its action in a given representation.
Irreducible representations and semisimplicity . Let {Vλ}λ∈S be a complete set of pairwise non-
isomorphic irreducible representations of A. Then the set
{P (Vλ)| λ∈ S and P (Vλ)⁄= 0}
is a complete set of pairwise non-isomorphic irreducible re presentations of the algebra P AP.
Moreover, if the algebra A is a ﬁnite-dimensional semisimple algebra then the algebra P AP is also a
ﬁnite-dimensional semisimple algebra and its Artin–Wedde rburn decomposition is
P AP∼=
⨁
λ∈S
P (Vλ )⁄=0
End
(
P (Vλ)
)
.
A.2 Minimal central idempotents and ideals
Let A be a ﬁnite-dimensional semisimple algebra over C and S an indexing set for a complete set of pairwise
non-isomorphic irreducible representations of A.
Minimal central idempotents. Let λ ∈ S. We deﬁne Eλ as the element of A corresponding under
the Artin–Wedderburn decomposition of A to Id Vλ in the component corresponding to λ and 0 in all other
components. The set {Eλ}λ∈S is a complete set of minimal central orthogonal idempotents of A, meaning
that they are central, they sum to 1, they satisfy EλEλ′ = δλ,λ′Eλ and they cannot be written as the sum of
two non-zero central idempotents.
In any representation W of A, the action of Eλ projects onto the isotopic component of W corresponding
to λ. More precisely, if the decomposition of W into irreducible is
W∼=
⨁
λ′∈S
V ⊕mλ ′
λ′ ,
then the action of Eλ is the projection onto V ⊕mλ
λ corresponding to this decomposition, that is:
Eλ|
V ⊕mλ
λ
= Id V
⊕mλ
λ
and Eλ
( ⨁
λ′∈S\{λ}
V ⊕mλ ′
λ′
)
= 0 .
46
Ideals and quotients. From the decomposition (45), one sees immediately that idea ls (and equivalently
quotients) of A are in correspondence with subsets S′⊂ S as follows:
IS′ :=
⨁
λ∈S′
End(Vλ) and A/IS′∼=
⨁
λ∈S\S′
End(Vλ) .
One set of generators of the ideal IS′ consists of the elements Eλ with λ∈ S′.
Since we use it in Section 9, we recall that the ideal generate d by an element x∈ A is IS′ where S′ is the
subset of irreducible representations such that x acts as a non-zero element.
A.3 Bratteli diagram of a chain of algebras
Let{An}n≥0 be a family of algebras and assume that, for any n≥ 0, there is a given injective map from An
to An+1. We call these maps “inclusion maps” and we say that {An}n≥0, sometimes denoted as follows
A0⊂ A1⊂ A2⊂ . . . . . .⊂ An⊂ An+1⊂ . . . ,
forms a chain of algebras. The inclusion maps allow to consid er elements of An as elements of An+1, and more
generally of An+k for k≥ 1, and in turn to consider An as a subalgebra of An+1, and more generally of An+k
for k≥ 1.
From the inclusion of An into An+1, any representation V of An+1 can be seen as a representation of An
by restriction; we denote this representation of An by Res An(V ).
Bratteli diagram of a chain of semisimple algebras. Let{An}n≥0 be a chain of algebras and we assume
here that the algebras An are ﬁnite-dimensional semisimple algebras, since this wil l always be our setting in
this paper.
For an irreducible representation Vi of An+1, the restriction to An decomposes by semisimplicity into a
direct sum of irreducible representations, namely,
ResAn(Vi)∼=
⨁
mjWj ,
where Wj are non-isomorphic irreducible representations of An and the numbers mj are called the multiplici-
ties. The knowledge of such decomposition for any irreducib le representation of An+1 for any n≥ 0 are called
the branching rules of the chain of algebras. Then the Bratte li diagram of the chain of algebras {An}n≥0 is
the following graph:
• The set of vertices is partitioned into subsets indexed by n≥ 0. We call n the level. The vertices of
level n are indexed by the (isomorphism classes of) irreducible rep resentations of the algebras An.
• The edges express the branching rules of the chain of algebra s and they only connect vertices of adjacent
levels. Let V be an irreducible representation of An and V ′ an irreducible representation of An+1.
Then there are m edges connecting the vertices indexed by V and V ′ if and only if V appears in the
decomposition of Res An(V ′) with multiplicity m.
Graphically, we place all the vertices of a given level on an h orizontal line, and we put the vertices of level
n + 1 below the vertices of level n. We often think of the edges as going down from vertices of lev el n to
vertices of level n + 1.
Let v, v′ be two vertices of the Bratteli diagram. A path from v to v′ is a sequence of vertices of the
form v, v1, . . . , vk−1, v′, for some k≥ 1, such that at each step of the sequence, the level increases by 1. In
47
other words, a path from v to v′, if it exists, is obtained by starting from v and following edges only in the
downward direction to reach v′.
The partial order ≤ on the set of vertices of a Bratteli diagram is deﬁned by setti ng that v≤ v′ if and
only if v = v′ or there is a path from v to v′.
Dimensions. We often add the following numerical information to the Brat teli diagram of the chain
{An}n≥0: next to each vertex, we indicate the dimension of the corres ponding irreducible representation.
Obviously, for n≥ 1 and any vertex V of level n, this dimension can be obtained from the preceding level.
Indeed it is the sum of the dimensions of the irreducible repr esentations of level n− 1 connected to V (counted
with multiplicity indicated by the number of edges).
Moreover, from the Artin–Wedderburn decomposition of the a lgebras An, we have that the dimension of
the algebra An is the sum of the squares of the dimensions appearing at level n.
Example A.1. A standard example of a Bratteli diagram is the Young diagram , corresponding to the poset
of partitions partially ordered by inclusion. It is the Bratt eli diagram associated to the chain {CSn}n≥0 of the
complex group algebras of the symmetric groups. The ﬁrst leve ls are given in Appendix B.1.
A.4 Quotients of Bratteli diagrams and chains of ideals
We keep our setting of a chain {An}n≥0 of ﬁnite-dimensional semisimple algebras. Let D be the Bratteli
diagram of the chain {An}n≥0 and let S be a subset of vertices of D.
Quotients of Bratteli diagrams. We denote by ⟨S⟩ the set of vertices v′ such that there exists v∈ S
with v≤ v′ (i.e. all vertices in S and all vertices connected by a path to them).
Deﬁnition A.2. We deﬁne DS to be the diagram obtained from D by removing all vertices v′∈⟨ S⟩ and
keeping only the edges of D which connect the remaining vertices.
We call the resulting diagram DS the quotient of D generated by S.
Obviously, the quotientDS depends only on the set of vertices ⟨S⟩ generated by S. Hence, several choices
of S can lead to the same quotient. There is a unique minimal choic e Smin, which is the set of minimal
elements (for the partial order ≤) in⟨S⟩. We call Smin the minimal generating set for the quotient DS.
Example A.3. A standard example of a quotient of a Bratteli diagram is the f ollowing. Take the Bratteli
diagram of the chain {CSn}n≥0 (see Subsection B.1 below) and make the quotient generated b y the vertex
labelled by the partition . It is easy to see that the remaining vertices are the partitio ns with no more than
two lines. The quotient is equal to the Bratteli diagram of the chain of Temperley–Lieb algebras.
Representation-theoretic meaning and chains of ideals. We will explain the name Bratteli diagram
forDS, and its representation-theoretic meaning.
For every n≥ 0, let Sn be the set of vertices of level n inside⟨S⟩ (that is, the vertices of level n which
have been removed from D). To Sn corresponds an ideal In of An. We have that {In}n≥0 forms a chain of
ideals in{An}n≥0:
I0⊂ I1⊂ I2⊂ . . . . . .⊂ In⊂ In+1⊂ . . . , (47)
48
which means that In, seen as a subset of An+1 using the inclusion map, is contained in In+1 for any n≥ 0.
This chain property follows from the fact that, by deﬁnition of⟨S⟩, every edge starting from Sn ends in Sn+1
(see Remark A.4 below).
Now the quotient DS has the following meaning:
• The vertices of level n are in bijection with the irreducible representations of An/In.
• The edges give the branching rules for the following restric tion procedure: a representation V ′ of
An+1/In+1 can be seen as a representation of An+1 where In+1 acts as 0. Thus, from the inclusion An⊂ An+1,
we can form the representation Res An(V ′) of An. Now by the inclusion In⊂ In+1, we have that In obviously
acts as 0, and therefore Res An(V ′) can be seen as a representation of An/In.
Remark A.4. • The family of quotients {An/In}n≥0 does not necessarily form a chain of algebras, even if
the ideals In form a chain of ideals. In fact, one can check that the quotient s An/In form a chain of algebras
for the natural inclusion maps x + In↦→x + In+1 if and only if we have, for any n≥ 0, In = In+1∩ An as
subsets of An+1. This is stronger than the chain property for the ideals In.
• The property In = In+1∩ An ensuring that the quotients form a chain of algebras can be se en easily in
the Bratteli diagram. We have that In = In+1∩ An if and only if:
v∈ Sn ⇐⇒ ∀ v′ of level n + 1, v≤ v′ implies v′∈ Sn+1.
We note that the weaker property In⊂ In+1 is equivalent to the single implication ⇒.
Algebraic description of the quotients An/In. To make explicit the situation we need in this paper,
assume that the set Smin contains vertices of a single level, say N + 1 (the general case can be obtained by
partitioning the set Smin according to the level, and applying this procedure to each p art).
Denote by X a generator of the ideal IN +1 of AN +1 (for example the sum of the central idempotents
corresponding to Smin). Then we have that for any n≥ N + 1, the ideal In of An is generated by the
element X ↑n which is the element X seen as an element of An by the inclusion (indeed, this element X ↑n
is non-zero precisely in the correct set of irreducible repr esentations of An, by deﬁnition of Smin and of a
Bratteli diagram).
As a conclusion, we note that for all n≥ N + 1, the algebra An/In is the quotient of An over the relation
X ↑n = 0. We refer to Example 4.8 for the well-known example of Temp erley–Lieb algebras.
