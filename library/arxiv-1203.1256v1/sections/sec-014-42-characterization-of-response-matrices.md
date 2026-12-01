---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-014-42-characterization-of-response-matrices
section_title: "Characterization of response matrices"
section_number: 4.2
pages: 13-14
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
The response matrix is a fundamental matrix associated to a netwo rk. A nat-
ural question is: what properties of the network are reﬂected in it s response
matrix?
The basic properties of L shown in the previous section are that
1. L is real and symmetric,
2. L is negative semideﬁnite,
3. The kernel of L consists of the constant functions, and
4. Lij > 0 if i ⁄=j, and Lii < 0.
(It is not hard to see that property 2 is implied by the others).
Any matrix satisfying the above properties is in fact the response m atrix
of some (not necessarily planar) network: it suﬃces to take a comp lete graph
on n vertices, declare that each vertex is a node, and put conductanc e Lij
on the edge ij connecting vertices i and j.
The question is much more interesting in the case of circular planar ne t-
works. In this case there is a beautiful characterization of respo nse matrices
in terms of minors, due to Colin de Verdi` ere [6].
Given two disjoint subsets A,B of the nodes of a circular planar network,
we say that A and B are noninterlaced if they are contained in disjoint
intervals of nodes with respect to the circular order. That is, if a<b<c<d
are nodes then it is never the case that a,c ∈A and b,d ∈B.
Theorem 4.1 ([6]). L is the response matrix of a connected circular planar
network if and only if L is symmetric, with kernel consisting of the constant
functions, and for any disjoint noninterlaced subsets of no des A and B with
|A| = |B|, we have detLB
A ≥ 0, where LB
A is the submatrix of L whose rows
index A and columns index B.
There are two parts of this theorem, the necessity of the conditio ns and
the existence of a network for any L satisfying the conditions. Both have
interesting proofs which we will discuss.
We deﬁne a network to be well-connected if all noninterlaced minors
detLB
A are strictly positive. In [6] Colin de Verdi` ere shows that the space of
13
well-connected circular planar networks on n nodes is homeomorphic to an
open ball of dimension
(
n
2
)
. More about this in section 4.4.2
