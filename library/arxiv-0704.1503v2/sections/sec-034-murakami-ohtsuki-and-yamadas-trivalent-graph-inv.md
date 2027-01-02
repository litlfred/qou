---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of Uq(sln)"
section_id: sec-034-murakami-ohtsuki-and-yamadas-trivalent-graph-inv
section_title: "Murakami, Ohtsuki and Yamada's trivalent graph invariant"
section_number: null
pages: 74-75
source_pdf: arxiv-0704.1503v2.pdf
source_sha256: 47347b0245fb35c7
toc_source: outline
---
In [27], Murakami, Ohtsuki and Yamada (MOY, hereafter) deﬁne an invariant of closed
knotted trivalent graphs, which includes as a special case the HOMFLYPT polynomial.2
Their graphs carry oriented edge labels, and the trivalent vertices are exactly as my ‘ﬂow
vertices’. (They don’t have ‘tags’.) They don’t make any explicit connection with Uq(sln)
representation theory, although this is certainly their motivation. In fact, they say:
We also note that our graph invariant may be obtained (not checked yet) by
direct computations of the universal R-matrix. But the advantage of our deﬁ-
nition is that it does not require any knowledge of quantum groups nor repre-
sentation theory.
One of their closed graphs can be interpreted in my diagrammatic category Symn;
pushing it over into the representation theory Rep Uq(sln), it must then evaluate to a num-
ber. Presumably, this number must be a multiple of their evaluation (modulo replacing
their q with my q2), with the coefﬁcient depending on the vertices appearing in the dia-
gram, but not their connectivity. Thus given a suitable closed trivalent graph D, the two
evaluations would be related via
⟨D⟩MOY = λ(D) Repn (D) .
(6.5.1)
Knowing this evaluation coefﬁcient λ(D) explicitly would be nice. You might approach it
by either ‘localising’ the MOY formulation3, or deriving a recursive version of the MOY
2There’s also a ‘cheat sheet’, containing a terse summary of their construction, at http://katlas.math.
toronto.edu/drorbn/index.php?title=Image:The_MOY_Invariant_-_Feb_2006.jpg.
3If you’re interested in trying, perhaps ask Dror Bar-Natan or myself, although we don’t have that much to
say; the localising step is easy enough.
69
evaluation function, writing the evaluation of a graph for n in terms of the evaluation
of slightly modiﬁed graphs for n −1. In particular, there’s an evaluation function in my
category, obtained by branching all the way down to n = 0, which is of almost the same
form as their evaluation function. It’s a sum over multiple reduction paths, such that each
edge is traversed by as many reductions paths as its label. Moreover, each reduction path
comes with an index, indicating which step of the branching process it is ‘applied’ to the
diagram at. This index corresponds exactly to the labels in N in MOY, after a linear change
of variable. Writing down the details of this should produce a formula for λ(D).
Modulo the translation described in the previous paragraph, their (unproved)
Proposition A.10 is presumably equivalent to the n + Σa −Σb ≥0 case of Theorem 5.2.1.
