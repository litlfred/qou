---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-021-442-minimality-and-electrical-transformations
section_title: "Minimality and electrical transformations"
section_number: 4.4.2
pages: 24-25
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
A circular planar network is said to be minimal if the medial strands have
the properties
1. There are no closed loops.
2. A strand does not intersect itself.
3. No two strands intersect more than once.
The reason we deﬁne minimal graphs is that every circular planar net work
is equivalent, in the sense of having the same response matrix, to a m inimal
circular planar network. Moreover minimal graphs are precisely tho se in
which the reconstruction has a unique solution [6].
In [7] it was shown that any circular planar network can be converte d
into a minimal circular planar network by a sequence of local transfo rmations
called electrical transformations. An electrical transformation is a local
rearrangement of the graph and conductances of one of the typ es shown in
Figure 5. They consist of:
1. Removing a “dead branch” (remove a non-node vertex of degre e 1 and
the edge connecting it to the rest of the graph) or a self-loop.
24
a
=
a
=
a
b
=
ab/(a+b)
a b =
a+b a
bc
=
bc/(a+b+c)ac/(a+b+c)
ab/(a+b+c)
Figure 5: The electrical transformations.
2. Replacing two conductors c1,c 2 in series with a single conductor of
conductance c1c2
c1+c2
(as long as the common vertex is not a node).
3. Replacing parallel edges of conductances c1,c 2 with a single edge of
conductance c1 +c2.
4. the “Y-Delta” move, also called star-triangle move: an internal v ertex
of degree three with edges of conductance c1,c 2,c 3 is replaced by a
triangle with edges of conductance c1c2
c1+c2+c3
, c1c3
c1+c2+c3
, c2c3
c1+c2+c3
as in the
diagram.
The reverse of a Y-Delta move is a Delta-Y move and is also allowed. The
inverse transformation takes conductances c1,c 2,c 3 on the “Delta” to con-
ductances
c1c2 +c1c3 +c2c3
c1
,c1c2 +c1c3 +c2c3
c2
,c1c2 +c1c3 +c2c3
c3
on the Y. For simplicity when we say “Y-Delta move” we mean either a
Y-Delta or its reverse.
We say that circular planar networks G, G′ on the same number of nodes
are topologically equivalent if one can be converted to the other as graphs
(that is, ignoring conductances), using electrical transformatio ns. We deﬁne
circular planar networks G, G′ to be electrically equivalent if they have
the same response matrix.
