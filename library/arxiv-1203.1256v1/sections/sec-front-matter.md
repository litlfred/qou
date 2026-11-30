---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-3
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
arXiv:1203.1256v1  [math.PR]  6 Mar 2012
The Laplacian on planar graphs and graphs on
surfaces
R. Kenyon ∗
Contents
1 Introduction 3
2 Background 4
2.1 Electrical Impedance Tomography . . . . . . . . . . . . . . . . 4
2.2 Spanning trees . . . . . . . . . . . . . . . . . . . . . . . . . . 4
2.3 Characteristic polynomials . . . . . . . . . . . . . . . . . . . . 5
3 Networks 7
3.1 Laplacian . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7
3.2 The Laplacian with boundary . . . . . . . . . . . . . . . . . . 8
3.3 The Dirichlet problem . . . . . . . . . . . . . . . . . . . . . . 8
3.4 The Dirichlet problem and the response matrix . . . . . . . . 9
3.4.1 Example . . . . . . . . . . . . . . . . . . . . . . . . . . 10
3.5 Electrical interpretation . . . . . . . . . . . . . . . . . . . . . 11
4 Circular planar networks 12
4.1 Conjugate harmonic function . . . . . . . . . . . . . . . . . . 12
4.2 Characterization of response matrices . . . . . . . . . . . . . . 13
4.3 Groves . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14
4.3.1 Spanning trees . . . . . . . . . . . . . . . . . . . . . . 14
4.3.2 Groves from minors of L . . . . . . . . . . . . . . . . . 16
4.3.3 Other groves . . . . . . . . . . . . . . . . . . . . . . . . 20
∗ Brown University, 151 Thayer St., Providence, RI 02912. Researc h supported by the
NSF.
1
4.4 Minimality and electrical equivalence . . . . . . . . . . . . . . 22
4.4.1 Medial graph . . . . . . . . . . . . . . . . . . . . . . . 22
4.4.2 Minimality and electrical transformations . . . . . . . . 24
4.4.3 Topological equivalence . . . . . . . . . . . . . . . . . . 25
4.4.4 Well-connected and non-well-connected networks . . . 26
4.4.5 Electrical equivalence . . . . . . . . . . . . . . . . . . . 27
4.5 Reconstruction and the space of networks . . . . . . . . . . . . 29
4.5.1 Algorithm . . . . . . . . . . . . . . . . . . . . . . . . . 29
4.5.2 Partial order on networks . . . . . . . . . . . . . . . . 30
4.5.3 Minimal sets of inequalities . . . . . . . . . . . . . . . 32
4.6 The Jacobian . . . . . . . . . . . . . . . . . . . . . . . . . . . 37
5 Networks on surfaces with nontrivial topology 38
5.1 Vector bundle Laplacian . . . . . . . . . . . . . . . . . . . . . 39
5.1.1 Vector bundles and connections . . . . . . . . . . . . . 39
5.1.2 Flat connections . . . . . . . . . . . . . . . . . . . . . 40
5.1.3 The Laplacian . . . . . . . . . . . . . . . . . . . . . . . 40
5.1.4 Edge bundle . . . . . . . . . . . . . . . . . . . . . . . . 41
5.2 Minimal networks . . . . . . . . . . . . . . . . . . . . . . . . . 42
5.3 Cycle-rooted spanning forests . . . . . . . . . . . . . . . . . . 44
5.3.1 Unitary connections and measures . . . . . . . . . . . . 47
5.4 Cycle-rooted groves . . . . . . . . . . . . . . . . . . . . . . . . 47
6 Annular networks 48
6.1 Laplacian determinant . . . . . . . . . . . . . . . . . . . . . . 48
6.2 Cylinder example . . . . . . . . . . . . . . . . . . . . . . . . . 52
6.3 The response matrix . . . . . . . . . . . . . . . . . . . . . . . 53
6.4 Minimality and reconstruction . . . . . . . . . . . . . . . . . . 56
6.4.1 Minimal networks on the annulus: landscapes . . . . . 56
6.4.2 Reconstruction . . . . . . . . . . . . . . . . . . . . . . 57
7 Periodic networks and networks on the torus 58
7.1 The spectral curve of ∆ . . . . . . . . . . . . . . . . . . . . . 59
7.2 UST on the plane . . . . . . . . . . . . . . . . . . . . . . . . . 61
7.3 Medial strands and minimality . . . . . . . . . . . . . . . . . . 62
7.4 Harnack curves and characterization of spectral curves . . . . 63
8 Other surfaces 64
2
