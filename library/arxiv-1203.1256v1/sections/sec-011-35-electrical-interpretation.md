---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-011-35-electrical-interpretation
section_title: "Electrical interpretation"
section_number: 3.5
pages: 11-12
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
Associated to a function f (called potential or voltage) on a network is a
ﬂow ω on the edges (called current) deﬁned by
ω(e) = Cdf(e) = ce(f (e+) −f (e−)).
Here C is the diagonal matrix of edge conductances and df(e) = f (e+)−f (e−)
is the gradient of f .
Ohm’s law states that Cdf(e) is the ﬂow across edge e when the vertices
are held at potentials f (e+) and f (e−), and the resistance on the edge is
1/ce, the reciprocal of the conductance.
Kirchhoﬀ’s network equations state that when the boundary node s are
held at ﬁxed potentials, the internal vertices will attain potentials f in such
a way that the ﬂow of current induced by Ohm’s law in the network has
the property that the current entering an internal vertex equa ls the current
exiting that vertex. In other words the divergence d∗ω of the current ω is
zero at internal vertices. Thus d∗Cd(f ) = 0 at every internal vertex, so f is
the harmonic extension of u.
This allows us to give Lij the following electrical interpretation: Hold
all nodes except i at potential 0, and node i at potential 1. Then for the
resulting current ﬂow, Lij is the current exiting the network at node i. This
current is positive: the potentials at internal vertices are in [0 , 1] (in fact in
(0, 1)) by the maximum principle for harmonic functions, so the current at
edges adjacent to j is directed towards j. Similarly one shows Lii < 0.
11
