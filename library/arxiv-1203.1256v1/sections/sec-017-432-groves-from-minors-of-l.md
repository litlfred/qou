---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-017-432-groves-from-minors-of-l
section_title: "Groves from minors of L"
section_number: 4.3.2
pages: 16-20
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
On a network with nodes N , a grove is a subset of the edges, each of whose
components is a tree containing one or more nodes. In other words it is a
“spanning forest” in which each component is connected to the bou ndary
(and isolated vertices are considered components, so there are n o isolated
internal vertices). See Figure 2. We allow a component to contain mo re than
one node; for example a spanning tree is a special case of a grove.
Groves can be put into equivalence classes depending on how their co m-
ponents partition the nodes. Given a partition π of the nodes, let Sπ be the
set of groves in which each component contains exactly all the node s of a
16
part of π. For example when there are three nodes the partitions are: 1 |2|3
where each node is in a separate component, 1 |23 where nodes 2 and 3 are
in the same component diﬀerent from 1, and likewise 2 |13, 3|12, and ﬁnally
123 where all nodes are in the same component. More generally grov es in
the set S1|2|...|n, that is, in which each component contains exactly one node,
are called uncrossings. The groves in S12...n are spanning trees.
Note that for circular planar graphs not all partitions π are possible; for
a partition to be obtained by a grove it must be planar. For example 13 |24
is not the partition of any grove on a circular planar graph.
The probability measure on spanning trees extends to a probability m ea-
sure on groves: the weight of a grove is the product of its edge weig hts, and
the probability of a grove is 1
Z times its weight, where Z =∑
Tw(T ) is the
weighted sum of all groves.
For each partition π we denote by Zπ the weighted sum of groves of type
π. Then Z =∑
πZπ, and the probability that a random grove has type π is
Zπ
Z . We deﬁne Zunc = Z1|2|...|n to be the partition sum for uncrossings, and
Ztree =Z12...n to be the weight sum of spanning trees.
All minors of the response matrix have combinatorial interpretatio ns in
terms of groves, for example when i ⁄=j we prove in Theorem 4.3 below that
Lij = Zπ(ij|rest diﬀerent)
Zunc
= Pr(π(ij|rest diﬀerent))
Pr(unc)
where π(ij|rest diﬀerent) is the partition in which all nodes are in separate
components except for i and j which are in the same component. More
generally, we have the following combinatorial interpretation of all minors of
L (a closely related result can be found in [8]):
Theorem 4.3 ([20]). Let Q,R,S,T ⊂ N be a partition of N into four sets
with |R| = |S| (and some of which may be empty). Then detLS∪T
R∪T is the ratio
of two terms: the denominator is Zunc; the numerator is a signed weighted
sum of groves of GT , the graph G in which all nodes in T are considered
internal vertices, the nodes in Q are in singleton parts, and in which nodes
in R are paired with nodes in S, with the sign being the sign of the pairing
permutation:
detLS∪T
R∪T = (−1)|T |
∑
permutationsρ
(−1)ρZ
[ sρ (1)
r1 | · · · |
sρ (k)
rk |q1| · · · |qℓ
]
Zunc
. (12)
17
As a special case of this theorem, we have the above statement ab outLij
fori ⁄=j (hereLij is the i,j -entry of L which in the notation of the theorem
would be L{j}
{i} ). Another special case is the reduced determinant of L: for
anyi and j, removing row i and column j gives
detL
¯j
¯i = Ztree
Zunc
(to see this, take R = {i},S = {j} and T = N \ {i,j }).
In the example (9) above where G is the Y network of Figure 1, L12 =
c1c2
c1+c2+c3
; c1c2 is the weight of the unique grove of type 12 |3 and c1 +c2 +c3
is the sum of the weights of the three groves of type 1 |2|3.
Proof of Theorem 4.1, necessity . Since nonplanar pairings do not occur, if R
and S are non-interlaced subsets of the nodes of the same size, then de tLS
R
is a nonnegative because there is a single term in the sum in (12) and th e
permutation is the identity. This gives a combinatorial interpretatio n of the
inequalities in Theorem 4.1: they are positive because they count som ething.
□
Proof of Theorem 4.3. Write ∆ in block form as
∆ =
(
A B
Bt C
)
where A is indexed by the nodes and C by the internal vertices. Then we
can factor ∆ as
∆ =
( A B
Bt C
)
=
( A −BC −1Bt BC −1
0 I
)( I 0
Bt C
)
=
( −L BC −1
0 I
)( I 0
Bt C
)
.
We wish to compute the determinant of the minor ∆ Y ∪I
X∪I. For notational
simplicity reorder the nodes so that nodes in X come last and nodes in Y
come ﬁrst. Then
∆ =


∗ ∗ ∗
−LY
X ∗ ∗
0 0 I




I 0 0
0 I 0
∗ ∗ C

.
and
∆ Y ∪I
X∪I =
( −LY
X ∗ ∗
0 0 I
) 

I 0
0 0
∗ C

.
18
The Cauchy-Binet formula (11) then gives
det ∆ Y ∪I
X∪I = (−1)|X| detLY
X detC.
In particular
det ∆ S∪T ∪I
R∪T ∪I = (−1)|R|+|T | detLS∪T
R∪T detC
where I is the set of internal nodes. Since Zunc = detC, it suﬃces to show
that det ∆ S∪T ∪I
R∪T ∪I is the desired numerator.
Let I ′ =I ∪T be the “new” set of internal nodes. We need to evaluate
det ∆ S∪I ′
R∪I ′. The remainder of the proof is now an extension of the proof
of Theorem 4.2. Write ∆ = d∗Cd. Then ∆ S∪I ′
R∪I ′ = d∗
S∪I ′CdR∪I ′ where dX
represents the restriction of d to the subspace indexed by X. By the Cauchy-
Binet theorem,
detd∗
S∪I ′CdR∪I ′ =
∑
Y
det(dY
S∪I ′)∗ det CY
Y detdY
R∪I ′, (13)
where the sum is over collections of edges Y of cardinality |S ∪I ′| = |R ∪I ′|.
The terms in the sum (13) are collections of edges Y in the graph G. The
number of components of the subgraph with edges Y is at least
|vertices| − |edges| = |R ∪S ∪Q ∪I ′| − |Y | = |R| + |Q|.
We claim that for each nonzero term in the sum (13), each componen t is a
tree containing exactly one element of S ∪Q. If some component did not
contain a point of S ∪Q, then the function which is 1 on this component
and zero elsewhere would be in the kernel of dY
R∪I ′ whose determinant would
then be zero. Since the number of components is |R| + |Q| = |S| + |Q|
each component must contain exactly one point of S ∪Q. Similarly each
component also contains exactly one element of R ∪Q (since detdY
S∪I ⁄= 0).
Thus each component is a tree containing either a unique q ∈ Q (and no
point of R ∪S), or a tree containing both a unique r ∈ R and a unique
s ∈S. The total number of components is |R| + |Q| so each element of Q,R
andS is in a component. In particular there is a permutation ρ and for each
i a component joining ri, the ith element of R, to sρ(i), the ρ(i)th element
of S. The weight of a component is the product of its edge weights. The
sign of the term corresponding to the subset Y can be determined as follows.
Each component connected to Q occurs in both det dY
R∪I ′ and det dY
S∪I ′ and
so contributes sign +1. If we postmultiply dS∪I ′ by the permutation matrix
19
P which permutes the rows according to ρ then the sign of the corresponding
terms in PdS∪I ′ anddR∪I ′ are the same since they corresponding to the same
choice of rows. Since det P = (−1)ρ this completes the proof.
