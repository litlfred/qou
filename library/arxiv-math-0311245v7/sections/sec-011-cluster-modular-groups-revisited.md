---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-011-cluster-modular-groups-revisited
section_title: "Cluster modular groups revisited"
section_number: null
pages: 21-23
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
The simplicial complex S [FZI]. Let i be a seed, n := |I|, m := |I −I0|. Let S be an ( n − 1)-
dimensional simplex, equipped with a bijection (decoratio n)
{codimension one faces of S} ∼− →I. (37)
We call it a I-decorated, or simply decorated simplex.
Take a decorated simplex, and glue to it m other decorated simplices as follows. To each codimension
one face of the initial simplex decorated by an element k ∈ I −I0 we glue a new decorated simplex
along its codimension one face decorated by the same k. Then to each of the remaining codimension
one faces decorated by the elements of I −I0 we glue new decorated simplices, and so on, repeating this
construction inﬁnitely many times. We get a simplicial comp lex S. Let S be the set of all its simplices.
We connect two elements of S by an edge if the corresponding simplices share a common codi mension
one face. We get an m-valent tree with the set of vertices S. Its edges are decorated by the elements of
the set I −I0. We denote it by Tr.
Lemma 2.13 There are canonical bijections:
{Seeds equivalent to a seed i} ↔ { The set S of simplices of the simplicial complex S},
{compositions of seed mutations } ↔ { Paths on the tree Tr}.
Proof. The seed i is assigned to the original simplex S. Given any other simplex S′ of the simplicial
complex S, there is a unique path on the tree Tr connecting S with S′. It gives rise to a sequence
of mutations parametrised by the edges of the path, so that th e edge decorated by k gives rise to the
mutation in the direction k. Mutating the seed i by this sequence of mutations, we get the seed assigned
to the simplex S′. The lemma follows.
Remark. Cluster A-coordinates are assigned to vertices of the simplicial com plex S. Cluster X -
coordinates are assigned to cooriented faces of S. Changing coorientation amounts to inversion of the
corresponding cluster X -coordinate. Mutations are parametrized by codimension on e faces of S.
Another look at the cluster modular groups. Let F(S) be the set of all pairs ( S,F ) where S is
a simplex of S, and F is a codimension one face of S. Pairs of faces belonging to the same simplex are
parametrized by the ﬁbered product
F(S) ×S F(S) (38)
The collection of exchange functions εij can be viewed as a single function E on the set (38).
Let Aut(S) be the automorphism group of the simplicial complex S. It contains the subgroup Aut 0(S)
respecting the decorations (37). The group Aut( S) is a semidirect product:
0 − →Aut0(S) − →Aut(S) − →Per − →0.
Here Per is the group of automorphisms of the pair ( I,I 0). Given i ∈ S, the group Per is realized as a
subgroup Aut( S) permuting the faces of Si.
The group Aut( S) acts on the set (38), and hence on the set of exchange functio ns E.
Deﬁnition 2.14 Let E be the exchange function corresponding to a seed i.
The group D is the subgroup of Aut(S) preserving E:
D := {γ ∈ Aut(S) | γ∗(E) = E}; (39)
The group ∆ is the subgroup of D preserving the cluster A- and X -coordinates:
∆ := {γ ∈D | γ∗Aj =Aj, γ ∗Xj =Xj}; (40)
The cluster complex C is the quotient of S by the action of the group ∆ :
C := S/∆ .
Clearly ∆ is a normal subgroup of D.
Lemma 2.15 The quotient group Γ := D/∆ is the cluster modular group.
Proof. For any two simplices Si andSi′ of SI,I 0 there exists a unique element of the group Aut 0(SI,I 0)
transforming Si to Si′. So given an element d ∈D, there is a cluster transformation cd : i → i′. Then
by (39) there is a seed isomorphism σd : i′ → i. Thanks to (40) the cluster transformation σd ◦ cd : i → i
is trivial.
V ariants. In Deﬁnition 2.14 and Lemma 2.15 we looked how the A- and X -coordinates behave under
cluster transformations. There are similar deﬁnitions usi ng either A-coordinates, or X -coordinates. This
way we get the groups ∆ ?, Γ ?, and the simplicial complexes C?, where ? stands, respectively, for A and
X . The cluster complex CA was deﬁned in [FZII]. Corollary 2.5 immediately implies
Lemma 2.16 Assume that detεij ⁄= 0. Then ∆ A = ∆ ⊂ ∆ X , CA =C, and Γ A = Γ .
