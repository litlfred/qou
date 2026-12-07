---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-016-431-spanning-trees
section_title: "Spanning trees"
section_number: 4.3.1
pages: 14-16
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
A spanning tree of a graph is a subset of edges which is a tree, that is, con-
tains no cycles, and is spanning, that is, connects all vertices. Equ ivalently
one can say that a spanning tree is a maximal set of edges (with resp ect to
inclusion) that has no cycles.
For a network G with conductances c on its edges, one can deﬁne the
weightw(T ) of a spanning tree T to be the product of the conductances of
its edges, w(T ) =∏
e∈Tce.
The most important theorem about spanning trees is that the Lapla cian
determinant is the weighted sum of spanning trees (this is also called t he
partition sum ).
Theorem 4.2 (Matrix-Tree Theorem [22]) . Let det0 ∆ be the product of the
nonzero eigenvalues (with multiplicity) of ∆ for a connected network G. Then
1
|G| det0∆ =
∑
T
w(T ).
Here the sum is over spanning trees of G.
This theorem is usually attributed to Kirchhoﬀ [22]. An equivalent for-
mulation is that the partition sum Z :=∑
Tw(T ) is equal to the reduced
determinant of ∆, which is the determinant of ∆ after removing any row
14
and column; since ∆ is symmetric and constant functions are in the ke rnel
any choice of row and column gives the same reduced determinant.
Proof of Theorem 4.2, sketch. Several proofs of the Matrix-tree Theorem are
known; the classical one we present uses the Cauchy-Binet Theorem which
is a formula for computing the determinant of a product of two nons quare
matrices: it states that if X is an n ×m matrix and Y ism ×n withm ≥n
then
detXY =
∑
B
det(XB) det(YB) (11)
where B runs over all choices of n column indices for X, XB is the n ×n
minor of X deﬁned by columns B andYB is the n ×n minor of Y deﬁned by
rowsB.
For the Matrix-Tree Theorem, let ∆ ¯1,¯1 be the submatrix of ∆ obtained
by removing row 1 and column 1. Then ∆ ¯1,¯1 = d∗
¯1Cd¯1 where d¯1 is obtained
from d by removing column 1.
One now uses X = d∗
¯1 and Y = Cd¯1 in (11). Each B in (11) is a set of
|V | − 1 edges; we claim that the nonzero summands in (11) are precisely th e
sets of edges which form spanning trees. If B forms a tree, its edges can be
directed towards the removed vertex. Then in the deﬁnition of det d¯1,B as an
expansion over the symmetric group,
detd¯1,B =
∑
σ∈Sn−1
(−1)σd2σ(2)...d nσ(n),
the only nonzero term is the one whose permutation σ matches each vertex
to the edge adjacent to it and closer to the root. Thus det d¯1,B = ±1. If edges
in B do not form a tree, then there must be more than one component; the
function on vertices which is 1 on a component not containing the rem oved
vertex and zero elsewhere is in the kernel of d¯1,B, so det d¯1,B = 0.
Finally, the determinant of the diagonal submatrix det CB
B for a tree B is
the product of the edge weights, and det d∗
¯1,B = detd¯1,B = ±1. So
det(d∗
¯1,BCB
Bd¯1,B) = w(T ).
This completes the proof. □
The spanning tree measure is the probability measure on spanning
trees of a graph in which the probability of a tree is proportional to it s
weight. In the special case that the conductances are all 1 this is t he uniform
15
1 2
3
Figure 2: A grove of type 12 |3 (nodes are in white; internal vertices in black).
measure on spanning trees (UST measure); each tree has probability 1
κ
where κ is the determinant of the reduced Laplacian of the conductance-1
network;κ is sometimes called the complexity of the network.
Cayley’s formula [5], ﬁrst proved by Borchhardt [3] gives the number
spanning trees of the complete graph Kn to be nn−2. This follows easily from
the above theorem since
∆ =


n − 1 −1 ... −1
−1 n − 1 −1 ...
... . . . −1
−1 ... −1 n − 1


whose eigenvalues are n with multiplicity n − 1 and 0 with multiplicity 1.
