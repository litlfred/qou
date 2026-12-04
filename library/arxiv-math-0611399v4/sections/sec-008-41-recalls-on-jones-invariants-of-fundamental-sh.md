---
doc_id: arxiv-math-0611399v4
doc_title: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE"
section_id: sec-008-41-recalls-on-jones-invariants-of-fundamental-sh
section_title: "Recalls on Jones invariants of fundamental shadow links"
section_number: 4.1
pages: 13-14
source_pdf: arxiv-math-0611399v4.pdf
source_sha256: 591ec433e81b4746
toc_source: outline
doc_brief: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE — W e compute the asymptotical growth rate of a large family of Uq(sl2) 6j-symbols and we interpret our results in geometric terms by"
---
extend the deﬁnition of colored Jones invariants to the case of links in #k <S 2 × S1>: in this case
the resulting invariant has values in Q(q
1
2 ).
To be more explicit, we remind the reader that a shadow of a link L in a 3-manifold N is a
2-dimensional spine P of a 4-manifold W such that ∂W = N and P ∩ ∂W = ∂P = L. Given
a shadow P of a pair ( N, L) as above, and a half-integer coloring ⃗b of the components of L, one
can compute the Reshetikhin-Turaev invariants of the 3-tuple ( N, L,⃗b) through state-sums on P
similar to the state-sums for Turaev-Viro invariants of spines of 3- manifolds (see [25], Chapter X
for a general reference). For each integer r > 2 one can deﬁne a set of “admissible states” (colorings
of the 2-dimensional strata of P ) extending the coloring of ∂P = L and assign a complex weight to
each such state by evaluating in Exp(2πi/r) a suitable rational function. The Reshetikhin-Turaev
invariant of ( N, L,⃗b) of order r is the sum of these weights taken over all the admissible states.
In [5], we showed that, when N is S3 or a connected sum of S2 × S1, for r big enough, the
set of admissible states stabilizes to a ﬁnite set so that the Reshetik hin-Turaev invariants can be
seen as evaluations of a single rational function depending only the t hree-tuple ( N, L,⃗b); we called
this rational function the colored Jones invariant of the link and den oted it J⃗b. In the particular
case when N = S3 and each component of L is colored by n−1
2 , our colored Jones invariant equals
the standard colored non-normalized Jones polynomial. This explains why hyperbolic 6-tuples
are relevant: while expressing the nth-colored Jones polynomial of links through shadow state-
sums, if one divides the admissible states by n−1
2 one gets, near each vertex of the shadow, a
6-tuple of hyperbolic type (see Deﬁnition 3.2). It is worth remarking that our arguments cannot
be generalized to more general N because the set of admissible states for Reshetikhin-Turaev
invariants does not stabilize for r big enough.
In the particular case of colored fundamental shadow links, one ca n give an explicit formula for
the Jones invariants as follows:
14 F. COSTANTINO
Proposition 4.1. Let L = L1 ∪ . . . ∪ Lr be a fundamental shadow link associated to a graph G
with g vertices, and let ⃗b = bi, i = 1, . . . r be half integer colors ﬁxed on the components of L. The
colored Jones polynomial of L associated to the coloring ⃗b is the following:
J⃗b =
i=g∏
i=1
(
b0(i) b1(i) b2(i)
b3(i) b4(i) b5(i)
)
where i ranges over all the vertices of G, b∗(i) are the six colors of the strands of L passing near
the ith vertex (so that bj(i) and bj+3(i) correspond to opposite strands), and a 6j-symbol is 0 if its
entries are not admissible in the sense of Deﬁnition 3.1.
Proof of 4.1. We limit ourselves to sketch the key-idea of the proof: we refer to [5 ] for the details. If
L is a fundamental shadow link, one can ﬁnd a shadow P of L in which each 2-dimensional stratum
contains a component of ∂P = L. Moreover, P is a simple polyhedron and contains a codimension
2 singularity per each vertex of the graph G used to describe L (see Deﬁnition 2.6). This forces the
state-sum to be pretty simple since there is only one admissible state which extends the coloring
of the boundary; the state-sum has only one addedum which is the p roduct of 6 j-symbols (one per
each vertex of G). 4.1
Remark 4.2. In the above discussion we did not mention the fact that links need to be framed
in order for the Jones invariants to be deﬁned. We did not because o f the following two reasons:
• Changing the framing of a link changes its colored Jones invariants by multiplying it by a
power of the variable, which, for the purposes of the study of the volume conjecture (and
its versions) is not relevant.
• If L is a fundamental shadow link, it has a canonical framing on it such tha t its Jones
polynomial is exactly that of Proposition 4.1.
