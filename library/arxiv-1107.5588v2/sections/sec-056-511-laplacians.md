---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-056-511-laplacians
section_title: "Laplacians"
section_number: 5.1.1
pages: 47-48
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
A line bundle with connection V on G gives rise to a vector space
V =⊕vVv,
given by the sum of the ﬁbers Vv of the line bundle over the vertices v ofG, and a Laplace
operator ∆ : V→ V deﬁned by
∆(f )(v) :=
∑
v′∼v
c(v,v ′)(f (v)−iv′vf (v′))
where the sum is over neighbors v′ ofv, and iv′vf (v′) is the parallel transport of the vector
f (v′) to the ﬁber over v.
Suppose now that the bundle with connection V onG is ﬂat, that is, the monodromies
around the faces of G are trivial. The connection still has non-trivial monodromies z1,z 2
around generators of H1(T, Z). The determinant of ∆ is a Laurent polynomial det ∆ =
P (z1,z 2). It is symmetric, since ∆ is Hermitian when |z1| =|z2| = 1 and c is a positive
real function:
P (z1,z 2) = P (z−1
1 ,z −1
2 ). (47)
The Laplacian determinant is a weighted sum of combinatorial object s called cycle-
rooted spanning forests (CRSFs), see [K10]: these are maximal subsets of edges of G in
which each connected component contains a unique cycle, and this c ycle has nontrivial
homology on the torus. The weight of a CRSF is the product over its e dges of the
conductances, times the product over its cycles of 2 −w− 1/w wherew is the monodromy
of the ﬂat connection on that cycle.
Theorem 5.1 ([K10]). We have
det ∆ =
∑
CRSFs C
∏
e∈C
c(e)
∏
cycles γ
2−w(γ)− 1/w(γ).
Two torus graphs G1,G 2 with conductances c1,c 2 are said to be electrically equivalent
if their associated Laplacian determinants P1(z1,z 2) and P2(z1,z 2) are proportional (that
is, their ratio is a monomial in z1,z 2). A weaker notion is topological equivalence: torus
graphsG1,G 2 are topologically equivalent if for (any choice of) positive conductances, the
Newton polygons of P1(z1,z 2) and P2(z1,z 2) are the same.
7Usually in applications the conductance function is a positive real-valu ed function.
47
