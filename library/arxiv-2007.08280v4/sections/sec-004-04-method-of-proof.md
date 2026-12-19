---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-004-04-method-of-proof
section_title: "Method of proof"
section_number: 0.4
pages: 5-6
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
dinary periods. Algebraic varieties admit triangulations by semi-algebraic
simplices. This allows us to represent homology classes by s emi-algebraic
sets. In the simplest case, the period pairing on cohomology has the shape
(σ,ω )↦→
∫
σ
e−fω,
suggesting the relation to naive periods. Conversely, the Z ariski closure of
a semi-algebraic set G is an algebraic variety X, and the Zariski closure of
its boundary is a closed subvariety Y ⊂X.
The main new tool compared to the classical case is the real oriented blow-
up of a smooth analytic variety at some divisor. In the simple st case of P1
and the divisor∞, it is the compactiﬁcation of C by a circle at inﬁnity. The
points correspond to the directions of half rays. Its use is o f long standing
in the theory of irregular connections. Hien and Roucairol a nd also the
exposition of Fres´ an–Jossen use it to establish the period isomorphism in
the exponential case. Indeed, rapid decay homology of X can be computed
as the homology of a certain partial compactiﬁcation B◦(X an,f ) of X an
relative to its boundary, see Proposition 6.4. For details o n B◦(X an,f ) see
Deﬁnition 6.3 and Section 8.2. It is still semi-algebraic, m ore precisely, a
semi-algebraic manifold with corners.
However, this is not yet enough to bound the imaginary part of f(G),
something that is crucial in showing that
∫
G e−fω is the volume of a de-
ﬁnable set in the o-minimal structure Rexp,sin,k. Recall that the complex
exponential is not deﬁnable, only the real exponential and sin (or cos) re-
stricted to bounded intervals. We introduce a smaller semi- algebraic subset
B♯(X,f ) of B◦(X,f ). The actual key step in the proof of our main theo-
rem is the comparison between the homology of B♯(X,f ) and B◦(X,f ) in
6 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
Proposition 10.4. In the simplest case, they agree because a half-circle is
contractible to a single point.
There are two reasons for the considerable length of this pap er: on the
one hand, we aim for readers without a background in o-minima lity and/or
in the classical theory of periods and have chosen to reprodu ce deﬁnitions
from the literature and to give detailed arguments and refer ences. We have
also added a section on the case of curves that is not needed fo r the proof
of the main theorems, but should be more accessible and still uses all of the
main ideas.
On the other hand, we ran into many technical problems.
• For example, we do not know if the real oriented blow-up of a smooth
variety can be embedded into Rn preserving both the semi-algebraic
and diﬀerentiable structure. Instead we introduce the notio n of a
semi-algebraic (or more general: deﬁnable) manifold, at th e price of
having to extend some results that are well-known for semi-algebraic
subsets of Rn to the manifold setting.
• The standard triangulation results in semi-algebraic geom etry or for
sets deﬁnable in an o-minimal structure only give facewise d iﬀeren-
tiability of the simplices. This is not strong enough for a st raightfor-
ward application of Stokes’s theorem—something that we nee d for
a well-deﬁned period pairing depending only on homology cla sses.
Our way out is by a result of Czapla–Paw/suppress lucki [CP18], who prove
the existence of o-minimal C 1-triangulations. We can then use a
subtle version of Stokes’s theorem proved by Whitney in [Whi57] for
“regular” diﬀerentials on C 1-manifolds.
• Finally, the period isomorphism has a simple description on ly in
the case of a smooth aﬃne variety. The general case is handled by
hypercovers. This involves some checking of strict compati bilities
between our real oriented blow-ups and their subspaces and a check
that the abstract period pairing is still realised by integr ation.
