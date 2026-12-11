---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-017-the-tangle-category
section_title: "The tangle category"
section_number: null
pages: 22-24
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Usually in quantum topology we view (oriented, framed) tangles as a monoidal category:
objects points
morphisms tangles
monoidal product disjoint union of points (and tangles)
composition tangle composition (union along boundary points)
This extends to tangles colored by a quandle Q in the obvious way: now the points and tangle
(diagrams) are colored by elements of Q.
To keep track of the octahedral shape parameters and deﬁne our invariants we need to also
introduce region labels, the shadow colors U. Because disjoint union of tangles needs to preserve
these the monoidal product is no longer globally deﬁned: there are domains and codomains, just
as for tangle composition. To handle these we consider a 2-category of tangles obtained a sort of
delooping (Deﬁnition 3.10) ﬁbered over a set U with an action of Q. Now the objects are region
labels, the 1-morphisms are colored points transforming between the region labels, and the 2-
morphisms are tangles. Because we need to restrict to admissible colorings we work with a category
of tangle diagrams, not tangles (Remark 3.4).
Deﬁnition 3.1. T is the strict 2-category with
objects elements of U = C2 \ 0 (shadow colors)
3. Invariants from models of T
22
13 Recall that a planar isotopy is an isotopy of
the underlying graph of the tangle diagram.
1-morphisms lists of oriented points with log-decorated matrices and a choice of shadow coloring.
If g = (g, [v]) is a decorated matrix and µ is a log-meridian, then (+, g, µ, u) is a morphism
u →gu and similarly (−, g, µ, u) is a morphism u →g−1u. These generate 1-morphisms
under composition.
1-morphism composition disjoint union of points (and tangles) along compatible region colors.
Two 1-morphisms S : u →u′, S′ : u′ →u′′ (lists of colored, oriented points) are
composable when the bottom region color of S agrees with the top color of S′, and then the
composition S ⨿S′ is the disjoint union of points.
2-morphisms oriented, framed, admissibly shadow-colored, log-decorated tangle diagrams up to
planar isotopy.13 We call these colored diagrams for short.
2-morphism composition union along boundaries with matching colors and orientations. Two
2-morphisms D : S →S′, D′ : S′ →S′′ are composable when the colors and orientations
of their boundary points (i.e. the codomain and domain 1-morphisms) S′ match. The
underlying diagram of the composition DD′ is the usual composition of tangles, and the
compatibility condition means DD′ inherits its coloring from D and D′.
Our convention is to draw the composition of 1-morphisms vertically and of 2-morphisms hori-
zontally. We compose morphisms left-to-right.
Example 3.2. Abbreviate
g1 = (g1, [v1], µ1)
g2 = (g1, [v1], µ2)
g2 ◁g1 = (g−1
1 g2g1, [v2g1], µ2)
Choosing an admissible u ∈U, (+, g1) is a 1-morphism u →g1u and (+, g2) is a 1-morphism
g1u →g2g1u. Their composition is well-deﬁned, and is a 1-morphism u →g2g1u. The crossing
diagram
g2
g2 ◁g1
g1
g1
g1u
g−1
1 g2g1u
g2g1u
u
is a 2-morphism of T between the 1-morphisms g1g2 : u →g2g1u and (g2 ◁g1)g1 : u →g2g1u,
leaving the orientations implicit.
Example 3.3. Abbreviate g = (g, [v], µ) as before. Picking a shadow color u, we can view (−, g)
as a morphism u →g−1u and (+, g) as a morphism g−1u →u. The cap diagram
g
g
u
g−1u
is a 2-morphism of T from the composition (−, g)(+, g) : u →u to the identity 1-morphism
u →u.
3. Invariants from models of T
23
14 Usually for quantum invariants we would
specify a ribbon structure. For technical rea-
sons we instead work in a pivotal category and
then show that the braiding is compatible with
the pivotal structure, as in [Bla+20, Section 6.5].
[Eti+15] P. Etingof, S. Gelaki, D. Nikshych, and
V. Ostrik, Tensor categories. doi
[GM26] N. Geer and B. P. Mirand, “Quantum
topology via modiﬁed traces”
Remark 3.4. The 2-morphisms of T are tangle diagrams, not tangles: we do not consider two
diagrams related by a Reidemeister move to be the same 2-morphism of T. This is because we
want to restrict to admissibly colored diagrams and this condition is not necessarily preserved
under Reidemeister moves.
