---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-009-32-discrete-analytic-functions-and-perturbations
section_title: "Discrete analytic functions and perturbations"
section_number: 3.2
pages: 6-7
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
A function f : B → C satisfying ¯∂f ≡ 0, that is∑
b∈B ¯∂(w, b)f (b) = 0 for all w, is called
a discrete analytic function . This generalizes the deﬁnition given in [10]. Similarly
a function f : W → C satisfying ¯∂f ≡ 0 is also called a discrete analytic function. So
a critical bipartite planar graph supports two independent families of discrete analytic
functions.
The simplest example of a discrete analytic function is a con stant function (as the
reader may check).
A discrete analytic function F : B → C deﬁnes a perturbation of the embedding of
G∗
D, as follows (this idea generalizes an example in [4]). The pe rturbation is a complex
homothety (rotation, scaling and translation) on each blac k face but deforms the white
faces in a more general way. See Figure 2.
Figure 2: A discrete analytic function is a perturbation of the embed ding of GD. This
example is a special case where GD is a superposition of an isoradial graph and its dual, see
section 6.
The perturbation is deﬁned as follows. Fix a small ǫ > 0. To each face b∗ of G∗
D
we apply the map z ↦→z(1 + ǫF (b)) + tb, where tb is a certain translation. The tb are
chosen so that if two black faces meet at a vertex, their image s still meet at the (image
of the) same vertex. This is of course only possible if for eac h white face the polygonal
path formed by the translates of the images of its edges is sti ll a closed polygon: let w
be a white vertex of GD, and b1, . . . , bm its neighboring black vertices. Let e∗
1, . . . , e∗
m
be the edges running cclw around the face w∗ of G∗
D, so that e∗
j is the dual edge to
wbj. Because the edges and dual edges are perpendicular, as a com plex vector we have
e∗
j = i ¯∂(w, bj ). Then ¯∂F = 0 implies that
¯∂(w, b1)F (b1) + · · · + ¯∂(w, bm)F (bm) = 0 ,
or
e∗
1F (b1) + · · · + e∗
mF (bm) = 0 (2)
and since e∗
1 + · · · + e∗
m = 0, we have
e∗
1(1 + ǫF (b1)) + · · · + e∗
m(1 + ǫF (bm)) = 0 . (3)
In conclusion we can ﬁnd tb so that each white face is again a closed polygon.
The inverse ¯∂−1(w, b) which we deﬁne in the next section is a discrete analytic
function of b for each ﬁxed w, except for a single singularity: it satisﬁes
∑
b∈B
¯∂(w′, b) ¯∂−1(w, b) = δw′(w) =
{ 0 if w ⁄= w′
1 if w = w′ .
Therefore for a ﬁxed w it deﬁnes a perturbation of the embedding except that the
polygon w∗ is not closed: at the face w∗ the right-hand side of (2) is 1 not 0. So we
can therefore deﬁne only a map from the branched cover of G∗
D, branched around w, to
C; it has a non-trivial holonomy around w. See Figure 3 for ¯∂−1 in the case GD = Z2.
4 The ¯∂−1 operator
For critical bipartite graphs GD we deﬁne ¯∂−1 to be the unique function satisfying
1. ¯∂ ¯∂−1 = Id
2. ¯∂−1(w, b) → 0 when |b − w| → ∞ .
