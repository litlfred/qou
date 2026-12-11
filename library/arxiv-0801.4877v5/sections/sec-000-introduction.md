---
doc_id: arxiv-0801.4877v5
doc_title: "G.A. Edgar, Department of Mathematics, The Ohio State University"
section_id: sec-000-introduction
section_title: "Introduction"
section_number: null
pages: 2-3
source_pdf: 0801.4877v5.pdf
source_sha256: 695d8978514dce4e
toc_source: outline
doc_brief: "G.A. Edgar, Department of Mathematics, The Ohio State University — From the simplest point of view, transseries are a new kind of ex- pansion for real-valued functions."
---
Introduction
Although transseries expansions are prominent in certain areas of mathemat-
ics, they are not well known to mathematicians in general. Here, I try to bring
these beautiful mathematical structures to the attention of non-specialists.
This paper complements the already-existing survey articles such as [1, 43], or
monographs [33, 38, 48].
Transseries come in various ﬂavors. Here I focus on one particular variant—
the real, grid-based transseries—since they are the ones which are most
amenable to explicit computations, and transseries representing real-valued
functions naturally arising in analysis (e.g., as solutions to algebraic diﬀerential
equations) are usually of this type. Once familiar with one variant, it should
be relatively easy to work with another.
The major part of this paper (Section 3) presents a formal construction
of the diﬀerential ﬁeld of real, grid-based transseries. Section 4 illustrates its
use in practice through examples: transseries expansions for functional in-
verses, for anti-derivatives, for solutions of diﬀerential equations, etc.
The
development is entirely formal; the analytic aspects and origins of the subject
(computer algebra limit algorithms, ´Ecalle’s generalization of Borel summa-
tion, Hardy ﬁelds, etc.) are omitted—a survey of that aspect of the subject
would warrant a separate paper. This restriction allows for a self-contained
exposition, suited for mathematicians regardless of their specialties.
There are several constructions of the various ﬁelds of transseries already
in the literature, smoothing out and ﬁlling in details in the original papers;
for example: van den Dries–Macintyre–Marker [15], van der Hoeven [33], and
Costin [8]. These all require a certain technical apparatus, despite the sim-
plicity of the basic construction. Here I try to avoid such requirements and
assume only a minimum of background knowledge.
Sections 1 and 2, which are intended to lure the reader into the transseries
world, give examples of natural computations which can be made precise in
this framework. Section 3 deals with the rigorous construction of grid-based
transseries. It is intended as: All a mathematician needs to know in order to
apply transseries. Section 4 contains worked-out examples, partly computed
with the aid of computer algebra software. Section 5 gives suggestions for fur-
ther reading. (This introduction is taken mostly from an anonymous referee’s
Transseries for Beginners
3
report for an earlier draft of the paper. That referee understood what this
paper is about better than I did myself!)
Review of “Fraktur” style letters:
( A A )( B B )( G G )( J J )( M M )( a a )( b b )( g g )( l l )( m m )( n n )
