---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-022-443-topological-equivalence
section_title: "Topological equivalence"
section_number: 4.4.3
pages: 25-26
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
It is not hard to show that any circular planar network is topologically equiv-
alent to a minimal circular planar network, that is, can be converted to a
minimal network by electrical transformations. The idea is to simply c hart
how the moves act on medial strands: Each of the ﬁrst three type s of moves
25
decreases the number of crossings of the medial strands (that is , the num-
ber of edges of the network). We isotope the strands, leaving the ir endpoints
ﬁxed, until each strand has no self-intersections and crosses ea ch other strand
at most once. During this isotopy, each time a strand crosses an int ersection
of other strands we perform a Y-Delta move on the graph; other s ingular-
ities encountered will decrease the number of crossings and so are ﬁnite in
number.
This argument shows that for the purposes of determining topolog ical
equivalence one can assume G and G′ are minimal. What is a bit harder to
show is that the “minimization” process leads to a unique minimal graph , up
to Y-Delta moves. That is, if G′ and G′′ are minimal graphs obtained from
the same graph G then G′ can be converted to G′′ using only Y-Delta moves
(and Delta-Y moves). See Theorem 4.8 below.
For a given minimal circular planar graph G with n nodes, the medial
graph has 2 n stubs, one starting to the left and right of each node. The
medial paths connect these stubs in pairs. Let π denote the pairing of the
stubs by the medial paths; if we label the stubs from 1 to 2 n in cclw order
then we can think of π as a ﬁxed-point free involution of {1, 2,..., 2n}.
Theorem 4.8 ([6]). Two minimal graphs G, G′ are topologically equivalent if
and only if they have the same medial strand stub involution.
Proof. If two minimal graphs have the same medial strand involution then
one can isotope the strands without forming any new crossings so t he two
graphs are isomorphic: for example put the nodes and stubs in gene ral po-
sition on a circle respecting their circular order; now isotope the str ands to
straight chords across the disk.
Conversely, by Lemma 4.7 the response matrix of a minimal graph G
determines its stub involution, since the supports of equilibrium pote ntials
and their harmonic conjugates are determined by L.
