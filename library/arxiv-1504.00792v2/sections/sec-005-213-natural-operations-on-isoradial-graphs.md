---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-005-213-natural-operations-on-isoradial-graphs
section_title: "Natural operations on isoradial graphs"
section_number: 2.1.3
pages: 8-9
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Train-track tilting. Recall that a direction±eiα is assigned to every train-track ofG. If we
slightly change the angleα, so that none of the rhombi of the train-track becomes ﬂat during
the deformation, we get a new isoradial embedding of the graphG. The structure of the graph
has not changed, however, if quantities are deﬁned through geometric characteristics of the
8
isoradial embedding ( e.g., the angles of the rhombi as is the case in this article), then this
operation provides a continuous one-parameter family of transformations for these quantities.
This operation is called train-track tilting. It is introduced in [Ken02] and used in the proof
of Theorem 36 in Section 6.3.
Star-triangle transformation. If G has a star, that is a vertex of degree 3, it can be
replaced by a triangle by removing the vertex and connecting its three neighbors. The graph
obtained in this way is still isoradial: its diamond graph is obtained by performing a cubic
ﬂip in G⋄, see Figure 3. This operation is involutive.
Figure 3: Star-triangle transformation in an isoradial graph G and underlying cubic-ﬂip in
the diamond graph G⋄
The star-triangle transformation is locally transitive in the following sense: ifB is a bounded,
connected domain obtained as the union of faces of G⋄, then any other tiling of B with
rhombi of the same edge-length can be obtained from the initial one by a sequence of cubic
ﬂips [Ken93]. As a consequence, two isoradial graphs coinciding outside of a bounded domain
can be transformed into one another by a sequence of star-triangle transformations.
This operations has a natural geometric interpretation from the monotone surface point of
view: a cubic ﬂip corresponds to locally deforming the monotone surface so that it uses
diﬀerent 2-faces to go around the same 3-cube of Z𝓁.
If G has no location where such an operation can be performed, it means that there is no
triple of train-tracks intersecting eachother. However, if a pair of train-tracks are going to
inﬁnity by staying at distance one in G⋄∗, then we can insert a rhombus “at inﬁnity” to create
a location where to perform this transformation.
This operation, connected to the third Reidemeister move in knot theory, plays an impor-
tant role in integrable systems in two dimensions, and is closely related to the Yang-Baxter
equations [PAY06].
