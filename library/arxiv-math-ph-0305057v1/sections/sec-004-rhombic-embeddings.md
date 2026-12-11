---
doc_id: arxiv-math-ph-0305057v1
doc_title: "Rhombic embeddings of planar graphs with faces of degree 4"
section_id: sec-004-rhombic-embeddings
section_title: "Rhombic embeddings"
section_number: null
pages: 2-4
source_pdf: arxiv-math-ph-0305057v1.pdf
source_sha256: 2370d107757627e4
toc_source: outline
---
3 Rhombic embeddings
In this paper a planar graph will mean a graph with a preferred isotop y class of embeddings in the plane. An
embedding of such a graph will always mean an embedding in the same iso topy class.
We will only deal with either ﬁnite graphs, all of whose faces except t he outer face have degree 4, or with
inﬁnite graphs with no unbounded faces, that is, all of whose faces have degree 4. In either case we refer to
such graphs as graphs with faces of degree 4, with the understanding that we exclude the outer face from
this restriction in the case of a ﬁnite graph. Although the results in t his section apply in greater generality, for
simplicity we deal only with these cases.
In a planar graph G with faces of degree four, a train track is a path of faces (each face being adjacent
along an edge to the previous face) which does not turn: on enterin g a face it exits across the opposite edge.
We assume that the train tracks extend in both directions as far as possible, that is, they are not embedded in
a longer train track. This means they are either periodic, or extend inﬁnitely far in both directions, or extend
until they enter the outer face of G if G is ﬁnite. Let Tr(G) denote the set of train tracks of G. In a rhombic
embedding, each rhombus in a train track has an edge parallel to a ﬁx ed unit vector u. In an oriented train
track we choose the direction of u so that when the train runs down the track u points from the right to the
left. The vector u is called the transversal of the oriented train track.
Theorem 3.1. A planar graph G with faces of degree 4 has a rhombic embedding in the plane if and only if
the following two conditions are satisﬁed
1. No train track path crosses itself or is periodic.
2. Two distinct train tracks cross each other at most once.
The conditions are clearly necessary: in a rhombic embedding each tr ain track is a monotone path (in the
direction perpendicular to its common parallel). Therefore a train tr ack cannot cross itself. If two oriented train
tracks with transversals u and v cross (with the ﬁrst crossing from right to the left of the second) , the rhombus
on which they cross has edges u and v and u ∧ v > 0; if they crossed again the ﬁrst would cross from the left
to the right of the second and the rhombus would have the same two edges but in the reverse orientation, that
is, it would have negative area.
It remains to construct a rhombic embedding for any graph satisfy ing the conditions. Enumerate the distinct
train tracks {t1, t2, . . .}. Let Gk be the union of the faces contained in the ﬁrst k train tracks {t1, . . . , tk}. The
Gk are subgraphs of G and G = ∪∞
k=1Gk. Similarly let G′
k be the subgraph of the dual G′ which is the union
of the edge paths comprising the ﬁrst k train tracks.
Lemma 3.2. There exists a topological embedding ρ of G′ in the unit disk D, such that the image of each path
of G′ (which corresponds to a train track in G) is a smooth path connecting distinct boundary points of the disk.
Proof. Since G′ is planar, ﬁrst choose a topological embedding of G′ in the disk. For each k, by removing all
but the ﬁrst k train tracks from this embedding, we get topological embeddings of G′
1, G′
2, . . ., in which the
embedding of G′
k is an extension of that of G′
k−1.
To make a sequence of smooth embeddings, with appropriate bound ary behavior of the train tracks, proceed
inductively as follows. Choose any nontrivial chord for G′
1. Suppose now that the smooth embedding of G′
k has
been deﬁned, isotopic to the original topological embedding. The gr aph G′
k+1 is obtained from G′
k by adding a
single line tk+1 which has a ﬁnite number of intersections with the lines present in G′
k. On top of the smooth
embedding of G′
k draw in the train track tk+1 as a smooth path, respecting its intersections (and their order)
with each of the tj for j ≤ k, that is, so that the resulting embedding of G′
k ∪ tk+1 = G′
k+1 is topologically
equivalent to the original topological embedding of G′
k+1. Since tk+1 has only a ﬁnite number of intersections
with G′
k, it can be chosen so that its endpoints are distinct points on the bou ndary of the disk. This deﬁnes the
smooth embedding of G′
k+1. The union of these embeddings over all k is a planar embedding of G′: the image
of any ﬁnite piece of G′ is ﬁxed after a ﬁnite number of steps of this algorithm.
To each oriented train track tj we associate the unit vector uj which is perpendicular to the chord joining
its two endpoints in the above embedding. We construct the rhombic embedding of G as follows. Each face of
G is crossed by exactly two train tracks tj and tk. To this face associate the rhombus with edges uj and uk.
Glue two rhombi together along an edge if they are adjacent faces in G; this deﬁnes a simply connected locally
Euclidean surface. It remains to show that it is isometric to a subset of the plane.
This surface has a natural projection φ to the plane, which clearly is locally injective. We have to prove
that φ is injective.
Lemma 3.3. Let v, w be two vertices of G, and let tk1 , · · ·, tkn be the train-tracks separating v and w; assume
these tracks are oriented so that v is on the right and w is on the left. Then:
φ(w) − φ(v) =
n∑
j=1
ukj . (1)
Proof. Let Γ be any path going from v to w in the 1-skeleton of G. Γ is a sequence of edges of G, each
corresponding to a train track. Each of the train tracks tk1 , · · ·, tkn appears an odd number of times, and is
crossed once more from right to left than from left to right. All the other train tracks are crossed the same
number of times in both directions. So the total translation vector of Γ is a sum of terms which pairwise cancel,
except those in (1).
Let X and Y be two distinct faces of G. We will show that their φ-images have disjoint interiors. X and
Y correspond to vertices x and y, respectively, in the graph G′. We choose k so large that the train tracks
containing X and Y , as well as the train-tracks which go between X and Y , are in {t1, · · ·, tk}.
Lemma 3.4. There exists an embedded path γ : [0, 1] → D2, with endpoints on the boundary of the disk, which
goes through ρ(x) and ρ(y), and crosses each ρ(tj), 1 ≤ j ≤ k, at most once.
Proof. Consider the restriction of the embedding ρ to G′
k. We continuously deform it so that the path cor-
responding to each tj becomes a chord of the circle with the same endpoints. Under this de formation some
topological changes may take place: a path may move past an inters ection of two other paths as in Figure 1.
As a result the deformed graph ˜G′
k is not necessarily isomorphic to G′
k, but can be obtained from G′
k by a ﬁnite
sequence of these triple-crossing moves. Moreover there is a nat ural bijection between the vertices of ˜G′
k and
those of G′
k. In ˜G′
k draw γ as a chord passing through ρ(x) and ρ(y). By a general position argument we can
assume that no three chords meet at a point, and γ does not meet any other chord intersections. Now undo
the deformation, passing from ˜G′
k ∪ γ to G′
k, undoing the triple-crossing moves in sequence. It is clear how to
deform γ at the same time, keeping the property of γ passing through ρ(x) and ρ(y), so that γ never crosses any
path more than once: see Figure 2 which shows how γ may be deformed at each triple crossing. This completes
the construction of γ.
Figure 1: Moving a strand past an intersection.
γ γ
γ
γ
Figure 2: Moving γ at a triple intersection.
The fact that X and Y have disjoint images, and therefore the proof of Theorem 3.1, follo ws from the next
lemma.
Lemma 3.5. Let v and w be vertices of X and Y , respectively. The orthogonal projection of φ(w) − φ(v) on
the oriented line (γ(0)γ(1)) has positive orientation.
Proof. Let tk1 , · · · , tkn be the oriented train tracks which have v on their right and w on their left. By the choice
of k above, tkj ≤ k for all j ∈ {1, · · ·, n}. By lemma 3.3:
φ(w) − φ(v) =
n∑
j=1
ukj .
But, for all j ∈ {1, · · ·, n}, tkj intersects γ, so it has γ(0) on its right and γ(1) on its left. By construction of ukj ,
it implies that the orthogonal projection on ( γ(0)γ(1)) of ukj is positively oriented, and the result follows.
