---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 3-4
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
By a resistor network , or simply network, we mean here a graph G =
(V,E ) with vertices V and (undirected) edges E, and c a positive real-valued
function on the edges. The value ce is the conductance of the edge e.
The Laplacian on a network ( G,c ) is the linear operator ∆ : RV → RV
deﬁned by
(∆f )(v) =
∑
v′∼v
cvv′(f (v) −f (v′)). (1)
Here the sum is over neighbors v′ of v.
The Laplacian is the most basic operator on a network, and has coun tless
uses in all areas of mathematics. We study here some speciﬁc prope rties of
the Laplacian on networks embedded on surfaces, and in particular on the
simplest surfaces: the plane, the annulus, the torus.
Our goals will be to focus on a few topological, probabilistic and combi-
natorial applications. Speciﬁcally, our three main interconnected g oals are
to discuss:
1. The discrete EIT (Electrical Impedance Tomography) problem: re-
constructing the network from boundary measurements. For pla nar
networks, the classiﬁcation due to Yves Colin de Verdi` ere of Dirich let-
to-Neumann operators [6, 7],
2. The connections with the random spanning tree model developed by
Curtis, Ingerman and Morrow [8] and Wilson and myself [19, 20], and
3. The characteristic polynomial of ∆ on an annulus and torus based on
joint work with Okounkov and Sheﬃeld [16], Okounkov [15], and in
[14].
Acknowledgements. Large parts of section 4 were developed by Colin
de Verdi` ere [6] and Curtis, Ingerman and Morrow [8]. I thanks the m for
explanations and discussions.
The rest of this paper includes material developed in various projec ts
jointly with Alexander Goncharov, Andrei Okounkov, Scott Sheﬃe ld, and
David Wilson. In particular some of the material is lifted directly out of
work in progress with David Wilson [21], whom I thank for allowing it to be
included here.
3
The main new results in the current paper are Lemma 4.11 and Theore ms
5.1, 6.1, and 7.1.
