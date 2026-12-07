---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-032-511-vector-bundles-and-connections
section_title: "Vector bundles and connections"
section_number: 5.1.1
pages: 39-40
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
5.1.1 Vector bundles and connections
Given a ﬁxed vector space W , a W -bundle, or simply a vector bundle
on a network G is the choice of a vector space Wv isomorphic to W for
every vertex v of G. A vector bundle can be identiﬁed with the vector space
WG := ⊕vWv ∼=W |G|, called the total space of the bundle. A section of a
vector bundle is an element of WG.
A connection Φ on a W -bundle is the choice for each edge e = vv ′
of G of an isomorphism φvv′ between the corresponding vector spaces φvv′ :
Wv →Wv′, with the property that φvv′ =φ−1
v′v. This isomorphism is called the
parallel transport of vectors inWv to vectors inWv′. Two connections Φ , Φ ′
are said to be gauge equivalent if there is for each vertex an isomorphism
39
ψv :Wv →Wv such that the diagram
Wv
φvv′
− − − →Wv′
↓ψv
↓ψv′
Wv
φ′
vv′
− − − →Wv′
commutes. In other words Φ ′ is just a base change of Φ. Note that the
connection has nothing to do with the conductances.
Given an oriented cycle γ in G starting at v, the monodromy of the
connection around γ is the element of End( Wv) which is the product of the
parallel transports around γ. Monodromies starting at diﬀerent vertices on
γ are conjugate, as are monodromies of gauge-equivalent connect ions.
A line bundle is a W -bundle where W ∼= C, the 1-dimensional complex
vector space. In this case given a connection if we choose a basis fo r each C
then the parallel transport along an edge is just multiplication by an e lement
of C∗ = C \ {0}. The monodromy of a cycle is in C∗ and does not depend on
the starting vertex of the cycle (or gauge).
