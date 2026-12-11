---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-043-63-the-response-matrix
section_title: "The response matrix"
section_number: 6.3
pages: 53-56
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
Lam and Pylyavskyy [24] studied the response matrices of network s on annuli.
Their point of view was to consider the lift ˜G of the network G to the universal
cover of the annulus. There one can deﬁne the response matrix as the limit
of response matrices on larger and larger portions of the graph; it is not
hard to show that this limit exists. Since the universal cover is planar one
can recover some of the results from the planar case like nonnegat ivity of
53
2 4 6 8 10
Τ
0.2
0.4
0.6
0.8
1.0
Pr
Figure 18: The probabilities of 1, 2,..., 6 cycles in a uniform random essential
CRSF on a large annulus, as a function of the modulus τ .
the non-interlaced minors (non-interlacedness makes sense since the lift ˜G is
planar).
We will take a diﬀerent approach here which uses the bundle Laplacian
for a ﬂat connection. Let G be a network drawn on an annulus Σ, with nodes
N which are a subset of the vertices adjacent to the two boundaries of Σ. Let
Φ be a ﬂat C∗-connection with monodromy z around a generator of π1(Σ).
Let ∆ be the associated bundle Laplacian. Let L be the response matrix,
deﬁned as before as
L = −A +BC −1B∗
where ∆ =
(
A B
B∗ C
)
. Now entries in L are rational functions of z (with
coeﬃcients which depend on the conductances).
What can be said about EIT on annular networks?
For circular planar networks it was very useful to have combinator ial
interpretations (in terms of groves) of the entries and minors of t he response
matrix. We have similar interpretations in the present case. The follo wing
theorem of [21] holds for any network with line bundle (not just netw orks on
an annulus). Compare Theorem 4.3 above.
Theorem 6.2 ([21]). LetQ,R,S,T be a partition of N and |R| = |S|. Then
detLS∪T
R∪T is the ratio of two terms: the denominator is the weighted sum of
54
CRSFs; the numerator is a signed weighted sum of cycle-roote d groves of GT ,
the graph G in which all nodes in T are considered internal, the nodes in
Q are in singleton parts, and in which nodes in R are paired with nodes in
S, with the sign being the sign of the pairing permutation, tim es the parallel
transports from S to R:
detLS,T
R,T =
∑
permutationsρ
(−1)ρ Z
[ sρ (1)
r1 | · · · |
sρ (k)
rk |q1| · · · |qℓ
]
Z[1|2| · · · |n]
Here the numerator Z
[ sρ (1)
r1 | · · · |
sρ (k)
rk |q1| · · · |qℓ
]
is the weighted sum of
CRG’s in which there are tree components connecting ri to sρ(i) for each
i; the weight is the product of the edge conductances, times the pr oduct over
all cycles γ of 2 −w(γ) − 1/w(γ) (where w(γ) is the monodromy of the cycle
γ) and times the product of the parallel transports from the ri to the sρ(i)
along the edges of the trees. We use the notation Z as opposed to Z to
remind us that we are dealing with the bundle Laplacian.
On an annulus with ﬂat connection, it is convenient to have the conne ction
supported on a “zipper”, that is, the set of faces crossing a shor test path in
the dual graph from one boundary component to the other, as in F igure 19.
In such a case the monodromy along a path from a node to another n ode is
1,z or z−1 if the nodes are on the same boundary; it is a power of z if the
nodes are on diﬀerent boundaries, and it is z±1 for a topologically nontrivial
cycle.
If particular if i and j are nodes on opposite boundaries then
LijZunc =
∑
k∈Z
Ckzk,
where Ck is the weighted sum of CRGs with a component tree connecting i
to j, no cycles (a cycle is precluded by the existence of a path from i to j),
and where k is the signed number of times the path from i to j crosses the
zipper.
ThusLijZunc is a Laurent polynomial of z with nonnegative coeﬃcients.
Here is another example. Suppose A = {a1,a 2} are nodes on one bound-
ary and B = {b1,b 2} are nodes on the other. Then by the Theorem LB
AZunc
contains terms in which a1 is paired with b1 (and a2 with b2) and, with an
opposite sign terms in which a1 is paired with b2 and a2 with b1. However
these two types of terms diﬀer by an power of z. Suppose for example that
55
z z z z
a1
a2
b1
b2
Figure 19: The parallel transport on an annulus can be supported o n a zipper.
the zipper is as shown in Figure 19. Then any term b1
a1|b2
a2 has an even power
of z and b2
a1|b1
a2 has an odd power of z. Thus LB
AZunc is a Laurent polynomial
in z with coeﬃcients of alternating sign.
