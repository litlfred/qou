---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-021-102-dimers-on-ﬁnite-graphs
section_title: "Dimers on ﬁnite graphs"
section_number: 10.2
pages: 23-24
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
A subgraph G1 of G is said to be simply connected if it consists of the set of edges
and vertices contained on or inside a simple polygonal path i n G.
Theorem 10.1 Let G1 be a simply connected subgraph of a graph G (where G has a
critical weight function), and ¯∂1 the submatrix of ¯∂ corresponding to G1. The dimer
partition function on G1 is Z1 =
√
| det ¯∂1|. The probability of edges {w1b1, . . . , wkbk}
occurring in a conﬁguration chosen with respect to the Boltz mann measure µ is
( k∏
i=1
¯∂1(wi, bi)
)
det
1≤i,j ≤k
(( ¯∂1)−1(wi, bj)).
The function ¯∂−1
1 is called the coupling function or inverse Kasteleyn matrix .
Proof: For the ﬁrst statement it suﬃces to show that ¯∂ is Kasteleyn-ﬂat [9].
That is, we must show that for each face of G1 (except the outer face) with vertices
u1, v1, . . . , um, vm in cyclic order, we have
arg( ¯∂(u1, v1) . . . ¯∂(um, vm)) = arg(( −1)m−1 ¯∂(v1, u2) . . . ¯∂(vm−1, um) ¯∂(vm, u1)).
(This identity implies that two dimer conﬁgurations which o nly diﬀer around a single
face have the same argument in the expansion of the determina nt. By [9], any two
conﬁgurations can be obtained from one another by such displ acements.) To prove
this identity, note that it is true if the points are regularl y spaced along a 2 m-gon, and
note that it remains true if you move one point at a time.
For the second statement, see [7]. □
