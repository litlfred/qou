---
doc_id: arxiv-1103.3475v3
doc_title: "ELECTRICAL NETWORKS AND LIE THEORY"
section_id: sec-003-22-planar-electrical-networks
section_title: "Planar electrical networks"
section_number: 2.2
pages: 3-4
source_pdf: arxiv-1103.3475v3.pdf
source_sha256: 1f702878e28472db
toc_source: outline
doc_brief: "ELECTRICAL NETWORKS AND LIE THEORY — We introduce a new class of “electrical” Lie groups."
---
ded into a disk, so that the boundary vertices, numbered 1 , 2,...,n + 1, lie on the boundary
of the disk. Given an odd integer 2 k − 1, for k = 1, 2,...,n + 1, and a nonnegative real
1
2
4
...
3
1/t
N
1
2
3
4
...
1
2
3
4
...
tv4(t)(N ) v5(t)(N )
n + 1 n + 1 n + 1
Figure 1. The operations vi(t) acting on a network N.
number t, we deﬁne v2k−1(t)(N) to be the electrical network obtained from N by adding a
new edge from a new vertex v to k, with weight 1 /t, followed by treating k as an interior
vertex, and the new vertex v as a boundary vertex (now named k).
Given an even integer 2 k, for k = 1, 2,...,n + 1, and a nonnegative real number t, we
deﬁne v2k(t)(N) to be the electrical network obtained from N by adding a new edge from k
to k + 1 (indices taken modulo n + 1), with weight t.
The two operations are shown in Figure 1. In [CIM], these operations are called adjoining
a boundary spike , and adjoining a boundary edge respectively. Our notation suggests, and
we shall establish, that there is some symmetry between these two types of operations.
In [CIM, Section 8], it is shown that L(vi(a)·N) depends only on L(N), giving an operation
vi(t) on response matrices. Denote by xij the entries of the response matrix, where 1 ≤i,j ≤
3
n + 1. In particular, we have xij =xji. Then if δij denotes the Kronecker delta, we have
v2k−1(t) : xij ↦→xij − txikxkj
txkk + 1 and v2k(t) : xij ↦→xij + (δik −δ(i+1)k)(δjk −δ(j+1)k)t.(1)
We caution that the parameter ξ in [CIM] is the inverse of our t in the odd case.
