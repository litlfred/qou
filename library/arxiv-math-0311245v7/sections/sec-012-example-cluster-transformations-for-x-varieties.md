---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-012-example-cluster-transformations-for-x-varieties
section_title: "Example: Cluster transformations for X-varieties of types A1A1, A2, B2, G2."
section_number: null
pages: 23-25
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
The results of Section 2.5 play a crucial role in Section 5.2. We start by an elaboration of the cluster
transformations for cluster X -variety of type B2. Its main goal is to tell the reader how we picture
mutations, quivers etc. The obtained formulas, however, do not seem very illuminating.
We show that the situation changes dramatically when we go to the tropicalised cluster transforma-
tions. Notice that they contain just the same information as the original cluster transformations. The
advantage of the tropicalised formulas stems from the fact t hat they are piecewise linear transformations,
and thus can be perceived geometrically. We demonstrate thi s idea by working out tropicalisations of
cluster transformations for every ﬁnite type cluster X -variety of rank two, uncovering an interesting
geometry standing behind.
Quivers and cluster transformations in the B2 case. We picture a seed by a quiver with two
vertices. The cluster X -coordinates assigned to a seed are the functions written ne ar the corresponding
vertices. Every two neighboring seeds are related by a horiz ontal arrow, associated with one of the
vertices of the left quiver. It shows a mutation in the direct ion of that vertex. The exchange function ε
is determined as follows. Denote by b and t the bottom and top vertices. Then for the very left quiver
εbt = −2,εtb = 1. For the next one, εbt = 2, εtb = −1, and so on. This sequence of mutations has period
6. Similar calculations can be done for the seeds of types A1 ×A1,A 2,G 2.
x → x−1 x−1(1 +y +xy)2 → x(1 +y +xy)−2
2 2 2 2
→ y y (1 +x) → y−1(1 +x)−1 x−1y−1(1 + 2y +y2 +xy2) →
x−1(1 +y−1)2 → x(1 +y−1)−2 x →
2 2 2
→ xy(1 + 2y +y2 +xy2)−1 y−1 → y
Geometry of the tropicalised cluster transformations in th e ﬁnite type rank two case. Take
a ﬁnite type rank two seed i, with I = {1, 2}.
Case A2. In this case all seeds are isomorphic. Consider a cluster tra nsformation
µ :=σ1,2 ◦µ1 : i − →σ1,2(i) ∼ i.
Let P be the tropicalisation of the cluster X -torus corresponding to the seed i. It is a plane with
coordinates (x,y ). The cluster transformation µ induces a map
µt :P − →P, x ↦− →y + max(0,x ), y ↦− → −x;
The plane P is decomposed into 5 sectors as shown on Fig 4. Three of them ar e coordinate quadrants.
The other two are obtained by subdividing the remaining quad rant into two sectors. We order the
sectors clockwise cyclically, starting from the positive q uadrant {(x,y )|x,y ≥ 0}.
Lemma 2.17 The map µt moves the i-th sector to the (i + 1)-st. Its restriction to any sector is linear.
The sectors are the largest domains in P on which any power of the map µt is linear.
Proof. The vectors (0 , 1), (1, 0), (1, −1), (0, −1), (−1, 0) are the primitive integral vectors generating
the boundary arrows of the domains. The map µt moves them cyclically clockwise. The Lemma follows
easily from this.
A2:
0
1
23
4 B2:
13
5
1
3
5 0
2
4
0
G2:
1
3
5
7
1
35
7 0
24
6
0
2
4
6
Figure 4: Orbits of mutations.
Corollary 2.18 One has µ5 = Id. The element µ generates the modular group of the cluster X -variety
of type A2, and identiﬁes it with Z/5Z.
Cases A1 ×A1. This is the simplest case. We have
µt :P − →P, x ↦− →y, y ↦− → −x;
There are four sectors in this case, given by the coordinate q uadrangles.
Lemma 2.19 The map µt moves the i-th sector to the (i + 1)-st. Its restriction to any sector is linear.
The sectors are the largest domains in P on which any power of the map µt is linear.
One has µ4 = Id . The element µ generates the modular group of the cluster X -variety of type
A1 ×A1, and identiﬁes it with Z/4Z.
Cases B2 and G2. In these cases there are two non-isomorphic seeds, denoted i− and i+. Consider
cluster transformations
µ− :=σ1,2 ◦µ1 : i− − →σ1,2(i+), µ + :=σ1,2 ◦µ1 : i+ − →σ1,2(i−).
There are two tropical planes P− andP+ with coordinates (x,y ), which are tropicalisations of the cluster
X -tori corresponding to the seeds i− and i+. The cluster transformations µ± induce the maps
µt
− :P− − →P+, x ↦− →y + max(0,x ), y ↦− → −x;
µt
+ :P+ − →P−, x ↦− →y +c max(0,x ), y ↦− → −x.
Here c = 2, 3 for the Dynkin diagrams B2,G 2 respectively. The maps µt
± have the following geometric
description. Each of the planes P± is decomposed into a union of h + 2 sectors. These sectors include
all coordinate quadrants but the bottom right one. The remai ning sectors subdivide that quadrant as
shown on Fig 4. The boundaries of these sectors are arrows who se directing vectors are:
B2 : P− : (1, −1), (1, −2); P+ : (2, −1), (1, −1).
24
G2 : P− : (1, −1), (2, −3)(1, −2), (1, −3); P+ : (3, −1), (2, −1), (3, −2), (1, −1).
The remaining four directing vectors are (0 , 1), (1, 0), (0, −1), (−1, 0) in both cases. Let us order the
sectors clockwise cyclically, starting from the positive c oordinate quadrant.
Lemma 2.20 The map µt
− moves the i-th sector on P− to the (i + 1)-st sector on P+. The map µt
+
moves the i-th sector on P+ to the (i + 1)-st sector on P−. They are linear maps on the sectors. The
sectors are the largest domains in P± on which any composition of the map µt
± is linear.
Proof. In the B2 case we get two sequences of vectors, shown by black and grey o n Fig 4:
(0, 1)
µ−
− →(1, 0)
µ+
− →(1, −1)
µ−
− →(1, −1)
µ+
− →(0, −1)
µ−
− →(−1, 0)
µ+
− →(0, 1). (41)
(1, 0)
µ−
− →(2, −1)
µ+
− →(1, −2)
µ−
− →(0, −1)
µ+
− →(−1, 0)
µ−
− →(0, 1)
µ+
− →(1, 0). (42)
In the G2 case we also get two sequences of vectors, shown by black and g rey on Fig 4:
(0, 1)
µ−
− →(1, 0)
µ+
− →(1, −1)
µ−
− →(2, −1)
µ+
− →(1, −2)
µ−
− →(1, −1)
µ+
− →(0, −1)
µ−
− →(−1, 0)
µ+
− →(0, 1).
(1, 0)
µ−
− →(3, −1)
µ+
− →(2, −3)
µ−
− →(3, −2)
µ+
− →(1, −3)
µ−
− →(0, −1)
µ+
− →(−1, 0)
µ−
− →(0, 1)
µ+
− →(1, 0).
One checks that the cluster transformations µ± are linear on each of the sectors
Corollary 2.21 One has (µ+µ−)3 = Id in the case B2, and (µ+µ−)4 = Id in the case G2.
The modular group of the cluster X -variety of type B2 is Z/3Z. Its generator is µ+µ−.
The modular group of the cluster X -variety of type G2 is Z/4Z. Its generator is µ+µ−.
Proof of Proposition 1.8. It is easy to check that the A-coordinates in the rank two cases have
the same period. This settles the Proposition for the rank tw o case. The claim in general for the A-
coordinates as well as the exchange functions εij was proved in [FZI]. The claim for the X -coordinates
can be reduced to it via the following trick. One can ﬁnd a set I ′ containingI and a skew-symmetrisable
exchange function ε′
ij onI ′ ×I ′ extendingεij onI ×I such that detε′
ij ⁄= 0. Then the claim follows from
Corollary 2.5, since the composition of the A-mutations assigned to the standard ( h + 2)-gon is trivial
for any seed.
