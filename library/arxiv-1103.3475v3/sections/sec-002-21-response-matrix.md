---
doc_id: arxiv-1103.3475v3
doc_title: "ELECTRICAL NETWORKS AND LIE THEORY"
section_id: sec-002-21-response-matrix
section_title: "Response matrix"
section_number: 2.1
pages: 2-3
source_pdf: arxiv-1103.3475v3.pdf
source_sha256: 1f702878e28472db
toc_source: outline
doc_brief: "ELECTRICAL NETWORKS AND LIE THEORY — We introduce a new class of “electrical” Lie groups."
---
rected graph N, where the vertex set is divided into the boundary vertices and the interior
vertices. The weight w(e) of an edge is to be thought of as the conductance of the corresp ond-
ing resistor, and is generally taken to be a positive real number. A 0- weighted edge would
same as having no edge, and an edge with inﬁnite weight would be the sa me as identifying
the endpoint vertices.
2
We deﬁne the Kirchhoﬀ matrix K(N) to be the square matrix with rows and columns
labeled by the vertices of N as follows:
Kij =
{
− ∑
e joins i and jw(e) for i ⁄=j∑
e incident to iw(e) for i =j.
We deﬁne the response matrix L(N) to be the square matrix with rows and columns
labeled by the boundary vertices of N, given by the Schur-complement
L(N) = K/KI
whereKI denotes the submatrix of K indexed by the interior vertices. The response matrix
encodes all the electrical properties of N that can be measured from the boundary vertices.
For example, the Kirchhoﬀ matrix and response matrix of the “Y”-g raph in Figure 3 (with
the surrounding edges removed and the central vertex made inte rior), are given by
K(N) =


a 0 0 −a
0 b 0 −b
0 0 c −c
a b c a +b +c

 and L(N) =


a(b+c)
a+b+c − ab
a+b+c − ac
a+b+c
− ab
a+b+c
b(a+c)
a+b+c − bc
a+b+c
− ac
a+b+c − bc
a+b+c
(a+b)c
a+b+c

.
