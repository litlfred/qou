---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-015-longitude-eigenvalues
section_title: "Longitude eigenvalues"
section_number: null
pages: 20-22
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
A framed oriented link L has meridians mi and longitudes li for each component i. A decorated
representation assigns eigenvalues mi to each ρ(mi), and because representatives of mi and li
from the same peripheral subgroup commute it also determines longitude eigenvalues ℓi. For
tangles it is less clear how to deﬁne longitudes without passing to the fundamental groupoid.
However, for shadow-colored tangle diagrams we can still assign a number ℓ2
i to each component
that behaves like the square of the longitude eigenvalue, as in Theorem 1(b).
Let D be an admissible colored diagram. Each segment k of D meets two, one or zero crossings
of D depending on whether it is a boundary or internal segment. Let ϵk be the sign ±1 determined
by Figure 10 if k begins at a crossing and 0 if it begins at the boundary of D. Similarly, let ϵ′
k be
the sign (or 0) determined by the endpoint of k. Write ak↓for the region parameter lying below k.
Observe that |ϵ′
k| −|ϵ′
k| is −1 if k starts at the boundary of D, 1 if it ends at the boundary, and is 0
if both or neither.
2. Tangles, octahedral decompositions, and coordinates for representations
20
Deﬁnition 2.22. For each component i of D let Si be the set of diagram segments in component
D. The squared longitude of the ith component is
ℓ2
i (D) :=
Y
k∈Si
bϵk+ϵ′
k
k
a|ϵ′
k|−|ϵ′
k|
k↓
Example 2.23. Abbreviating gi = (gi, [vi]), for
D = g1
g2
g1
g2 ◁g1
u
we have
ℓ2
1(D) =
1
b1aW
b3aS =
v1u
v1g−1
1 g2g1u
det(g2g1u, e2)
det(g1u, e2)
ℓ2
2(D) = b2
aS
aE
b4
=
v2u
v2g1u
det(g−1
1 g2g1u, e2)
det(g2g1u, e2)
Lemma 2.24.
(a) The squared longitudes are preserved by admissible Reidemeister moves.
(b) If i is a closed component of D then ℓ2
i has a well-deﬁned square root ℓi given by
(2.21)
ℓi(D) =
Y
k
bηk
k where ηk :=





1
if segment k is over-under,
−1
if it is under-over, and
0
otherwise
and ℓi(D) is the eigenvalue of the blackboard-framed longitude distinguished by the deco-
ration.
⌟
Proof. (a) It suﬃces to check ℓ2
i (R) = 1 for every diagram R in Figure 7. This is trivial for the Rfr
1
and R2 diagrams and elementary for R3: the claim is an equality about speciﬁc rational functions
on A(R3), so we can write these out in coordinates and check.
(b) If i does not intersect the boundary it is easy to see that ϵk + ϵ′
k = 2ηk and |ϵ′
k| −|ϵ′
k| = 0,
so the square of (2.21) agrees with ℓ2
i .
In [McP22b, Theorem 4.4] the author used the geometry of the octahedral decomposition to
show that ℓi is an eigenvalue of the blackboard-framed longitude. More precisely, there is a detailed
proof that ℓ2
i is a square of the longitude eigenvalue and a sketch of how to check the sign by
extending known results in the boundary-parabolic case. We can close this gap using equation (2.9).
Fix a segment k of component i. Let xk be the corresponding Wirtinger generator and yk the
blackboard-framed longitude commuting with xk. Following i around D starting at k we cross
under arcs with Wirtinger generators xj1, . . . , xjn. By a standard result in knot theory
yk = xσ1
j1 . . . xσn
jn
where the σν are the signs of the crossings. For example, the longitude of the ﬁgure eight knot in
Figure 12 is given in equation (6.7). By deﬁnition
vkρ(xk) = m−1
i vk and vkρ(yk) = eℓ−1
i vk
temporarily writing eℓi for the actual longitude eigenvalue; our claim is that ˜ℓi = ℓi(D). Let u be
the color of the region above k. By using Example 2.23 and a similar computation for negative
