---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-012-5-determinants
section_title: "Determinants"
section_number: 5
pages: 13-15
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
For a ﬁnite graph G we deﬁne the normalized determinant det1 M of an operator
M : CG → CG to be
det1M def= | det M |1/ |G|,
where |G| is the number of vertices of G.
For an operator M on a ﬁnite graph, det M is a function of the matrix entries
M (i, j) which is linear in each entry separately. In particular for an edge e = ij, as a
function of the matrix entry M (i, j) we have det M = α + βM (i, j), where β is (−1)i+j
times the determinant of the minor obtained by removing row i and column j. That
is,
∂(det M )
∂(M (i, j)) = M −1(j, i) · det M,
or
∂(log det M )
∂M (i, j) = M −1(j, i). (11)
Suppose that G is periodic under translates by a lattice Λ. Let Gn = G/nΛ, the
ﬁnite graph which is the quotient of G by nΛ. Now if we sum (11) for all Λ-translates
of edge ij in Gn, and then divide both sides by |Gn|, it yields
∂(log det1 M )
∂M (i, j) = 1
|G1| M −1(j, i), (12)
where M (i, j) is now the common weight of all translates of edge ij, that is, the left-
hand side is the change in log det 1 M when the weight of all translates of ij changes.
Note that this equation is independent of n.
We can now use (12) to deﬁne the normalized determinant of ¯∂ on an inﬁnite
periodic graph GD in terms of ¯∂−1. Rather, it deﬁnes the change in the normalized
determinant. To complete the deﬁnition we need to deﬁne the n ormalized determinant
of the ¯∂ operator at some initial condition. If the half-angles of a g raph degenerate by
tending to 0 or π/2, the edge weights tend to either 0 or 2. The edges with weight
0 contribute nothing, the edge of weight 2 each are deﬁned to c ontribute
√
2 to the
normalized determinant. Thus we deﬁne the limit of log det 1 ¯∂ to be n
2|G1| log 2, where
n is the number of edges per fundamental domain with weight 2. T his makes sense
since under this degeneration, removing the zero weight edg es, the graph consists of
copies of Z, each consisting of weight 2 edges.
Proof of Theorem 1.2: Suppose GD is periodic with lattice Λ. Take a rhombus
chain and all its Λ-translates in GD. Let φ0 be the smallest half-angle of a rhombus on
these chains, and φ1 the largest half-angle: they exist by periodicity. If φ0 ≤ π/2 − φ1,
deform these chains by changing the common parallels to decr ease φ0 to zero: at that
point the corresponding edge weight is zero and we can remove the edge completely
from GD, simplifying the graph in the process. If on the other hand π/2 − φ1 < φ 0,
deform the chain by increasing φ1 to π/2. At this point the rhombus R1 of angle φ1
has ﬂattened out to become a segment. We now repeat with anoth er chain, but in
future deformations we always keep R1 as a segment: the angle φ1 remains π/2. We
need to show that this is always possible. If we deform along a chain or union of chains
whose common parallels do not contain an edge of R1, the deformation will not aﬀect
R1. If an edge of R1 is in the common parallel of a chain being deformed, we deform
simultaneously and in the same direction both chains which pass through R1. So a
deformation involves changing the common angle of parallel s of chains, all of which
have a parallel in the same direction. We can deform in this wa y because for any set
of chains having parallels in the same direction, there is a d eformation which tilts all
the common parallels and is a translation on each complement ary component of these
chains. We continue deforming until all angles are zero or π/2. We have proved that
any rhombus tiling of the plane can be deformed through rhomb us tilings to ﬂatten out
all the rhombi: the rhombus vertices all map to Z, the rhombus edges map to edges of
Z, and the edges of GD either have length 2 (and weight zero) or length 0 (and weight
2).
We can compute the change in log det 1 ¯∂ as in (12) under such a deformation since
it only depends on the angles of the rhombi in the chains.
To complete the calculation it suﬃces to compute the contrib ution for a deformation
along a single chain. In fact we can treat each rhombus of the c hain separately. Suppose
we deform a chain whose common parallel is e2iθ. Suppose the rhombus R(wb) has
edges eiα and ei(α +2θ) leading away from w. Then the term in
|G1| d log det1 ¯∂
dθ
which involves this rhombus is
|G1| d(log det1 ¯∂)
d( ¯∂(w, b)) · d( ¯∂(w, b))
dθ = ¯∂−1(w, b) d( ¯∂(w, b))
dθ
= − 1
2πi
( 2θ
ei(α +2θ) − eiα
) d
dθ (i(−ei(α +2θ) + eiα ))
= θeiθ
π sin θ .
Suppose in the above deformations this rhombus has half-ang le going to zero. Inte-
grating the real part of this for θ from 0 to φ yields
1
π
∫ φ
0
θ cot θdθ = φ
π log sin φ − 1
π
∫ φ
0
log sin θdθ
(integrating by parts), which is
= φ
π log 2 sin φ + 1
π L(φ).
On the other hand if the rhombus half-angle goes to π/2, we should integrate from
π down to φ. This yields
− 1
2 log 2 + φ
π log 2 sin φ + 1
π L(φ),
since when φ = π/2 we have
φ
π log 2 sin φ + 1
π L(φ) = 1
2 log 2.
This completes the proof. □
Note that for Z2 in its standard embedding this gives the classical result of Kasteleyn
[6, 3], except for an extra factor 1
2 log 2 per edge since our edge weights are ν(e) =
√
2,
not 1.
A more classical way of deﬁning the normalized determinant i s via an exhaustion
of GD by ﬁnite graphs. On an inﬁnite graph G∞ which is a limit of a growing sequence
of ﬁnite graphs G∞ = lim n→∞ Gn, and supposing that an operator M∞ on G∞ is a
limit in an appropriate sense of Mn on Gn, one would wish to deﬁne det 1 M∞
def
=
limn→∞ det1 Mn, assuming this limit exists. Unfortunately it is not so easy t o prove
that the limit exists in the case of the operator ¯∂, even when the graph is Z2 with
periodic weights: see [3]. That is why we chose the previous d eﬁnition instead.
