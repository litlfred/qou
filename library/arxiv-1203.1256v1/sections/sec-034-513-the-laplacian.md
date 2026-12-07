---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-034-513-the-laplacian
section_title: "The Laplacian"
section_number: 5.1.3
pages: 40-41
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
The Laplacian ∆ on a W -bundle with connection Φ is the linear operator
∆ : WG →WG deﬁned by
∆f (v) =
∑
v′∼v
cvv′(f (v) −φv′vf (v′))
where the sum is over neighbors v′ of v.
40
Note that if the vector bundle is trivial, in the sense that φvv′ is the
identity for all edges, this is our the notion of graph Laplacian from ( 1) (or
more precisely, the direct sum of dim W copies of the Laplacian).
As in the case of the standard network Laplacian we often think of ∆ as a
matrix ∆ = (∆ vv′)v,v′∈V whose entries are −cvv′ times the parallel transport
fromv′ tov. In particular the conductance is acting as a scalar multiplication
in W .
Here is an example. Let G =K3 the triangle with vertices {v1,v 2,v 3}. Let
Φ be the line bundle connection with φvivj = zij ∈ C∗. Then in the natural
basis, ∆ has matrix
∆ =


c12 +c13 −c12z12 −c13z13
−c12z−1
12 c12 +c23 −c23z23
−c13z−1
13 −c23z−1
23 c13 +c23

. (15)
