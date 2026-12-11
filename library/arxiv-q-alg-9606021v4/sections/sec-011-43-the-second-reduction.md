---
doc_id: arxiv-q-alg-9606021v4
doc_title: "arXiv:q-alg/9606021v4 3 Jun 1999"
section_id: sec-011-43-the-second-reduction
section_title: "The second reduction"
section_number: 4.3
pages: 18-19
source_pdf: 9606021v4.pdf
source_sha256: e87d99469d6e8214
toc_source: inferred
doc_brief: "arXiv:q-alg/9606021v4 3 Jun 1999 — We present a formalism within which the relationship (discovered by Drinfel’d in [Dr1, Dr2]) between associators (for quasi-triangular quasi-Hopf algebras) and (a"
---
Theorem 5. (Proof on page 20) The pentagon and classical hexagon equations for Γ ∈
Apb(m)
3
imply the semi-classical hexagon equation (and hence the cabling equation).
Assuming Theorem 5, the proof of Theorem 4 reduces to an easy observation and some
standard (but non-trivial) facts from the theory of aﬃne group schemes.
Proof of Theorem 4. By Lemma 4.4, it is enough to show that the natural homomorphism
π : GRT(m)(C) →GRT(m−1)(C) is surjective. In the next paragraph we will show that
π is a homomorphism of connected reduced algebraic group schemes. Hence it is enough
ASSOCIATORS AND THE GROTHENDIECK-TEICHMULLER GROUP
19
to prove this statement at the level of Lie algebras, and the Lie algebras are given by the
linearizations near the identity 1 of the deﬁning equations, the pentagon and the classical
hexagon. These linearizations are
d4γ + d2γ + d0γ = d1γ + d3γ
and
0 = γ −γ132 + γ312.
(7)
Clearly, any solution to degree m −1 of these equations can be extended to a solution to
degree m (for example, by taking the degree m piece to be 0). Notice that if the cabling
relation was still present, this would not have been so easy: The linearization of the cabling
relation is 0 = [t12, γ] + [t13, γ132], and this equation at degree m imposes a (possibly new)
condition on the degree m −1 piece of γ.
All that is left now is some standard algebraic geometry. We deﬁned GRT(m)(A) for an
arbitrary ground algebra A in a functorial way, and saw that it is always deﬁned by the
same equations (Proposition 4.8). Thus GRT(m) (regarded as a functor from the category
of Q-algebras to the category of groups) is an aﬃne group scheme (see e.g. [Wa, section 1.2])
for any m (and similarly, the map GRT(m) →GRT(m−1) is a homomorphism of aﬃne group
schemes). GRT(m) has a faithful representation in the vector space V of parenthesized chord
diagrams whose skeleton is a (already the action of G ∈GRT(m) on a itself determines
G).
Thus GRT(m) can be regarded as an algebraic matrix group.
Notice that for any
G ∈GRT(m), we have G(X) = X, G(H) = H, and G(a) = a + (higher degrees), and hence
for any homogeneous v ∈V we have G(v) = v + (higher degrees). Hence G is unipotent,
and GRT(m) is a unipotent group [Wa, section 8]. As we are working in characteristic 0,
GRT(m) is reduced [Wa, section 11.4] (and hence (7) deﬁnes its Lie algebra) and GRT(m−1)
is connected [Wa, section 8.5].
✷
Remark 4.12. Very little additional eﬀort as in the paragraph following Theorem 4 shows
that GRT(m)(A) →GRT(m−1)(A) is surjective for any A.
