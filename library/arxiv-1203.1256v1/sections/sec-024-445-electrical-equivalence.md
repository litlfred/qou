---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-024-445-electrical-equivalence
section_title: "Electrical equivalence"
section_number: 4.4.5
pages: 27-29
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
We discussed topological equivalence above. Regarding electrical e quivalence,
we have
27
Figure 8: A diﬀerent family of well-connected graphs for even n.
Theorem 4.10. Electrical transformations do not change the response ma-
trix.
Proof. It suﬃces to show that electrical transformations preserve cur rent
ﬂow. More precisely, the current ﬂow on the “before” network will be equal
to the current ﬂow on the “after” network if deﬁned appropriate ly on any
added edges.
This is clear for transformations of type 1 (removing a dead branch or
self-loop) since these edges have no current ﬂow. For a type 3 mov e (parallel
reduction) the current ﬂow on c1 is c1df(e) where f is the corresponding
potential on the vertices. Similarly the current ﬂow across c2 isc2df(e). The
current ﬂow on the combined edge is ( c1 +c2)df(e) which is the sum of the
current ﬂows on the individual edges.
For a type 2 (series) transformation, the relevant equation is c1df(e1) =
c2df(e2) since no current is lost at the center vertex. This implies that
c1df(e1) = c1c2
c1 +c2
(df(e1) +df(e2)),
and df(e1) +df(e2) is the potential drop across the combined edges.
A similar computation works for the Y-Delta move. When converting
from a Y to a Delta, the current along the edges of the Y directed to wards
the central vertex is c1df1,c 2df2,c 3df3 (where the dfi are the potential drops)
which must add to zero since no current is lost at the central verte x:
c1df1 +c2df2 +c3df3 = 0.
28
A short computation then shows that
c1df1 = C12(df1 −df2) +C13(df1 −df3),
c2df2 = C12(df1 −df2) +C13(df1 −df3),
c3df3 = C12(df1 −df2) +C13(df1 −df3)
for arbitrary df1,df2,df2 when and only when Cij = cicj
c1+c2+c3
.
As a consequence of this theorem, for determining the space of re sponse
matrices of planar networks we need only consider minimal networks .
