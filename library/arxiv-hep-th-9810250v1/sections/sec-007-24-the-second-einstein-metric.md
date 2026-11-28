---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-007-24-the-second-einstein-metric
section_title: "The Second Einstein Metric"
section_number: 2.4
pages: 16-17
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
Of course, by an Einstein metric we actually mean a homothety class of Einstein
metrics. In this section we shall show by using a theorem of Berard-Bergery [Bes] that every
3-Sasakian manifold has at least two distinct homothety classes of Einstein metrics. The
method involves the canonical variation [Bes] associated with Riemannian submersions.
Due to the local nature of the calculations involved this construction holds equally well for
orbifold Riemannian submersions. The canonical variation is constructed as follows [Bes]:
Let π : M−−→B be an orbifold Riemannian submersion with g the Riemannian metric on
M. Let V and H denote the vertical and horizontal subbundles of the tangent bundle TM.
16
For each real number t > 0 we construct a one parameter family gt of Riemannian metrics
on M by deﬁning
2.4.1
gt|V = tg|V,
gt|H = g|H,
gt(V, H) = 0.
So for each t > 0 we have an orbifold Riemannian submersion with the same base space.
Furthermore, if the ﬁbers of g are totally geodesic, so are the ﬁbers of gt. We apply the
canonical variation to the orbifold Riemannian submersion π : S−−→O. The metric as well
as other objects on O will be denoted with a check such as ˇg.
Theorem 2.4.2: Every 3-Sasakian manifold admits a second Einstein metric of positive
scalar curvature.
Proof: We apply the canonical variation to the orbifold Riemannian submersion π :
S−−→O. According to the B´erard-Bergery Theorem [Bes: 9.73] there are several conditions
to check. First, the connection H must be a Yang-Mills connection. The condition for this
is [Bes]:
X
i
g((∇XiA)XiX, ξa) = 0
for each a = 1, 2, 3 and where Xi is a local orthonormal frame of H, X is any horizontal
vector ﬁeld, and A is O’Neill’s tensor. Actually we can use standard computations together
with 1.1.3 and 2.3.11 to prove the stronger condition (∇XiA)XiX = 0. Second |A|2 must
be constant. To compute this notice that using [Bes] and 2.3.11 we ﬁnd
2.4.3
g(AXi, AXj) = 3δij,
g(Aξa, Aξb) = 4nδab.
This gives |A|2 = 12n. The ﬁnal condition to be satisﬁed is (ˇλ)2−ˆλ(12n+18) > 0, where ˇλ
and ˆλ are the Einstein constants for O and the ﬁbers, respectively, and we have made use
of 2.4.3. Since in our case ˇλ = 4(n +2) and ˆλ = 2, we see that the inequality is satisﬁed.
The scalar curvature of any metric gt in the canonical variation of the metric g is
given by the formula st = 16n(n+2)+6/t−12nt [Bes]. Moreover, the value of t that gives
the second Einstein metric is t0 =
ˆλ
ˇλ−ˆλ =
1
2n+3. The ratio of the two metrics depends only
on the homothety class and is given by
2.4.4
s
1
2n+3
s1
= 1 +
6(n + 1)
(2n + 3)(2n + 1).
In the special case n = 1 that is dim S = 7, both the 3-Sasakian metric and the
second Einstein metric have weak G2 holonomy [F-K-M-S, G-Sal]. See Theorem 5.2.9
below.
