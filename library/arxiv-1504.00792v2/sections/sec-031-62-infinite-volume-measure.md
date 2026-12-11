---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-031-62-infinite-volume-measure
section_title: "Infinite volume measure"
section_number: 6.2
pages: 47-48
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
From now on, suppose that G is an inﬁnite isoradial graph, whose faces are covering the whole
plane, with conductances ρ and masses m2 of Equations (11) and (12), for some k∈ (0, 1).
In the next theorem, we prove that the natural inﬁnite volume Gibbs measure on the set
F(G) of all rooted spanning forests of G is expressed using the impedance transfer matrix Hk
involving the Green function Gm(k) on G of Theorem 12.
Theorem 34. Letk∈ (0, 1). There exists a unique measure Pk
forest on rooted spanning forests
of G such that for any distinct edges e1,...,e j, and any distinct vertices x1,...,x k of G:
Pk
forest({e1,...,e j,x 1,...,x k}) = det
( (
Hk(ei,e𝓁)
) (
Hk(ei,x𝓁)
)
(
Hk(xi,e𝓁)
) (
Hk(xi,x𝓁)
)
)
where Hk is the transfer impedance on G.
The measure Pk
forest is the weak limit of the sequence (Pk,(n)
forest) on rooted spanning forests of
any exhaustion (Gn)n>1 of G by ﬁnite graphs. Under Pk
forest, the connected components of the
random rooted spanning forests are ﬁnite almost surely.
Proof. Let (Gn)n>1 be an exhaustion of G by ﬁnite graphs. By Theorem 33, the determinantal
process on edges of Gn with kernel given by the transfer impedance matrix on Gn is a prob-
ability measure on rooted spanning forests of Gn. Moreover, by Lemma 50 of Appendix D.4,
the sequence of Green functions on Gn converges pointwise to the Green function Gm of G.
Therefore Hk is the limit of the sequence of transfer impedance matrices on Gn.
The convergence of the kernel of a determinantal process implies the convergence of the ﬁnite
dimensional laws, which are consistent, as limits of probability measures. By Kolmogorov’s
extension theorem, there exists a probability measure Pk
forest on the set of edges G, which has
those ﬁnite dimensional marginals. Moreover, this measure is unique, since G has countably
many edges.
The random spanning forest on Gn can be sampled by Wilson’s algorithm, by creating the
branches from the loop erasure of killed random walks, with transition probabilities naturally
deﬁned from the conductances and masses, see Section D.3. Since ( Gn) is an exhaustion of G,
we can take the limit in the loop erasure procedure and also sample the random conﬁguration
from the Gibbs measure on G by Wilson’s algorithm on G with the killed random walk (Xj)j>0
deﬁned in Section D.4, in the same manner as it is done in [BLPS01, Theorem 5.1] to construct
the wired uniform spanning forests on inﬁnite graphs.
We now show that the support is the set of rooted spanning forests with ﬁnite size components.
From the convergence of ﬁnite dimensional marginals, it is clear that the limiting objects are
rooted spanning forests. But what could happen is that as n goes to inﬁnity, some tree
components on Gn grow inﬁnite, and the root of these components either stay at ﬁnite
distance, or are sent to inﬁnity (and thus disappear). To prove the statement about the
support of Pk
forest, one has to rule out the presence with positive probability of an inﬁnite
component in G, with or without a root.
47
Fix a vertex x0. For every 𝓁> 1, deﬁne S𝓁 to be the set of vertices of G at distance 2𝓁 from
x0. If there is in the random rooted spanning forest an inﬁnite component T , then T has to
intersect inﬁnitely many S𝓁 (in fact all except maybe a ﬁnite number of them). The root of
T is either at inﬁnity, or at ﬁnite distance from x0. There is thus an inﬁnite number of 𝓁 for
which there exists a vertex x𝓁∈S𝓁∩T⊂S𝓁 at distance at least 𝓁 of the root of T . However,
from Wilson’s algorithm, the path from x𝓁 to its root is the loop erasure of the killed random
walk (Xj)j>0 starting from x𝓁. The distance to the root is thus not larger than the length of
the trajectory of the random walk starting from x𝓁 before being absorbed. Since the random
walk has a probability of being absorbed at each vertex which is uniformly bounded from
below by a positive quantity, the length is dominated by a geometric variable. The probability
that it is greater than 𝓁 is thus exponential small in 𝓁. Since there are O(𝓁) vertices on S𝓁,
by Borel-Cantelli’s lemma, we see that the probability that the inﬁnite sequence ( x𝓁) exists
is zero. In other words, with probability 1, there is no inﬁnite component.
Remark 35. By Remark 13, when k goes to 0, the impedance transfer matrix Hk converges
to the impedance transfer matrix deﬁned from Kenyon’s critical Green function [Ken02],
which is the kernel of the determinantal process on edges corresponding to the spanning tree
measure Ptree = P0
forest with conductances (tan(θe))e∈E. Therefore, as k→ 0, the measure
Pk
forest on spanning forests converges weakly to the measure Ptree.
Using the computations for the Green function of Equations (20) and (21), we can write down
the probability under Pk
forest of a single edge e = xy to be in the random rooted spanning
forest
Pk
forest({e}) = sc(θe)(Gm(x,x ) +Gm(y,y )− 2Gm(x,y ))
= 2 sc(θe)K′
π (k′− dn(θe)) + 2H(2θe), (38)
and that of a vertex x to be a root:
Pk
forest({x}) =m2(x)Gm(x,x ) = m2(x)K′k′
π . (39)
