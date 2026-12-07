---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-046-d4-killed-random-walk-on-infinite-graphs-and-con
section_title: "D.4 Killed random walk on infinite graphs and convergence of the Green functions along exhaustions"
section_number: null
pages: 67-68
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
functions along exhaustions
In this section we deﬁne the killed random walk on an inﬁnite graphG, as well as its associated
potential and Green function. We then prove (Lemma 50) that the Green functions associated
to an exhaustion ( Gn)n>1 of G converge pointwise to the Green function of G. Lemma 50 is
an important preliminary result to Theorem 34.
In the case where G is inﬁnite, it is not possible to consider the network random walk (Yj) on
Gr, the graph obtained from G by adding the root r connected to the other vertices, because
the degree of r is inﬁnite and the conductances associated to edges connected to r are bounded
from below by a positive quantity, and are thus not summable. However, it is possible to
directly deﬁne the walk (Xj), killed when it reaches r. Its transition probabilities are:
Qm
x,y = P(Xj+1 =y|Xj =x) =



ρ(xy)∑
z∼xρ(xz) +m2(x) if y and x are neighbors,
0 otherwise,
(78)
and the probability of being absorbed at x is Qmx = P(Xj+1 = r|Xj =x) = 1−∑
xy∈EQm
x,y.
Under the condition that the conductances and masses are uniformly bounded away from 0
and inﬁnity (which is the case on isoradial graphs, as soon as k >0 and the angles of the
rhombi are bounded away from 0 and π
2 ), the probability of being absorbed at any given site
is bounded from below by some uniform positive quantity. The process (Xj) is thus absorbed
in ﬁnite time, and vertices of G are transient. We will assume that this condition is fulﬁlled.
There is the same link (74) as in Section D.2 between the substochastic matrix Qm = (Qm
x,y)
and the Laplacian ∆m.
The potential Vm of the discrete random walk ( Xj) is a function on G× G deﬁned at (x,y )
as the expected time spent at vertex y by the discrete random walk (Xj) started at x before
being absorbed (below, τr is deﬁned as the ﬁrst hitting time of r, as in Section D.2):
Vm(x,y ) = Ex
[τr−1∑
j=0
I{y}(Xj)
]
. (79)
In Section D.5 we give the standard interpretation of the Green function in terms of continuous
time random processes.
We now come to the convergence of the Green functions along an exhaustion of the graph.
Let (Gn)n>1 be an exhaustion of the inﬁnite graph G. Let (Yn
j ) be the network random walk
of Gn and (Xj) be the killed random walk of G. We introduce τn
r = inf{j >0 :Yn
j = r} and
(Xn
j ) = (Yn
j∧(τr−1)), the random walk on Gn, killed at the vertex r. It is absorbed in ﬁnite
time by r. Finally, τ∂Gn = inf{j >0 :Xn
j /∈ Gn} = inf{j >0 :Xj /∈ Gn} (if the starting point
belongs to Gn) is the ﬁrst exit time from the domain Gn.
Lemma 50. For any x,y∈ V, one has limn→∞Gm
n (x,y ) =Gm(x,y ).
67
Proof. To use an interpretation with random walks, we prove Lemma 50 for the potential
instead of the Green function; this is equivalent by (76). The potential function for the killed
walk (Xn
j ) is
Vm
n (x,y ) = Ex
[∞∑
j=0
I{y}(Xn
j )
]
= Ex
[τn
r−1∑
j=0
I{y}(Yn
j )
]
.
The potential Vm(x,y ) for (Xj) is the same as above without the subscript n, see (79). One
has
Vm
n (x,y ) = Ex
[τn
r−1∑
j=0
I{y}(Xn
j );τn
r <τ ∂Gn
]
+ Ex
[τn
r−1∑
j=0
I{y}(Xn
j );τn
r >τ ∂Gn
]
.
In the ﬁrst term we replace Xn
j by Xj (as x∈ Gn), τn
r by τr, and we use the monotone
convergence theorem (asn→∞ ,τ∂Gn→∞ monotonously). The ﬁrst term goes to Vm(x,y ).
We now prove that the second term goes to 0 as n→∞ . It is less than Ex[τn
r ;τn
r > τ∂Gn].
Conductances and masses are bounded away from 0 and∞, soτn
r is integrable and dominated
by a geometric random variable not depending on n. We conclude since τ∂Gn→∞ .
