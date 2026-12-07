---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-026-451-algorithm
section_title: "Algorithm"
section_number: 4.5.1
pages: 29-30
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
Both [8] and [6] gave an iterative algorithm for reconstruction on an y minimal
graph. The idea is as follows. Any network is equivalent to one which ha s
either an edge connecting adjacent nodes or a node of degree 1 (t ake a strand
ab with the property that there are no strands completely contained on one
sideU+ of it; using Y-Delta moves, move all crossings in U+ of other strands
to the other side U−. The node adjacent to a and inside U+ will either have
degree 1 or be connected to its adjacent node on the other side of a).
One can now compute the conductance on this edge e from L: ﬁnd the
potential with values zero on side U+ of strand ab. Then the conductance ce
is easily obtained from the current.
Removing the edge e (if it connected nodes) or contracting the edge e
(if it is adjacent to a degree-1 node) results in a new network which is still
minimal, and the new response matrix is a simple rational function of th e
old response matrix.
This algorithm shows that the conductances are rational functions of the
Lij. However it is not so easy to use this to give an explicit formula for the
conductances as a function of the response matrix. In [20] an exp licit formula
is given for the reconstruction problem for the standard graphs Γ n of Figure
29
6, which expresses ce as a ratio of polynomials in the Lij which are Pfaﬃans
of skew-symmetric matrices formed from L. This can be considered in some
sense the best possible result for Γ n since the polynomials of the Lij are
shown there to be irreducible in general. However this does not prec lude the
possibility that for other well-connected networks there is a simpler formula:
see [21].
