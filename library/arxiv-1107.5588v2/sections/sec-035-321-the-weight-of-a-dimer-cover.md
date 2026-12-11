---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-035-321-the-weight-of-a-dimer-cover
section_title: "The weight of a dimer cover"
section_number: 3.2.1
pages: 26-27
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
A dimer cover of a bipartite graph Γ, also known as a perfect matching, is a collection of
edges of Γ such each vertex is the endpoint of a unique edge in the dim er cover.
Recall the determinant line L, see (12). Given a connection, a dimer cover M on Γ
provides an L-valued functionW (M) onLΓ , called the weight of M. For an edge E =bw,
let iE be the parallel transport along E of L. Then iE∈V ∗
b ⊗Vw. The product of these
vectors over the edges of M is the weight:
W (M)∈O (LΓ )⊗ L.
Precisely, choose an order of the edges E1,...,E N of the matching. Write iE = a∗
E⊗bE.
ThenW (M) := a∗
E1∧...∧a∗
EN⊗bE1∧···∧ bEN . It does not change when we alter the order
of edges. The following result, due to Kasteleyn (in diﬀerent languag e), is well known.
Theorem 3.1 ([Kast63]). We have
detK =
∑
M
sgn(M)W (M)∈O (LΓ )⊗ L (18)
where the sum is over dimer covers and the sign sgn(M) only depends on the choice of the
Kasteleyn line bundle with connection (see Section 1.4.1) a nd the homology class modulo
2 of M (deﬁned in Section 3.2.2).
Deﬁnition 3.2. The partition function isPΓ = detK.
The partition function depends on our choice of κ, which we ﬁxed once and for all.
26
