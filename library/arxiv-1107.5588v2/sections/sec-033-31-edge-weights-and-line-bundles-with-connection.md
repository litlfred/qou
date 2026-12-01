---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-033-31-edge-weights-and-line-bundles-with-connection
section_title: "Edge weights and line bundles with connections on a graph"
section_number: 3.1
pages: 25-26
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
A vector bundle with connection on a graph Γ is the following data: we a ssign to each
vertexv of Γ a vector space Vv, and to each oriented edge E from a vertex v1 to a vertex
v2 an isomorphism
iE :Vv1→Vv2
called parallel transport, so that i−E = i−1
E , where −E is the edge E with the opposite
orientation. The monodromy of the connection along a loop is the com position of the
parallel transports around the loop. Two vector bundle with conne ctions{V,iE},{V ′,i ′
E}
are isomorphic (gauge equivalent) if there are isomorphisms ψv : Vv → V ′
v such that
i′
E =ψv2◦iE◦ψ−1
v1 for all edges E =v1v2.
25
The moduli space LΓ is the space of line bundles with connections on a graph Γ
modulo isomorphisms. Here is another description of the moduli spac eLΓ . Choose a
non-zero vector ev in each space Vv. Then a line bundle with connection on Γ amounts to
a collection of non-zero numbers, the edge weights aE, assigned to the oriented edges E
of the graph, so that a−E =a−1
E :
iEev1 =aEev2, E =v1→v2.
Another choice of base vectors e′
v = bvev gives rise to a diﬀerent set of edge weights a′
E,
related to the original one by a gauge transformation: a′
E =bvaEb−1
v′ . So
LΓ = edge weights
gauge transformations.
Given a trivializations {ev} of a line bundle with connection {V,iE}, we can encode
the connection by the Kasteleyn operator K, see Section 1.4.1, which in this case is just a
matrix. However the determinant det( K) is not gauge invariant, and so is not a function
on the moduli space LΓ .
