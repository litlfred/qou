---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-020-441-medial-graph
section_title: "Medial graph"
section_number: 4.4.1
pages: 22-24
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
If G is a circular planar network or network on a surface, the medial graph
of G is the graph with a vertex v(e) for every edge e of G, and an edge
connecting v(e) and v(e′) if e and e′ share a vertex and are adjacent edges
(in cyclic order) out of this vertex. The medial graph is regular of de gree 4.
We usually cut the edges of the medial graph which separate the nod es from
∞, so that the medial graph has two half-edges (called “ stubs”) adjacent to
each node, see Figure 3.
A strand of the medial graph M is a maximal path in the medial graph
which continues “straight” at each vertex of M, that is, turns neither left nor
22
1 2
34
Figure 3: The medial graph (dotted) for a 4-node network (solid).
right. There is a strand starting at each stub and ending at anothe r stub,
and possibly other strands which form closed loops.
If G is drawn in a disk, with the nodes on the bounding circle, the strands
of a medial graph are the boundaries of a cell decomposition of the d isk. The
cells come in two types, corresponding to vertices and faces of G (between
two adjacent nodes there is a cell corresponding to an exterior fa ce of G).
A nice property of medial strands is that, for minimal graphs (see t he
next section), they are boundaries of the support of equilibrium po tentials.
Let us explain.
Lemma 4.6. [6] Suppose G is minimal. Let a,b be stubs connected by a
medial strand. This medial strand divides the disk into two p arts U+,U −.
Then there is an equilibrium potential f (a function harmonic on I and with
Dirichlet boundary conditions on N ), not identically zero, with harmonic
conjugate f ∗ with the property that both f and f ∗ are identically zero on
(cells in) U−.
For an example see Figure 4. Furthermore we have
Lemma 4.7. [6] If G is minimal and a,b are two stubs, let C+ and C− be
the two arcs of the boundary of the disk separated by a and b. Then a and
b are connected by a medial strand in G if and only if there are equilibrium
potentialsf+ and f− and conjugates respectively g+,g − such that f+,g + are
zero on nodes and exterior faces of C+, and f−,g − are zero on nodes and
exterior faces of C−.
23
0
0
0
0 0
01
/Minus1
/Minus3
/Minus1
1
Figure 4: A network (solid) with a strand (dashed) and an equilibrium p o-
tential and dual which are zero on one side. In this example all condu ctances
are 1.
