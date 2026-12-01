---
doc_id: arxiv-1103.3475v3
doc_title: "ELECTRICAL NETWORKS AND LIE THEORY"
section_id: sec-008-42-action-on-electrical-networks
section_title: "Action on electrical networks"
section_number: 4.2
pages: 8-10
source_pdf: arxiv-1103.3475v3.pdf
source_sha256: 1f702878e28472db
toc_source: outline
doc_brief: "ELECTRICAL NETWORKS AND LIE THEORY — We introduce a new class of “electrical” Lie groups."
---
denote the set of response
matrices of planar electrical networks with n+1 boundary vertices. In [CIM], it is shown that
P(n+1) is exactly the set of symmetric, circular totally-nonnegative ( n+1) ×(n+1) matrices
with row sums equal to 0. A matrix M is circular totally-nonnegative if the signed minors
(−1)kA(p1,p2,...,pk),(q1,q2,...,qk) are all nonnegative, whenever ( p1,p 2,...,p k,q k,q k−1,...,q 1) is in
circular order. In [dVGV, Th´ eor` eme 4], it is shown thatP(n+1) can be identiﬁed with the set
of planar electrical networks with n + 1 boundary vertices modulo the local transformations
of Section 2.3. Let N0 denote the empty network (with n + 1 boundary vertices) and let
L0 =L(N0) denote the zero matrix.
Theorem 4.3. The nonnegative part (EL2n)≥0 of the electrical group acts on P(n + 1) via:
ui(a) ·L(N) = L(vi(a)(N)).
Proof. For a single generator ui(a), the stated action is well-deﬁned because it can be de-
scribed explicitly on the level of response matrices. The formulae fo r L(vi(a)(N)) in terms
of L(N) is given by the equation (1).
We ﬁrst show that the relations of Theorem 4.1 hold for this action. R elation (1) follows
from the series-parallel relation for networks. Relation (2) is immed iate: the corresponding
networks are identical without any transformations. Relation (3) follows from the Y − ∆
transformation (see Example 4.4).
But now suppose we have two diﬀerent expressions for u ∈ (EL2n)≥0 in terms of generators.
Then using Relations (1)-(3) of Theorem 4.1, we may assume that bo th expressions are
products corresponding to a reduced word. By Proposition 4.2, th e two products come
8
from reduced words for the same w ∈ S2n+1. It follows that they are related by relations
(1)-(3). □
Example 4.4. The products u3(a)u4(b)u3(c) and u4( bc
a+c+abc)u3(a +c +abc)u4( ab
a+c+abc) act
on a network in exactly the same way, as shown in Figure 4.
1
4
... 3
1
3
4
...
b
1
a+c+abc
2 2
ab
a+c+abc
bc
a+c+abc
1/a
1/cn + 1 n + 1
Figure 4.
A permutation w =w(1)w(2) · · ·w(2n + 1) ∈S2n+1 is eﬃcient if
(1) w(1)<w (3)< · · ·<w (2n + 1) and w(2)<w (4)< · · ·<w (2n)
(2) w(1)<w (2), w(3)<w (4),... , w(2n − 1)<w (2n).
Recall the left weak order of permutations is given by w ≼ v if and only if there is a u
so that uw = v and ℓ(v) = ℓ(u) + ℓ(w). It is a standard fact that w ≼ v if and only if
whenever w(i) > w(j) and i < jthen v(i) > v(j). Thus the set of eﬃcient permutations
has a maximum in left weak order, namely w = 1(n + 2)2(n + 3) · · ·(n)(2n + 1)(n + 1) with
length n(n − 1)/2.
Theorem 4.5. Letw ∈S2n+1. The map Θ w :E(w) → P (n + 1) given by Θ w(u) = u ·L0 is
injective if and only if w is eﬃcient. We have image(Θ w) ∩ image(Θ v) = ∅ for w ⁄= v both
eﬃcient. If w is not eﬃcient, there is a unique eﬃcient v such that image(Θ w) = image(Θ v).
Proof. Let w∗ ∈ S2n+1 be the eﬃcient permutation of maximal length. Then a possible
reduced word for w∗ is (n + 1) · · ·(46 · · ·(2n − 2)) (35 · · ·(2n − 1)) (246 · · ·(2n)). The graph
obtained by taking the corresponding ui(a) and acting on the empty network is exactly the
“standard graph” of [CIM, Section 7] or the graph CN of [dVGV]. In particular, Θ w∗ is
injective by [CIM, Theorem 2] or [dVGV, Th´ eor` eme 3]. Suppose w is an arbitrary eﬃcient
permutation. Then since w∗ =uw for some u ∈S2n+1, if Θ w is not injective then Θ w∗ is not
injective as well, so we conclude that Θ w is injective.
For a pair ( i,j ) with 1 ≤ i < j≤ n + 1, let us say that a network N is (i,j )-connected
if we can ﬁnd a disjoint set of paths p1,p 2,...,p ⌊(j−i+1)/2⌋ so that for each k, the path pk
connects boundary vertex i +k − 1 to boundary vertex j −k + 1 without passing through
any other boundary vertex. This is a special case of the connectio ns of circular pairs ( P,Q )
of [CIM]. Let Nw be a graph constructed from some reduced word of an eﬃcient w. We
observe that Nw is (i,j )-connected if and only if w(2i)> w(2j − 1). For example, the ﬁrst
network in Figure 5 corresponds to w = s5s3s6s4s2 = (1, 3, 5, 2, 7, 4, 6). We see that it is
(2, 4)-connected, which agrees with w(4) = 6 > 5 = w(7). If the dashed edge is not there,
9
1
2
3
4
1
2
3
4
Figure 5.
we have w = s3s6s4s2 = (1, 3, 5, 2, 4, 7, 6) and w(4) = 5 < 6 = w(7) in agreement with the
network not being (2 , 4)-connected. Similarly, the second network in Figure 5 correspon ds
to w = s4s5s3s6s4s2 = (1, 3, 5, 7, 2, 4, 6) with the dashed edge and to w = s5s3s6s4s2 =
(1, 3, 5, 2, 7, 4, 6) without. In the ﬁrst case it is (1 , 4)-connected, in the second it is not, in
agreement with relative order of w(2) and w(7).
Note that the inversions w(2i) > w(2j − 1) are exactly the possible inversions of an
eﬃcient permutation. Since w is determined by its inversions, it follows that the set of
(i,j )-connections of Nw determinesw, and that image(Θ w) ∩ image(Θ v) = ∅ forw ⁄=v both
eﬃcient.
Supposew is not eﬃcient. Then it is easy to see that w has a reduced expressionsi1si2 · · ·siℓ
where either (1) iℓ is odd, or (2) iℓ is even and iℓ = iℓ−1 ± 1. But ui(a) ·L0 = L0 for odd
i since all the boundary vertices are still disconnected in ui(a) ·N0, and for even i we have
ui±1(a)ui(b) ·L0 =ui(1/a +b)L0, using the series-transformation (Proposition 2.1). It follows
that Θ w is not injective. Furthermore, image(Θ w) = image(Θ v), where v is obtained from
w by recursively (1) removing iℓ from a reduced word of w if iℓ is odd, or (2) changing the
last two letters ( iℓ ± 1)iℓ to iℓ when iℓ is even. An eﬃcient v obtained in this way must be
unique, since image(Θ v) ∩ image(Θ v′) = ∅ for eﬃcient v ⁄=v′. □
Corollary 4.6. The number of eﬃcient w ∈S2n+1 is equal to the Catalan number Cn+1 =
1
n+2
(2n+2
n+1
)
.
Proof. It is clear that (2i, 2j + 1) is an inversion of w only if (2i, 2j −1) and (2i+ 2, 2j + 1) are
also inversions, and this characterizes inversion sets of eﬃcient w. Thus the set of eﬃcient
w ∈S2n+1 is in bijection with the lower order ideals of the positive root poset of sln+1 which
is well known to be enumerated by the Catalan number [FR]. □
Corollary 4.7. (EL2n)≥0 ·L0 is dense in P(n + 1).
Proof. Follows from Theorem 4.5 and [dVGV, Th´ eor` eme 5]. □
